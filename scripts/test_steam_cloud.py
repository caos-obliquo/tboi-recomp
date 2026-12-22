#!/usr/bin/env python3
"""Deterministic local tests for scripts/push-steam-token.sh.

Uses a fake ``adb`` executable on PATH; never contacts a device and never
prints token values.
"""

from __future__ import annotations

import base64
import calendar
import json
import os
import re
import shutil
import subprocess
import tempfile
import unittest
from pathlib import Path

SCRIPT_DIR = Path(__file__).resolve().parent
SCRIPT_PATH = SCRIPT_DIR / "push-steam-token.sh"
REPO_ROOT = SCRIPT_DIR.parent
JNI_C_PATH = REPO_ROOT / "android" / "android_jni.c"
UPSTREAM_ROOT = REPO_ROOT / "src" / "erofey88"
UPSTREAM_SYNC_C = (
    UPSTREAM_ROOT / "sources" / "isaac-switch-native"
    / "host" / "native" / "native_steamsync.c"
)
UPSTREAM_SYNC_H = UPSTREAM_SYNC_C.with_suffix(".h")
PATCH3_PATH = REPO_ROOT / "patches" / "0003-steamsync-conflict-defer.patch"
README_PATH = REPO_ROOT / "README.md"
CLOUD_DOC_PATH = REPO_ROOT / "docs" / "steam-cloud-menu.md"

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


CLOUD_BLOCK_BEGIN = "/* STEAM_CLOUD_HOST_BEGIN"
CLOUD_BLOCK_END = "/* STEAM_CLOUD_HOST_END */"


def extract_cloud_host_block(source: str) -> str:
    begin = source.find(CLOUD_BLOCK_BEGIN)
    if begin < 0:
        raise AssertionError("missing STEAM_CLOUD_HOST_BEGIN marker")
    end = source.find(CLOUD_BLOCK_END, begin)
    if end < 0:
        raise AssertionError("missing STEAM_CLOUD_HOST_END marker")
    return source[begin:end]


HARNESS_HEADER = r"""
#include <errno.h>
#include <fcntl.h>
#include <limits.h>
#include <pthread.h>
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <sys/stat.h>
#include <sys/types.h>
#include <time.h>
#include <unistd.h>
"""

