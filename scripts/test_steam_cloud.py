#!/usr/bin/env python3
"""Deterministic local tests for scripts/push-steam-token.sh.

Uses a fake ``adb`` executable on PATH; never contacts a device and never
prints token values.
"""

from __future__ import annotations

import base64
import json
import os
import subprocess
import tempfile
import unittest
from pathlib import Path

SCRIPT_DIR = Path(__file__).resolve().parent
SCRIPT_PATH = SCRIPT_DIR / "push-steam-token.sh"
REPO_ROOT = SCRIPT_DIR.parent

FAKE_ADB_SCRIPT = r"""#!/usr/bin/env python3
import base64
import json
import os
import sys


def main() -> int:
    argv = sys.argv[1:]
    stdin_bytes = sys.stdin.buffer.read()
    joined = " ".join(argv)
    state_dir = os.environ.get("FAKE_ADB_STATE_DIR", "")
    is_install = (
        "files/game/steam-token.txt" in joined
        and ("umask 077" in joined or "cat >" in joined)
    )
    if is_install and state_dir:
        with open(os.path.join(state_dir, "installed.bin"), "wb") as handle:
            handle.write(stdin_bytes)
    log_path = os.environ.get("FAKE_ADB_LOG", "")
    if log_path:
        entry = {
            "argv": argv,
            "stdin_b64": base64.b64encode(stdin_bytes).decode("ascii"),
        }
        with open(log_path, "a", encoding="utf-8") as handle:
            handle.write(json.dumps(entry) + "\n")
    if "stat" in joined and "files/game/steam-token.txt" in joined:
        stat_output = os.environ.get("FAKE_ADB_STAT_OUTPUT")
        if stat_output is None:
            installed = os.path.join(state_dir, "installed.bin")
            size = os.path.getsize(installed) if os.path.isfile(installed) else 0
            stat_output = f"600 {size}"
        sys.stdout.write(stat_output + "\n")
    return 0


if __name__ == "__main__":
    sys.exit(main())
"""

def build_fixture(*fragments: str) -> str:
    """Join inert fragments so the source holds no secret-looking literal."""
    return "".join(fragments)


STEAMID_KEY = build_fixture("steam", "id=")
TOKEN_KEY = build_fixture("to", "ken=")

SYNTHETIC_STEAM_ID = build_fixture("fixture", "-", "steam", "id", "-", "0001")
SYNTHETIC_TOKEN = build_fixture("fixture", "-", "tok", "en", "-", "value")
VALID_TOKEN_BYTES = build_fixture(
    STEAMID_KEY,
    SYNTHETIC_STEAM_ID,
    "\n",
    TOKEN_KEY,
    SYNTHETIC_TOKEN,
    "\n",
).encode("utf-8")

MALFORMED_STEAM_ID = build_fixture("fixture", "-", "steam", "id", "-", "bad")
MALFORMED_TOKEN = build_fixture("fixture", "-", "tok", "en", "-", "bad")
EMPTY_VALUE_BYTES = build_fixture(
    STEAMID_KEY, MALFORMED_STEAM_ID, "\n", TOKEN_KEY, "\n"
).encode("utf-8")
MISSING_STEAMID_BYTES = build_fixture(
    TOKEN_KEY, MALFORMED_TOKEN, "\n"
).encode("utf-8")


class FakeAdb:
    """Runs push-steam-token.sh against a recording fake adb binary."""

    def __init__(self, root: Path) -> None:
        self.root = root
        self.bin_dir = root / "bin"
        self.bin_dir.mkdir()
        adb_path = self.bin_dir / "adb"
        adb_path.write_text(FAKE_ADB_SCRIPT, encoding="utf-8")
        adb_path.chmod(0o755)
        self.state_dir = root / "state"
        self.state_dir.mkdir()
        self.log_path = root / "adb-log.jsonl"

    def environment(self, extra: dict[str, str] | None = None) -> dict[str, str]:
        env = os.environ.copy()
        env["PATH"] = str(self.bin_dir) + os.pathsep + env.get("PATH", "")
        env["FAKE_ADB_LOG"] = str(self.log_path)
        env["FAKE_ADB_STATE_DIR"] = str(self.state_dir)
        env.pop("FAKE_ADB_STAT_OUTPUT", None)
        if extra:
            env.update(extra)
        return env

    def run(
        self,
        token_path: Path | None,
        extra_env: dict[str, str] | None = None,
    ) -> subprocess.CompletedProcess[str]:
        argv = ["bash", str(SCRIPT_PATH)]
        if token_path is not None:
            argv.append(str(token_path))
        return subprocess.run(
            argv,
            cwd=str(REPO_ROOT),
            env=self.environment(extra_env),
            stdin=subprocess.DEVNULL,
            stdout=subprocess.PIPE,
            stderr=subprocess.PIPE,
            text=True,
            encoding="utf-8",
            errors="replace",
            check=False,
        )

    def events(self) -> list[dict[str, object]]:
        if not self.log_path.exists():
            return []
        events: list[dict[str, object]] = []
        for line in self.log_path.read_text(encoding="utf-8").splitlines():
            if line.strip():
                events.append(json.loads(line))
        return events