HARNESS_MAIN = r"""
static void print_state_pref(const char *pref, const steam_cloud_state *s) {
    printf("%sschema=%d sync=%d policy=%d corrupt=%d init=%d ls=%d le=%d "
           "lepoch=%lld sepoch=%lld pulled=%d pushed=%d conflicts=%d backups=%d\n",
           pref, s->schema, s->sync_enabled, s->conflict_policy,
           s->settings_corrupt, s->initialized, s->last_result_status,
           s->last_result_error, (long long)s->last_result_epoch,
           (long long)s->last_success_epoch, s->last_pulled, s->last_pushed,
           s->last_conflicts, s->last_backups);
}

static void print_status_values(const int *out) {
    for (int i = 0; i < CLOUD_STATUS_LEN; ++i) printf("%s%d", i ? " " : "", out[i]);
    printf("\n");
}

int main(int argc, char **argv) {
    if (argc < 2) return 2;
    const char *cmd = argv[1];
    if (!strcmp(cmd, "load")) {
        if (argc < 3) return 2;
        steam_cloud_state s;
        cloud_state_init(&s, argv[2], argc > 3 ? argv[3] : "");
        print_state_pref("", &s);
        return 0;
    }
    if (!strcmp(cmd, "set")) {
        if (argc < 5) return 2;
        steam_cloud_state s;
        cloud_state_init(&s, argv[2], "");
        int rc1 = cloud_set_enabled(&s, atoi(argv[3]));
        int rc2 = cloud_set_policy(&s, atoi(argv[4]));
        printf("rc_enabled=%d rc_policy=%d\n", rc1, rc2);
        print_state_pref("", &s);
        return 0;
    }
    if (!strcmp(cmd, "token_status")) {
        if (argc < 3) return 2;
        printf("%d\n", token_file_status(argv[2]));
        return 0;
    }
    if (!strcmp(cmd, "gate")) {
        if (argc < 8) return 2;
        steam_cloud_state s;
        cloud_state_init(&s, argv[2], "");
        s.sync_enabled = atoi(argv[6]);
        s.operation_active = atoi(argv[7]);
        int rc = cloud_request_manual(&s, atoi(argv[3]), atoi(argv[4]), atoi(argv[5]));
        printf("rc=%d active=%d\n", rc, s.operation_active);
        return 0;
    }
    if (!strcmp(cmd, "gate_prompt")) {
        if (argc < 4) return 2;
        steam_cloud_state s;
        cloud_state_init(&s, argv[2], "");
        s.sync_enabled = 1;
        int pid = cloud_prompt_begin(&s, 1700000000, 1700000100);
        int rc = cloud_request_manual(&s, 0, atoi(argv[3]), 1);
        printf("pid=%d rc=%d active=%d\n", pid, rc, s.operation_active);
        return 0;
    }
    if (!strcmp(cmd, "status")) {
        if (argc < 5) return 2;
        steam_cloud_state s;
        cloud_state_init(&s, argv[2], "");
        int env_disabled = atoi(argv[3]);
        int in_run = atoi(argv[4]);
        int token_state = argc > 5 ? atoi(argv[5]) : cloud_token_state_for_dir(s.app_dir);
        int out[CLOUD_STATUS_LEN];
        cloud_fill_status(&s, env_disabled, in_run, token_state, out);
        print_status_values(out);
        return 0;
    }
    if (!strcmp(cmd, "status_defaults")) {
        steam_cloud_state s;
        memset(&s, 0, sizeof s);
        int out[CLOUD_STATUS_LEN];
        cloud_fill_status(&s, 0, 0, 0, out);
        print_status_values(out);
        return 0;
    }
    if (!strcmp(cmd, "policy")) {
        if (argc < 3) return 2;
        steam_cloud_state s;
        cloud_state_init(&s, argv[2], "");
        for (int p = -1; p <= 3; p += 1)
            printf("norm %d=%d\n", p, cloud_normalize_policy(p));
        printf("norm 99=%d\n", cloud_normalize_policy(99));
        s.last_success_epoch = 0;
        for (int p = 0; p <= 2; ++p)
            printf("choice0 %d=%d\n", p, cloud_explicit_policy_choice(&s, p));
        s.last_success_epoch = 123;
        for (int p = 0; p <= 2; ++p)
            printf("choice1 %d=%d\n", p, cloud_explicit_policy_choice(&s, p));
        for (int m = 0; m <= 1; ++m)
            for (int p = 0; p <= 2; ++p)
                printf("askmode %d %d=%d\n", m, p, cloud_ask_mode(m, p));
        return 0;
    }
    if (!strcmp(cmd, "desc")) {
        for (int i = 2; i < argc; ++i)
            printf("desc %d=%lld\n", i - 2,
                   (long long)cloud_parse_desc_mtime(argv[i]));
        return 0;
    }
    if (!strcmp(cmd, "askmap")) {
        for (int p = 0; p <= 3; ++p)
            printf("choice %d=%d\n", p, cloud_ask_return_for_choice(p));
        printf("auto=%d\n", cloud_auto_conflict_return());
        return 0;
    }
    if (!strcmp(cmd, "cancel")) {
        if (argc < 3) return 2;
        steam_cloud_state s;
        cloud_state_init(&s, argv[2], "");
        pthread_mutex_t mu = PTHREAD_MUTEX_INITIALIZER;
        pthread_cond_t cv = PTHREAD_COND_INITIALIZER;
        int id = cloud_prompt_begin(&s, 1700000000, 1700000100);
        int cancelled = cloud_cancel_for_run(&s);
        int choice;
        pthread_mutex_lock(&mu);
        choice = cloud_prompt_wait(&s, &mu, &cv, id, 1000);
        pthread_mutex_unlock(&mu);
        int out[CLOUD_STATUS_LEN];
        cloud_fill_status(&s, 0, 0, 1, out);
        printf("cancel=%d choice=%d pending=%d cancel_pending=%d flags=%d\n",
               cancelled, choice, s.pending_prompt_id, s.cancel_pending, out[1]);
        return 0;
    }
    if (!strcmp(cmd, "slotcount")) {
        for (int is_push = 0; is_push <= 1; ++is_push) {
            int d = 0, u = 0, f = 0;
            cloud_count_slot_status(is_push, CLOUD_SLOT_DOWNLOADED, &d, &u, &f);
            cloud_count_slot_status(is_push, CLOUD_SLOT_UPLOAD, &d, &u, &f);
            cloud_count_slot_status(is_push, CLOUD_SLOT_UPLOAD, &d, &u, &f);
            cloud_count_slot_status(is_push, CLOUD_SLOT_FAILED, &d, &u, &f);
            cloud_count_slot_status(is_push, CLOUD_SLOT_DEFERRED, &d, &u, &f);
            printf("push=%d d=%d u=%d f=%d\n", is_push, d, u, f);
        }
        return 0;
    }
    if (!strcmp(cmd, "prompt")) {
        if (argc < 3) return 2;
        steam_cloud_state s;
        cloud_state_init(&s, argv[2], "");
        pthread_mutex_t mu = PTHREAD_MUTEX_INITIALIZER;
        pthread_cond_t cv = PTHREAD_COND_INITIALIZER;
        int id1 = cloud_prompt_begin(&s, 1700000000, 1700000100);
        int out[CLOUD_STATUS_LEN];
        cloud_fill_status(&s, 0, 0, 1, out);
        printf("pending flags=%d live=%d id=%d local=%d remote=%d\n",
               out[1], out[3], out[12], out[13], out[14]);
        printf("id1=%d\n", id1);
        printf("wrong=%d\n", cloud_resolve_prompt(&s, 99, 1));
        printf("badchoice=%d\n", cloud_resolve_prompt(&s, id1, 3));
        printf("resolve1=%d\n", cloud_resolve_prompt(&s, id1, 2));
        pthread_mutex_lock(&mu);
        int w1 = cloud_prompt_wait(&s, &mu, &cv, id1, 100);
        pthread_mutex_unlock(&mu);
        printf("wait1=%d\n", w1);
        printf("double=%d\n", cloud_resolve_prompt(&s, id1, 1));
        int id2 = cloud_prompt_begin(&s, 100, 200);
        printf("id2=%d id2_value=%d\n", id2, id2);
        pthread_mutex_lock(&mu);
        int w2 = cloud_prompt_wait(&s, &mu, &cv, id2, 20);
        pthread_mutex_unlock(&mu);
        printf("wait2=%d\n", w2);
        printf("stale_timeout=%d\n", cloud_resolve_prompt(&s, id2, 1));
        int id3 = cloud_prompt_begin(&s, 300, 400);
        printf("resolve3=%d\n", cloud_resolve_prompt(&s, id3, 0));
        pthread_mutex_lock(&mu);
        int w3 = cloud_prompt_wait(&s, &mu, &cv, id3, 100);
        pthread_mutex_unlock(&mu);
        printf("wait3=%d\n", w3);
        int id4 = cloud_prompt_begin(&s, 500, 600);
        printf("abort4=%d\n", cloud_prompt_abort(&s, id4));
        printf("after_abort=%d\n", cloud_resolve_prompt(&s, id4, 1));
        pthread_mutex_lock(&mu);
        int w4 = cloud_prompt_wait(&s, &mu, &cv, id4, 10);
        pthread_mutex_unlock(&mu);
        printf("wait4=%d\n", w4);
        cloud_fill_status(&s, 0, 0, 1, out);
        printf("after_pending flags=%d live=%d id=%d\n", out[1], out[3], out[12]);
        return 0;
    }
    if (!strcmp(cmd, "finish")) {
        if (argc < 5) return 2;
        steam_cloud_state s;
        cloud_state_init(&s, argv[2], "");
        int64_t now = (int64_t)strtoll(argv[4], NULL, 10);
        cloud_attempt_result r;
        memset(&r, 0, sizeof r);
        r.transport_error = CLOUD_CAT_NONE;
        const char *kind = argv[3];
        if (!strcmp(kind, "success")) {
            r.rc = 0; r.downloaded = 2; r.uploaded = 1; r.backups = 1;
        } else if (!strcmp(kind, "partial")) {
            r.rc = -1; r.downloaded = 1; r.failed_slots = 1; r.backups = 1;
            r.transport_error = CLOUD_CAT_OFFLINE;
        } else if (!strcmp(kind, "timeout")) {
            r.rc = -1; r.transport_error = CLOUD_CAT_TIMEOUT;
        } else if (!strcmp(kind, "conflict")) {
            r.rc = 0; r.conflicts = 1; r.unresolved_conflict = 1; r.backups = 2;
        } else if (!strcmp(kind, "resolved_conflict")) {
            r.rc = 0; r.conflicts = 1; r.unresolved_conflict = 0; r.backups = 2;
        } else if (!strcmp(kind, "deferred")) {
            r.rc = CLOUD_SYNC_DEFERRED_RC; r.deferred = 1;
        } else if (!strcmp(kind, "skip_no_token")) {
            r.rc = -1; r.skip_error = CLOUD_CAT_NO_TOKEN;
        } else if (!strcmp(kind, "skip_in_run")) {
            r.rc = -1; r.skip_error = CLOUD_CAT_IN_RUN;
        } else if (!strcmp(kind, "skip_env")) {
            r.rc = -1; r.skip_error = CLOUD_CAT_ENV_DISABLED;
        } else if (!strcmp(kind, "skip_sync_disabled")) {
            r.rc = -1; r.skip_error = CLOUD_CAT_SYNC_DISABLED;
        } else if (!strcmp(kind, "skip_token_invalid")) {
            r.rc = -1; r.skip_error = CLOUD_CAT_TOKEN_INVALID;
        } else if (!strcmp(kind, "skip_save_invalid")) {
            r.rc = -1; r.skip_error = CLOUD_CAT_SAVE_INVALID;
        } else {
            return 2;
        }
        int frc = cloud_finish_attempt(&s, now, &r);
        printf("frc=%d\n", frc);
        print_state_pref("state ", &s);
        steam_cloud_state reloaded;
        cloud_state_init(&reloaded, argv[2], "");
        print_state_pref("reloaded ", &reloaded);
        return 0;
    }
    if (!strcmp(cmd, "backup")) {
        if (argc < 6) return 2;
        int64_t now = (int64_t)strtoll(argv[5], NULL, 10);
        int count = cloud_backup_saves(argv[2], argv[3], argv[4], now);
        printf("count=%d\n", count);
        return 0;
    }
    return 2;
}
"""