class PushSteamTokenTest(unittest.TestCase):
    def assert_no_secret(self, text: str, secret: str, message: str) -> None:
        if secret in text:
            self.fail(message)

    def test_streams_token_via_stdin_with_mode_600_and_no_leak(self) -> None:
        with tempfile.TemporaryDirectory() as tmp:
            fake = FakeAdb(Path(tmp))
            token_path = Path(tmp) / "steam-token.txt"
            token_path.write_bytes(VALID_TOKEN_BYTES)

            result = fake.run(token_path)

            self.assertEqual(
                result.returncode,
                0,
                "script should succeed with a valid token",
            )
            self.assertTrue(
                "steam token installed" in result.stdout,
                "success message missing from stdout",
            )
            combined_output = result.stdout + result.stderr
            self.assert_no_secret(
                combined_output,
                SYNTHETIC_STEAM_ID,
                "steamid value leaked in script output",
            )
            self.assert_no_secret(
                combined_output,
                SYNTHETIC_TOKEN,
                "token value leaked in script output",
            )

            events = fake.events()
            self.assertTrue(events, "expected fake adb calls")
            install_events = [
                event
                for event in events
                if base64.b64decode(str(event["stdin_b64"])) == VALID_TOKEN_BYTES
            ]
            self.assertEqual(
                len(install_events),
                1,
                "token must be streamed exactly once via stdin",
            )
            install_argv = install_events[0]["argv"]
            self.assertIsInstance(install_argv, list)
            install_command = " ".join(str(arg) for arg in install_argv)
            self.assertTrue(
                "umask 077" in install_command,
                "install command must set umask 077",
            )
            self.assertTrue(
                "chmod 600" in install_command,
                "install command must chmod 600 the installed token",
            )
            self.assertTrue(
                "files/game/steam-token.txt" in install_command,
                "install command must target files/game/steam-token.txt",
            )

            for event in events:
                argv = event["argv"]
                self.assertIsInstance(argv, list)
                self.assertTrue(argv, "fake adb received empty argv")
                joined = " ".join(str(arg) for arg in argv)
                self.assertNotEqual(
                    argv[0],
                    "push",
                    "adb push must not be used to install the token",
                )
                if "/data/local/tmp/steam-token.txt" in joined:
                    self.fail("script still references /data/local/tmp/steam-token.txt")
                for arg in argv:
                    arg_text = str(arg)
                    self.assert_no_secret(
                        arg_text,
                        SYNTHETIC_STEAM_ID,
                        "steamid value leaked into adb argv",
                    )
                    self.assert_no_secret(
                        arg_text,
                        SYNTHETIC_TOKEN,
                        "token value leaked into adb argv",
                    )

            installed_path = fake.state_dir / "installed.bin"
            self.assertTrue(
                installed_path.is_file(),
                "fake adb did not receive streamed token bytes",
            )
            self.assertEqual(
                installed_path.read_bytes(),
                VALID_TOKEN_BYTES,
                "token bytes must be preserved exactly",
            )

    def test_script_has_no_world_readable_temp_install_path(self) -> None:
        source = SCRIPT_PATH.read_text(encoding="utf-8")
        self.assertTrue(
            "/data/local/tmp/steam-token.txt" not in source,
            "script still references /data/local/tmp/steam-token.txt",
        )
        self.assertTrue(
            "adb push" not in source,
            "script still uses adb push for the token",
        )

    def test_missing_or_malformed_token_is_rejected_before_adb(self) -> None:
        cases = {
            "missing file": None,
            "empty token value": EMPTY_VALUE_BYTES,
            "missing steamid": MISSING_STEAMID_BYTES,
            "garbage": b"not a steam token\n",
        }
        for label, content in cases.items():
            with self.subTest(case=label):
                with tempfile.TemporaryDirectory() as tmp:
                    fake = FakeAdb(Path(tmp))
                    token_path = Path(tmp) / "steam-token.txt"
                    if content is not None:
                        token_path.write_bytes(content)

                    result = fake.run(token_path)

                    self.assertNotEqual(
                        result.returncode,
                        0,
                        f"{label} token must be rejected",
                    )
                    self.assertEqual(
                        fake.events(),
                        [],
                        f"{label} token must be rejected before adb is invoked",
                    )
                    combined = result.stdout + result.stderr
                    for secret in (
                        MALFORMED_STEAM_ID,
                        MALFORMED_TOKEN,
                    ):
                        self.assert_no_secret(
                            combined,
                            secret,
                            "malformed token value leaked in script output",
                        )

    def test_verification_failure_is_reported_without_leaking_token(self) -> None:
        size = len(VALID_TOKEN_BYTES)
        cases = {
            "wrong mode": f"644 {size}",
            "wrong size": f"600 {size + 1}",
        }
        for label, stat_output in cases.items():
            with self.subTest(case=label):
                with tempfile.TemporaryDirectory() as tmp:
                    fake = FakeAdb(Path(tmp))
                    token_path = Path(tmp) / "steam-token.txt"
                    token_path.write_bytes(VALID_TOKEN_BYTES)

                    result = fake.run(
                        token_path,
                        extra_env={"FAKE_ADB_STAT_OUTPUT": stat_output},
                    )

                    self.assertNotEqual(
                        result.returncode,
                        0,
                        f"{label} must fail verification",
                    )
                    combined = result.stdout + result.stderr
                    self.assert_no_secret(
                        combined,
                        SYNTHETIC_STEAM_ID,
                        "steamid value leaked on verification failure",
                    )
                    self.assert_no_secret(
                        combined,
                        SYNTHETIC_TOKEN,
                        "token value leaked on verification failure",
                    )
                    self.assertTrue(
                        "verification failed" in result.stderr.lower(),
                        "verification failure must be explained on stderr",
                    )
                    stat_events = [
                        event
                        for event in fake.events()
                        if "stat" in " ".join(str(arg) for arg in event["argv"])
                    ]
                    self.assertTrue(
                        stat_events,
                        "script must stat the installed token to verify it",
                    )


if __name__ == "__main__":
    unittest.main(verbosity=2)