class CloudHostHarness:
    """Compiles the pure native Cloud state section with a host C compiler."""

    def __init__(self, root: Path) -> None:
        self.root = root
        source = JNI_C_PATH.read_text(encoding="utf-8")
        block = extract_cloud_host_block(source)
        self.source_path = root / "cloud_block.c"
        self.exe = root / "cloud_harness"
        self.source_path.write_text(
            HARNESS_HEADER + "\n" + block + "\n" + HARNESS_MAIN,
            encoding="utf-8",
        )
        cc = shutil.which("cc") or shutil.which("gcc") or shutil.which("clang")
        if not cc:
            raise unittest.SkipTest("no host C compiler available")
        result = subprocess.run(
            [cc, "-std=gnu11", "-Wall", "-Wextra", "-Werror",
             "-Wno-unused-function", "-Wno-unused-parameter",
             "-D_GNU_SOURCE", "-pthread",
             str(self.source_path), "-o", str(self.exe)],
            stdout=subprocess.PIPE,
            stderr=subprocess.PIPE,
            text=True,
            encoding="utf-8",
            errors="replace",
            check=False,
        )
        if result.returncode != 0:
            raise AssertionError(
                "native Cloud harness build failed:\n" + result.stdout + result.stderr
            )

    def run(self, *args: object, check: bool = True) -> subprocess.CompletedProcess[str]:
        argv = [str(self.exe)] + [str(a) for a in args]
        env = os.environ.copy()
        env["TZ"] = "UTC"
        result = subprocess.run(
            argv,
            env=env,
            stdout=subprocess.PIPE,
            stderr=subprocess.PIPE,
            text=True,
            encoding="utf-8",
            errors="replace",
            check=False,
        )
        if check and result.returncode != 0:
            raise AssertionError(
                f"harness failed: {argv}\n{result.stdout}{result.stderr}"
            )
        return result

    def state_fields(self, *args: object, prefix: str = "") -> dict[str, int]:
        result = self.run(*args)
        for line in result.stdout.splitlines():
            if line.startswith(prefix + "schema="):
                fields: dict[str, int] = {}
                for part in line[len(prefix):].split():
                    key, _, val = part.partition("=")
                    fields[key] = int(val)
                return fields
        raise AssertionError("state line missing in harness output:\n" + result.stdout)

    def status(self, *args: object) -> list[int]:
        result = self.run("status", *args)
        for line in result.stdout.splitlines():
            parts = line.strip().split()
            if len(parts) == 16 and all(p.lstrip("-").isdigit() for p in parts):
                return [int(p) for p in parts]
        raise AssertionError("status line missing in harness output:\n" + result.stdout)


SETTINGS_FILENAME = "steam-cloud-settings.txt"
SETTINGS_KEYS = {
    "schema", "sync_enabled", "conflict_policy", "last_result_status",
    "last_result_error", "last_result_epoch", "last_success_epoch",
    "last_pulled", "last_pushed", "last_conflicts", "last_backups",
}


class SteamCloudNativeSettingsTest(unittest.TestCase):
    @classmethod
    def setUpClass(cls) -> None:
        cls.tmp = tempfile.TemporaryDirectory()
        cls.root = Path(cls.tmp.name)
        build_dir = cls.root / "build"
        build_dir.mkdir()
        cls.harness = CloudHostHarness(build_dir)

    @classmethod
    def tearDownClass(cls) -> None:
        cls.tmp.cleanup()

    def make_dirs(self) -> tuple[Path, Path]:
        case = Path(tempfile.mkdtemp(prefix="cloud-case-", dir=self.root))
        app = case / "app"
        saves = case / "saves"
        app.mkdir()
        saves.mkdir()
        return app, saves

    def test_missing_settings_defaults_and_snapshot_schema(self) -> None:
        app, saves = self.make_dirs()
        state = self.harness.state_fields("load", app, saves)
        self.assertEqual(state["schema"], 1)
        self.assertEqual(state["sync"], 0)
        self.assertEqual(state["policy"], 0)
        self.assertEqual(state["corrupt"], 0)
        self.assertEqual(state["ls"], 0)
        self.assertEqual(state["le"], 0)
        result = self.harness.run("status_defaults")
        status = [int(x) for x in result.stdout.strip().split()]
        self.assertEqual(len(status), 16)
        self.assertEqual(status[0], 1)
        self.assertEqual(status[1:], [0] * 15)

    def test_settings_roundtrip_atomic_mode_whitelist_no_secrets(self) -> None:
        app, _ = self.make_dirs()
        result = self.harness.run("set", app, 1, 2)
        lines = result.stdout.splitlines()
        self.assertEqual(lines[0], "rc_enabled=0 rc_policy=0")
        path = app / SETTINGS_FILENAME
        self.assertTrue(path.is_file())
        self.assertEqual(path.stat().st_mode & 0o777, 0o600)
        self.assertFalse(app.joinpath(SETTINGS_FILENAME + ".tmp").exists())
        content = path.read_text(encoding="utf-8")
        parsed = {}
        for line in content.splitlines():
            key, sep, value = line.partition("=")
            self.assertEqual(sep, "=", "every settings line must be key=value")
            parsed[key] = value
        self.assertEqual(set(parsed.keys()), SETTINGS_KEYS)
        self.assertEqual(parsed["schema"], "1")
        self.assertEqual(parsed["sync_enabled"], "1")
        self.assertEqual(parsed["conflict_policy"], "keep_remote")
        for secret in (SYNTHETIC_TOKEN, SYNTHETIC_STEAM_ID):
            self.assertNotIn(secret, content)
        self.assertNotIn("token", content)
        self.assertNotIn("steamid", content)
        self.assertNotIn(str(app), content)
        reloaded = self.harness.state_fields("load", app)
        self.assertEqual(reloaded["sync"], 1)
        self.assertEqual(reloaded["policy"], 2)
        self.assertEqual(reloaded["corrupt"], 0)
        # Unknown policy values normalize to Ask and persist safely.
        result = self.harness.run("set", app, 0, 99)
        self.assertIn("rc_enabled=0 rc_policy=0", result.stdout)
        reloaded = self.harness.state_fields("load", app)
        self.assertEqual(reloaded["sync"], 0)
        self.assertEqual(reloaded["policy"], 0)

    def test_corrupt_and_insecure_settings_fail_closed(self) -> None:
        cases = {
            "unknown key": "schema=1\nsync_enabled=1\naccount=x\n",
            "unknown policy": "schema=1\nsync_enabled=1\nconflict_policy=overwrite\n",
            "bad schema": "schema=2\nsync_enabled=1\nconflict_policy=ask\n",
            "bad bool": "schema=1\nsync_enabled=yes\n",
            "duplicate key": "schema=1\nsync_enabled=1\nsync_enabled=0\n",
            "truncated value": "schema=1\nsync_enabled=1\nconflict_policy=keep_lo",
            "missing schema": "sync_enabled=1\nconflict_policy=ask\n",
            "raw token": VALID_TOKEN_BYTES.decode("utf-8"),
        }
        for label, content in cases.items():
            with self.subTest(case=label):
                app, _ = self.make_dirs()
                path = app / SETTINGS_FILENAME
                path.write_text(content, encoding="utf-8")
                path.chmod(0o600)
                state = self.harness.state_fields("load", app)
                self.assertEqual(state["sync"], 0, f"{label} must default sync off")
                self.assertEqual(state["policy"], 0, f"{label} must default to ask")
                self.assertEqual(state["corrupt"], 1, f"{label} must flag corrupt")
                self.assertFalse(path.exists(), f"{label} corrupt file moved aside")
                self.assertTrue(app.joinpath(SETTINGS_FILENAME + ".corrupt").exists())
                for secret in (SYNTHETIC_TOKEN, SYNTHETIC_STEAM_ID):
                    self.assertNotIn(secret, str(state))
        # Insecure mode is rejected as corrupt and does not trust values.
        app, _ = self.make_dirs()
        path = app / SETTINGS_FILENAME
        path.write_text("schema=1\nsync_enabled=1\nconflict_policy=keep_local\n",
                        encoding="utf-8")
        path.chmod(0o644)
        state = self.harness.state_fields("load", app)
        self.assertEqual(state["sync"], 0)
        self.assertEqual(state["policy"], 0)
        self.assertEqual(state["corrupt"], 1)

    def test_token_status_matrix_is_presence_only(self) -> None:
        app, _ = self.make_dirs()
        tok = app / "steam-token.txt"
        self.assertEqual(self.harness.run("token_status", tok).stdout.strip(), "0")
        tok.write_bytes(VALID_TOKEN_BYTES)
        tok.chmod(0o600)
        self.assertEqual(self.harness.run("token_status", tok).stdout.strip(), "1")
        tok.chmod(0o644)
        self.assertEqual(self.harness.run("token_status", tok).stdout.strip(), "-1")
        tok.chmod(0o600)
        tok.unlink()
        tok.mkdir(mode=0o700)
        self.assertEqual(self.harness.run("token_status", tok).stdout.strip(), "-1")

    def test_status_snapshot_flags_and_token_presence(self) -> None:
        app, _ = self.make_dirs()
        settings = app / SETTINGS_FILENAME
        settings.write_text("schema=1\nsync_enabled=1\nconflict_policy=keep_local\n",
                            encoding="utf-8")
        settings.chmod(0o600)
        tok = app / "steam-token.txt"
        tok.write_bytes(VALID_TOKEN_BYTES)
        tok.chmod(0o600)
        status = self.harness.status(app, 0, 1)
        self.assertEqual(status[0], 1)
        self.assertEqual(status[2], 1)
        flags = status[1]
        self.assertTrue(flags & 1 << 0, "sync_enabled flag")
        self.assertFalse(flags & 1 << 1, "env_disabled flag clear")
        self.assertTrue(flags & 1 << 2, "token present flag")
        self.assertTrue(flags & 1 << 3, "token valid private flag")
        self.assertTrue(flags & 1 << 4, "in_run flag")
        status_env = self.harness.status(app, 1, 0)
        self.assertTrue(status_env[1] & 1 << 1, "env disabled flag")
        self.assertFalse(status_env[1] & 1 << 4, "in_run clear")
        tok.chmod(0o644)
        status_bad = self.harness.status(app, 0, 0)
        self.assertTrue(status_bad[1] & 1 << 2, "present but invalid token flag")
        self.assertFalse(status_bad[1] & 1 << 3, "invalid token validity flag")
        for status_row in (status, status_env, status_bad):
            self.assertEqual(len(status_row), 16)
            self.assertEqual(status_row[15], 0)
            self.assertNotIn(SYNTHETIC_TOKEN, " ".join(map(str, status_row)))
            self.assertNotIn(SYNTHETIC_STEAM_ID, " ".join(map(str, status_row)))

    def test_policy_mapping_and_missing_cache_no_overwrite(self) -> None:
        app, _ = self.make_dirs()
        result = self.harness.run("policy", app)
        out = result.stdout
        self.assertIn("norm -1=0", out)
        self.assertIn("norm 0=0", out)
        self.assertIn("norm 1=1", out)
        self.assertIn("norm 2=2", out)
        self.assertIn("norm 3=0", out)
        self.assertIn("norm 99=0", out)
        # Missing sync cache is always defer (2), never an overwrite.
        self.assertIn("choice0 0=2", out)
        self.assertIn("choice0 1=2", out)
        self.assertIn("choice0 2=2", out)
        # Patched upstream ask contract (patch 0003): 0 = keep the phone copy,
        # 1 = use the cloud copy, 2 = defer with no mutation. keep_local must
        # therefore be 0 and keep_remote 1.
        self.assertIn("choice1 1=0", out)
        self.assertIn("choice1 2=1", out)
        self.assertIn("askmode 0 0=0", out)
        self.assertIn("askmode 0 1=0", out)
        self.assertIn("askmode 0 2=0", out)
        self.assertIn("askmode 1 0=2", out)
        self.assertIn("askmode 1 1=1", out)
        self.assertIn("askmode 1 2=1", out)

    def test_ask_choice_maps_to_upstream_boolean_and_defer(self) -> None:
        app, _ = self.make_dirs()
        out = self.harness.run("askmap", app).stdout
        # Java choices: 0=cancel, 1=keep_local, 2=keep_remote.
        # Patched upstream ask return: 0=keep_local, 1=use_cloud, 2=defer.
        self.assertIn("choice 0=2", out)
        self.assertIn("choice 1=0", out)
        self.assertIn("choice 2=1", out)
        self.assertIn("choice 3=2", out)
        # Automatic startup/quit path always defers on conflict.
        self.assertIn("auto=2", out)

    def test_cancel_for_run_resolves_pending_prompt_without_mutation(self) -> None:
        app, _ = self.make_dirs()
        out = self.harness.run("cancel", app).stdout.strip()
        # Prompt resolved as cancel (choice 0), pending reset, cancel flag set,
        # and conflict-pending flag cleared from the status snapshot.
        self.assertEqual(out, "cancel=1 choice=0 pending=0 cancel_pending=1 flags=12")

    def test_slot_status_counting_ignores_pull_upload_pending(self) -> None:
        app, _ = self.make_dirs()
        out = self.harness.run("slotcount", app).stdout
        # A pull's ISAAC_SYNC_SLOT_UPLOAD is "pending upload at exit", not an
        # upload that already happened; only a push counts uploaded slots.
        self.assertIn("push=0 d=1 u=0 f=1", out)
        self.assertIn("push=1 d=1 u=2 f=1", out)

    def test_manual_request_gates(self) -> None:
        app, _ = self.make_dirs()
        # app, env, in_run, token_state, enabled, active
        cases = [
            ("env disabled", (str(app), 1, 0, 1, 1, 0), -5, 0),
            ("not initialized", ("", 0, 0, 1, 1, 0), -1, 0),
            ("in run", (str(app), 0, 1, 1, 1, 0), -2, 0),
            ("busy", (str(app), 0, 0, 1, 1, 1), -3, 1),
            ("sync off", (str(app), 0, 0, 1, 0, 0), -4, 0),
            ("no token", (str(app), 0, 0, 0, 1, 0), -6, 0),
            ("invalid token", (str(app), 0, 0, -1, 1, 0), -7, 0),
            ("allowed", (str(app), 0, 0, 1, 1, 0), 0, 1),
        ]
        for label, args, expected_rc, expected_active in cases:
            with self.subTest(case=label):
                result = self.harness.run("gate", *args)
                self.assertEqual(
                    result.stdout.strip(),
                    f"rc={expected_rc} active={expected_active}",
                    label,
                )

    def test_finish_result_semantics_no_false_success(self) -> None:
        app, _ = self.make_dirs()
        now = 1900000000
        success = self.harness.run("finish", app, "success", now)
        self.assertIn("frc=0", success.stdout)
        state = self.harness.state_fields("load", app)
        self.assertEqual(state["ls"], 1)
        self.assertEqual(state["le"], 0)
        self.assertEqual(state["sepoch"], now)
        self.assertEqual(state["pulled"], 2)
        self.assertEqual(state["pushed"], 1)
        self.assertEqual(state["backups"], 1)
        # Partial/failure/conflict must not advance last_success_epoch.
        for kind, expected_status, expected_error in (
            ("partial", 2, 9),
            ("timeout", 6, 2),
            ("conflict", 3, 8),
            ("resolved_conflict", 3, 8),
            ("deferred", 4, 7),
            ("skip_no_token", 5, 3),
            ("skip_in_run", 4, 7),
        ):
            with self.subTest(kind=kind):
                app2, _ = self.make_dirs()
                # Seed a confirmed baseline then attempt a non-success result.
                seed = self.harness.run("finish", app2, "success", 1500000000)
                self.assertIn("frc=0", seed.stdout)
                res = self.harness.run("finish", app2, kind, now)
                self.assertIn("frc=0", res.stdout)
                lines = [ln for ln in res.stdout.splitlines() if "schema=" in ln]
                self.assertTrue(lines)
                current = {}
                for part in lines[0].split():
                    key, _, val = part.partition("=")
                    if key != "state":
                        current[key] = int(val)
                self.assertEqual(current["ls"], expected_status)
                self.assertEqual(current["le"], expected_error)
                self.assertEqual(current["sepoch"], 1500000000)
                self.assertEqual(current["lepoch"], now)
                reloaded = self.harness.state_fields("load", app2)
                self.assertEqual(reloaded["ls"], expected_status)
                self.assertEqual(reloaded["le"], expected_error)
                self.assertEqual(reloaded["sepoch"], 1500000000)

    def test_conflict_prompt_bridge_ids_choices_stale_timeout(self) -> None:
        app, _ = self.make_dirs()
        out = self.harness.run("prompt", app).stdout
        self.assertIn("pending flags=", out)
        self.assertIn("live=3", out)
        self.assertIn("id=1 local=1700000000 remote=1700000100", out)
        self.assertIn("id1=1", out)
        self.assertIn("wrong=-9", out)          # stale prompt id
        self.assertIn("badchoice=-8", out)      # invalid choice
        self.assertIn("resolve1=0", out)
        self.assertIn("wait1=2", out)           # keep_remote choice preserved
        self.assertIn("double=-9", out)         # cannot answer same prompt twice
        self.assertIn("id2=2", out)
        self.assertIn("wait2=0", out)           # timeout cancels/no mutation
        self.assertIn("stale_timeout=-9", out)
        self.assertIn("resolve3=0", out)
        self.assertIn("wait3=0", out)           # cancel choice 0
        self.assertIn("abort4=0", out)
        self.assertIn("after_abort=-9", out)
        self.assertIn("wait4=0", out)           # unavailable/closed cancels
        self.assertIn("after_pending flags=12 live=0 id=0", out)

    def test_desc_mtime_parser_never_stores_descriptions(self) -> None:
        result = self.harness.run(
            "desc", "", "local 1700000000", "remote 1700000100",
            "garbage", "12345", "9000000000", "2000000000 bytes",
        )
        lines = result.stdout.splitlines()
        self.assertEqual(lines[0], "desc 0=0")
        self.assertEqual(lines[1], "desc 1=1700000000")
        self.assertEqual(lines[2], "desc 2=1700000100")
        self.assertEqual(lines[3], "desc 3=0")
        self.assertEqual(lines[4], "desc 4=0")
        self.assertEqual(lines[5], "desc 5=0")
        self.assertEqual(lines[6], "desc 6=2000000000")

    def test_backup_before_replace_copies_saves_metadata_only(self) -> None:
        app, saves = self.make_dirs()
        (saves / "persistentgamedata1.dat").write_bytes(b"save-one")
        (saves / "persistentgamedata2.dat").write_bytes(b"save-two")
        now = 1700000000
        result = self.harness.run("backup", app, saves, "pull", now)
        self.assertEqual(result.stdout.strip(), "count=2")
        base = app / "steam-cloud-backup"
        self.assertEqual(base.stat().st_mode & 0o777, 0o700)
        stamp_dirs = sorted(p for p in base.iterdir() if p.is_dir())
        self.assertEqual(len(stamp_dirs), 1)
        self.assertEqual(stamp_dirs[0].name, "20231114T221320Z")
        self.assertEqual(stamp_dirs[0].stat().st_mode & 0o777, 0o700)
        copy1 = stamp_dirs[0] / "persistentgamedata1.dat"
        copy2 = stamp_dirs[0] / "persistentgamedata2.dat"
        self.assertEqual(copy1.read_bytes(), b"save-one")
        self.assertEqual(copy2.read_bytes(), b"save-two")
        self.assertEqual(copy1.stat().st_mode & 0o777, 0o600)
        manifest = (stamp_dirs[0] / "manifest.txt").read_text(encoding="utf-8")
        self.assertEqual(
            manifest,
            "schema=1\nside=local\noperation=pull\nstamp=20231114T221320Z\n"
            "slot=1\nslot=2\ncopies=2\n",
        )
        self.assertNotIn(str(app), manifest)
        self.assertNotIn(str(saves), manifest)
        # Same timestamp still creates a fresh directory (no overwrite).
        result2 = self.harness.run("backup", app, saves, "push", now)
        self.assertEqual(result2.stdout.strip(), "count=2")
        dirs = sorted(p.name for p in base.iterdir() if p.is_dir())
        self.assertEqual(len(dirs), 2)
        self.assertIn("20231114T221320Z-1", dirs)

    def test_backup_includes_all_six_synced_slot_files(self) -> None:
        app, saves = self.make_dirs()
        names = [
            "persistentgamedata1.dat", "persistentgamedata2.dat",
            "persistentgamedata3.dat", "gamestate1.dat",
            "gamestate2.dat", "gamestate3.dat",
        ]
        for idx, name in enumerate(names, start=1):
            (saves / name).write_bytes(f"save-{idx}".encode("ascii"))
        now = 1700000000
        result = self.harness.run("backup", app, saves, "pull", now)
        self.assertEqual(result.stdout.strip(), "count=6")
        stamp = app / "steam-cloud-backup" / "20231114T221320Z"
        for idx, name in enumerate(names, start=1):
            copy = stamp / name
            self.assertTrue(copy.is_file(), f"missing backup copy {name}")
            self.assertEqual(copy.read_bytes(), f"save-{idx}".encode("ascii"))
            self.assertEqual(copy.stat().st_mode & 0o777, 0o600)
        manifest = (stamp / "manifest.txt").read_text(encoding="utf-8")
        self.assertEqual(
            manifest,
            "schema=1\nside=local\noperation=pull\nstamp=20231114T221320Z\n"
            "slot=1\nslot=2\nslot=3\nslot=4\nslot=5\nslot=6\ncopies=6\n",
        )

    def test_uninitialized_state_fails_closed(self) -> None:
        state = self.harness.state_fields("load", "")
        self.assertEqual(state["init"], 0)
        self.assertEqual(state["schema"], 1)
        self.assertEqual(state["sync"], 0)
        self.assertEqual(state["policy"], 0)
        result = self.harness.run("set", "", 1, 2)
        self.assertEqual(
            result.stdout.splitlines()[0], "rc_enabled=-1 rc_policy=-1"
        )
        gate = self.harness.run("gate", "", 0, 0, 1, 1, 0)
        self.assertEqual(gate.stdout.strip(), "rc=-1 active=0")

    def test_finish_skip_category_mapping(self) -> None:
        app, _ = self.make_dirs()
        now = 1900000000
        cases = (
            ("skip_env", 5, 6),
            ("skip_sync_disabled", 5, 5),
            ("skip_token_invalid", 5, 4),
            ("skip_save_invalid", 6, 11),
        )
        for kind, expected_status, expected_error in cases:
            with self.subTest(kind=kind):
                app2, _ = self.make_dirs()
                self.assertIn(
                    "frc=0",
                    self.harness.run("finish", app2, "success", 1500000000).stdout,
                )
                result = self.harness.run("finish", app2, kind, now)
                self.assertIn("frc=0", result.stdout)
                state = self.harness.state_fields("load", app2)
                self.assertEqual(state["ls"], expected_status)
                self.assertEqual(state["le"], expected_error)
                self.assertEqual(state["sepoch"], 1500000000)
                self.assertEqual(state["lepoch"], now)

    def test_manual_request_busy_while_prompt_pending(self) -> None:
        app, _ = self.make_dirs()
        out = self.harness.run("gate_prompt", app, 0).stdout.strip()
        self.assertEqual(out, "pid=1 rc=-3 active=0")
        in_run = self.harness.run("gate_prompt", app, 1).stdout.strip()
        self.assertEqual(in_run, "pid=1 rc=-2 active=0")

    def test_engine_conflict_descriptions_parse_to_timestamps(self) -> None:
        # native_steamsync.c:209 formats descriptions with strftime
        # "%Y-%m-%d %H:%M"; the status snapshot must carry real mtimes.
        expected = calendar.timegm((2023, 11, 14, 22, 13, 0))
        result = self.harness.run("desc", "2023-11-14 22:13", "unknown")
        lines = result.stdout.splitlines()
        self.assertEqual(lines[0], f"desc 0={expected}")
        self.assertEqual(lines[1], "desc 1=0")

    def test_status_snapshot_result_indices_are_exact(self) -> None:
        app, _ = self.make_dirs()
        settings = app / SETTINGS_FILENAME
        settings.write_text(
            "schema=1\nsync_enabled=1\nconflict_policy=keep_local\n",
            encoding="utf-8",
        )
        settings.chmod(0o600)
        self.assertIn("frc=0", self.harness.run("finish", app, "success", 1900000000).stdout)
        status = self.harness.status(app, 0, 0)
        expected = [1, 1 << 0, 1, 1, 1, 0, 1900000000, 1900000000, 2, 1, 0, 1, 0, 0, 0, 0]
        self.assertEqual(status, expected)

        app2, _ = self.make_dirs()
        app2.joinpath(SETTINGS_FILENAME).write_text(
            "schema=1\nsync_enabled=1\nconflict_policy=ask\n", encoding="utf-8"
        )
        app2.joinpath(SETTINGS_FILENAME).chmod(0o600)
        self.assertIn("frc=0", self.harness.run("finish", app2, "success", 1500000000).stdout)
        self.assertIn("frc=0", self.harness.run("finish", app2, "partial", 1900000000).stdout)
        status2 = self.harness.status(app2, 0, 0)
        expected2 = [1, 1 << 0, 0, 1, 2, 9, 1900000000, 1500000000, 1, 0, 0, 1, 0, 0, 0, 0]
        self.assertEqual(status2, expected2)

    def test_backup_rejects_symlink_base_dir(self) -> None:
        app, saves = self.make_dirs()
        (saves / "persistentgamedata1.dat").write_bytes(b"save-one")
        elsewhere = app.parent / "elsewhere"
        elsewhere.mkdir(mode=0o700)
        (app / "steam-cloud-backup").symlink_to(elsewhere)
        result = self.harness.run("backup", app, saves, "pull", 1700000000)
        self.assertEqual(result.stdout.strip(), "count=-1")
        self.assertEqual(list(elsewhere.iterdir()), [])


class SteamCloudNativeStaticTest(unittest.TestCase):
    @classmethod
    def setUpClass(cls) -> None:
        cls.source = JNI_C_PATH.read_text(encoding="utf-8")
        cls.cloud_block = extract_cloud_host_block(cls.source)

    def test_jni_entry_points_and_bridge_method(self) -> None:
        for name in (
            "steamCloudStatus", "steamCloudSetEnabled", "steamCloudSetPolicy",
            "steamCloudPullNow", "steamCloudPushNow", "steamCloudResolveConflict",
        ):
            self.assertIn(
                f"Java_org_tboi_recomp_NativeBridge_{name}",
                self.source,
                f"missing JNI entry point {name}",
            )
        self.assertIn("steamCloudStatus(JNIEnv *env, jclass cls", self.source)
        self.assertIn("CLOUD_STATUS_LEN", self.source)
        self.assertIn('CLOUD_BRIDGE_METHOD "steamCloudOnConflict"', self.source)
        self.assertIn('CLOUD_BRIDGE_SIG "(IJJ)V"', self.source)
        self.assertIn("NewGlobalRef", self.source)
        self.assertIn("steam_cloud_bridge_init((void *)vm)", self.source)
        self.assertIn("GetStaticMethodID", self.source)

    def test_ask_hook_marshalled_and_auto_non_interactive(self) -> None:
        self.assertIn("isaac_steamsync_set_ask(steam_sync_ask, &ask_ctx)", self.source)
        self.assertIn("isaac_steamsync_set_ask(NULL, NULL)", self.source)
        # Both manual and automatic paths install the ask hook with prompt=1;
        # automatic mode returns the patched defer code without waiting on UI.
        self.assertIn("cfg.prompt = 1;", self.source)
        self.assertNotIn("cfg.prompt = (mode != CLOUD_ASK_MODE_NONE) ? 1 : 0",
                         self.source)
        self.assertIn("return cloud_auto_conflict_return();", self.source)
        self.assertIn("isaac_steamsync_set_cancel(steam_sync_cancel_requested, NULL)",
                      self.source)
        self.assertIn("steam_sync_run_options(push, internal_game, saves, 0,",
                      self.source)
        self.assertIn("CLOUD_POLICY_ASK, &res)", self.source)
        self.assertIn("steam_cloud_notify_java(prompt_id, local_m, remote_m)", self.source)
        self.assertIn("cloud_prompt_wait(&g_steam_cloud", self.source)
        self.assertIn("CLOUD_PROMPT_TIMEOUT_MS", self.source)
        self.assertIn("cloud_prompt_abort(&g_steam_cloud, prompt_id)", self.source)

    def test_pull_push_not_on_ui_thread_and_run_gate(self) -> None:
        self.assertIn("cloud_request_manual(&g_steam_cloud, env_disabled, in_run, token_state)",
                      self.source)
        self.assertIn("pthread_create(&worker, NULL, steam_cloud_worker, job)", self.source)
        self.assertIn("cloud_backup_saves(job->internal_game, job->saves", self.source)
        self.assertIn("android_in_run_now", self.source)
        self.assertIn("if (in_run) return -CLOUD_ERR_IN_RUN", self.source)
        self.assertNotIn("static int g_in_run", self.source)
        self.assertIn("if (len < CLOUD_STATUS_LEN)", self.source)
        self.assertIn("-CLOUD_ERR_BAD_ARG", self.source)

    def test_internal_token_path_no_env_regression(self) -> None:
        self.assertIn('getenv("ISAAC_STEAM_SYNC")', self.source)
        self.assertIn('off && !strcmp(off, "0")', self.source)
        self.assertIn('"%s/steam-token.txt"', self.source)
        self.assertIn("token_file_status(tokpath)", self.source)
        self.assertIn("cloud_token_state_for_dir", self.source)
        self.assertIn("static int steam_sync_run(int push, const char *internal_game",
                      self.source)
        self.assertNotIn("/data/local/tmp", self.source)
        self.assertNotIn("/home/", self.source)

    def test_logging_has_no_secrets_or_raw_errors(self) -> None:
        sync_opts_start = self.source.index("static int steam_sync_run_options")
        sync_opts_end = self.source.index("static int steam_sync_run(", sync_opts_start)
        sync_opts = self.source[sync_opts_start:sync_opts_end]
        self.assertNotIn("err[0] ? err", sync_opts)
        self.assertIn('%s: token unreadable (sync skipped)\\n', sync_opts)
        self.assertNotIn("account %llu", self.source)
        self.assertNotIn("steamid=%", self.source)
        for line in self.source.splitlines():
            if "[steam-cloud]" in line:
                low = line.lower()
                for banned in ("steamid", "account", "token", "desc", "%s"):
                    self.assertNotIn(banned, low, f"unsafe cloud log line: {line}")
        for fn in ("steam_cloud_log_last_result",):
            self.assertIn(fn, self.source)
        log_start = self.source.index("static void steam_cloud_log_last_result")
        log_end = self.source.index("typedef struct", log_start)
        log_fn = self.source[log_start:log_end]
        self.assertNotIn("%s", log_fn)
        for banned in ("token", "steamid", "account", "desc", "path"):
            self.assertNotIn(banned, log_fn.lower())

    def test_no_unverified_reference_offsets_in_cloud_code(self) -> None:
        self.assertNotIn("1.9.7.17", self.cloud_block)
        self.assertNotIn("0x00c9", self.cloud_block)
        self.assertNotIn("ANDROID_", self.cloud_block)
        self.assertNotIn("recomp_mem_base", self.cloud_block)
        self.assertNotIn("getenv", self.cloud_block)
        self.assertNotIn("steamid", self.cloud_block.lower())
        self.assertNotIn("token=", self.cloud_block.lower())

    def test_persistence_schema_whitelist_and_modes_in_source(self) -> None:
        self.assertIn('"steam-cloud-settings.txt"', self.cloud_block)
        self.assertIn('"steam-cloud-backup"', self.cloud_block)
        for key in ("schema", "sync_enabled", "conflict_policy",
                    "last_result_status", "last_result_error",
                    "last_result_epoch", "last_success_epoch",
                    "last_pulled", "last_pushed", "last_conflicts",
                    "last_backups"):
            self.assertIn(f'"{key}"', self.cloud_block)
        self.assertIn("O_NOFOLLOW", self.cloud_block)
        self.assertIn("fsync", self.cloud_block)
        self.assertIn("rename(tmp, path)", self.cloud_block)
        self.assertIn("0600", self.cloud_block)
        self.assertIn("0700", self.cloud_block)

    def test_jni_entry_signatures_and_fail_closed_status_write(self) -> None:
        expected = {
            "steamCloudStatus": r"JNIEnv \*env,\s*jclass cls,\s*jintArray out",
            "steamCloudSetEnabled": r"JNIEnv \*env,\s*jclass cls,\s*jboolean enabled",
            "steamCloudSetPolicy": r"JNIEnv \*env,\s*jclass cls,\s*jint policy",
            "steamCloudPullNow": r"JNIEnv \*env,\s*jclass cls",
            "steamCloudPushNow": r"JNIEnv \*env,\s*jclass cls",
            "steamCloudResolveConflict": r"JNIEnv \*env,\s*jclass cls,\s*jint promptId,\s*jint choice",
        }
        for name, params in expected.items():
            pattern = (
                r"Java_org_tboi_recomp_NativeBridge_"
                + name
                + r"\s*\(\s*"
                + params
                + r"\s*\)"
            )
            self.assertRegex(self.source, pattern, f"signature mismatch for {name}")
        self.assertIn("if (out == NULL) return (jint)(-CLOUD_ERR_BAD_ARG);", self.source)
        self.assertIn("jsize len = (*env)->GetArrayLength(env, out);", self.source)
        self.assertIn("memset(zeros, 0, sizeof zeros);", self.source)
        self.assertIn("SetIntArrayRegion(env, out, 0, len, zeros)", self.source)
        self.assertIn("SetIntArrayRegion(env, out, 0, CLOUD_STATUS_LEN, jbuf)", self.source)

    def test_ask_return_maps_to_upstream_use_cloud_boolean(self) -> None:
        # Pinned upstream contract: the ask hook return is a boolean
        # `use_cloud` (native_steamsync.h:70-73, native_steamsync.c:472),
        # while the Java-facing choice codes are 0=cancel, 1=keep_local,
        # 2=keep_remote. Passing choice 1 (keep_local) straight through makes
        # upstream download the cloud copy over the phone save.
        upstream = UPSTREAM_SYNC_C.read_text(encoding="utf-8")
        self.assertIn(
            "use_cloud = g_ask(g_ask_user, SLOTS[slot].local, local_when, cloud_when) != 0;",
            upstream,
        )
        start = self.source.index("static int steam_sync_ask(")
        end = self.source.index("\n}\n", start)
        body = self.source[start:end]
        self.assertNotIn(
            "return choice;",
            body,
            "steam_sync_ask returns the Java choice code directly; upstream "
            "treats any non-zero as use_cloud, so keep_local (1) overwrites "
            "the local save with the cloud copy",
        )
        self.assertNotIn(
            "return cloud_explicit_policy_choice(&g_steam_cloud, ctx->policy);",
            body,
            "policy choice codes must be translated to upstream use_cloud",
        )
        self.assertIn("int ret = cloud_ask_return_for_choice(choice);", body)
        self.assertIn("return CLOUD_ASK_RET_DEFER;", body)
        self.assertIn("cloud_auto_conflict_return()", body)
        self.assertIn("cloud_ask_return_for_choice", self.cloud_block)
        self.assertIn("cloud_auto_conflict_return", self.cloud_block)

    def test_patch_0003_defers_without_mutation_and_applies_to_upstream(self) -> None:
        patch = PATCH3_PATH.read_text(encoding="utf-8")
        self.assertIn(
            "sources/isaac-switch-native/host/native/native_steamsync.c", patch
        )
        self.assertIn("ISAAC_STEAMSYNC_DEFERRED (-3)", patch)
        self.assertIn("isaac_steamsync_set_cancel", patch)
        self.assertIn("if (ask_ret == 2)", patch)
        self.assertIn("ISAAC_SYNC_SLOT_DEFERRED", patch)
        self.assertIn("if (deferred)", patch)
        self.assertIn("return ISAAC_STEAMSYNC_DEFERRED;", patch)
        # Deferral returns before state_write/marker_write, so no state/marker
        # mutation (and no pending=1) happens for deferred pull slots.
        defer_at = patch.index("    if (deferred) {")
        state_at = patch.index("     state_write(cfg);", defer_at)
        marker_at = patch.index("     marker_write(cfg, now);", state_at)
        self.assertLess(defer_at, state_at)
        self.assertLess(state_at, marker_at)
        self.assertNotIn("deferred", patch[state_at:state_at + 40])
        # Every hunk applies cleanly to the pinned upstream tree (checked on a
        # temp copy so the gitignored upstream clone is never modified).
        git = shutil.which("git")
        if git is None:
            self.skipTest("git not available")
        with tempfile.TemporaryDirectory() as tmp:
            temp_root = Path(tmp) / "upstream"
            temp_root.mkdir()
            for rel in (
                "sources/isaac-switch-native/host/native/native_steamsync.h",
                "sources/isaac-switch-native/host/native/native_steamsync.c",
            ):
                src = UPSTREAM_ROOT / rel
                dst = temp_root / rel
                dst.parent.mkdir(parents=True, exist_ok=True)
                shutil.copyfile(src, dst)
            check = subprocess.run(
                [git, "apply", "--check", str(PATCH3_PATH)],
                cwd=str(temp_root),
                stdout=subprocess.PIPE,
                stderr=subprocess.PIPE,
                text=True,
                encoding="utf-8",
                errors="replace",
                check=False,
            )
            self.assertEqual(
                check.returncode,
                0,
                "patch 0003 must apply cleanly to pinned upstream:\n"
                + check.stdout + check.stderr,
            )

    def test_run_recheck_shutdown_join_and_worker_lifecycle(self) -> None:
        self.assertIn("if (ctx->manual && android_in_run_now()) {", self.source)
        self.assertIn("if (android_in_run_now()) {", self.source)
        self.assertIn("int in_run = android_in_run_now();", self.source)
        self.assertIn("cloud_cancel_for_run(&g_steam_cloud)", self.source)
        self.assertIn("cloud_prompt_abort(&g_steam_cloud, prompt_id)", self.source)
        self.assertIn("pthread_mutex_lock(&g_cloud_worker_lock)", self.source)
        self.assertIn("if (have) pthread_join(thread, NULL);", self.source)
        self.assertNotIn("pthread_detach(worker)", self.source)
        self.assertIn("g_steam_cloud.cancel_pending = 1;", self.source)
        self.assertIn("cloud_cancel_prompt_choice(&g_steam_cloud);", self.source)
        # Before applying a resolved conflict choice, re-check in-run.
        resolve_start = self.source.index(
            "Java_org_tboi_recomp_NativeBridge_steamCloudResolveConflict"
        )
        resolve_end = self.source.index("\n}\n", resolve_start)
        resolve_body = self.source[resolve_start:resolve_end]
        self.assertIn("android_in_run_now()", resolve_body)
        self.assertIn("-CLOUD_ERR_IN_RUN", resolve_body)

    def test_runbook_and_docs_record_patch_order_and_backup_coverage(self) -> None:
        readme = README_PATH.read_text(encoding="utf-8")
        p1 = readme.index("0001-native-steamcm-android-tls.patch")
        p2 = readme.index("0002-steam-achievements-android.patch", p1)
        p3 = readme.index("0003-steamsync-conflict-defer.patch", p2)
        self.assertLess(p1, p2)
        self.assertLess(p2, p3)
        self.assertIn(
            "git -C src/erofey88 apply ../../patches/0003-steamsync-conflict-defer.patch",
            readme,
        )
        self.assertIn(
            "git -C src/erofey88 apply --check ../../patches/0003-steamsync-conflict-defer.patch",
            readme,
        )
        docs = CLOUD_DOC_PATH.read_text(encoding="utf-8")
        self.assertIn("patches/0003-steamsync-conflict-defer.patch", docs)
        self.assertIn("gamestate1-3.dat", docs)
        self.assertIn("keep_remote -> 1", docs)


if __name__ == "__main__":
    unittest.main(verbosity=2)
