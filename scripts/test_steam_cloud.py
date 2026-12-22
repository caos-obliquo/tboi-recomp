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
import time
import unittest
from pathlib import Path

SCRIPT_DIR = Path(__file__).resolve().parent
SCRIPT_PATH = SCRIPT_DIR / "push-steam-token.sh"
REPO_ROOT = SCRIPT_DIR.parent
JNI_C_PATH = REPO_ROOT / "android" / "android_jni.c"
UPSTREAM_ROOT = REPO_ROOT / "src" / "erofey88"
UPSTREAM_SYNC_C_REL = (
    "sources/isaac-switch-native/host/native/native_steamsync.c"
)
UPSTREAM_SYNC_H_REL = (
    "sources/isaac-switch-native/host/native/native_steamsync.h"
)
PATCH3_PATH = REPO_ROOT / "patches" / "0003-steamsync-conflict-defer.patch"
README_PATH = REPO_ROOT / "README.md"
CLOUD_DOC_PATH = REPO_ROOT / "docs" / "steam-cloud-menu.md"
PARITY_DOC_PATH = REPO_ROOT / "docs" / "reference-parity.md"
ANDROID_DIR = REPO_ROOT / "android"
STEAM_JNI_C_PATH = ANDROID_DIR / "android_steam_jni.c"
NATIVE_BRIDGE_JAVA_PATH = (
    ANDROID_DIR / "java" / "org" / "tboi" / "recomp" / "NativeBridge.java"
)
STEAM_TLS_JAVA_PATH = (
    ANDROID_DIR / "java" / "org" / "tboi" / "recomp" / "SteamTls.java"
)
ISAAC_ACTIVITY_JAVA_PATH = (
    ANDROID_DIR / "java" / "org" / "tboi" / "recomp" / "IsaacActivity.java"
)
BRIDGE_BLOCK_BEGIN = "/* STEAM_CLOUD_BRIDGE_HOST_BEGIN"
BRIDGE_BLOCK_END = "/* STEAM_CLOUD_BRIDGE_HOST_END */"


def _upstream_head_bytes(rel: str) -> bytes | None:
    """Return a tracked upstream file's pristine git-HEAD bytes if present.

    The gitignored clone under src/erofey88 may already have patches 0001-0003
    applied; reading HEAD keeps the upstream contract checks independent of the
    working tree. Falls back to the on-disk file, or None when the upstream
    tree is absent (for example in CI).
    """
    git = shutil.which("git")
    if git is not None:
        result = subprocess.run(
            [git, "-C", str(UPSTREAM_ROOT), "show", f"HEAD:{rel}"],
            stdout=subprocess.PIPE,
            stderr=subprocess.PIPE,
            check=False,
        )
        if result.returncode == 0:
            return result.stdout
    path = UPSTREAM_ROOT / rel
    if path.is_file():
        return path.read_bytes()
    return None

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
#include <dirent.h>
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
        if (argc < 4) return 2;
        steam_cloud_state s;
        cloud_state_init(&s, argv[2], argv[3]);
        for (int p = -1; p <= 3; p += 1)
            printf("norm %d=%d\n", p, cloud_normalize_policy(p));
        printf("norm 99=%d\n", cloud_normalize_policy(99));
        s.last_success_epoch = 0;
        for (int p = 0; p <= 2; ++p)
            printf("choice0 %d=%d\n", p, cloud_explicit_policy_choice(&s, p));
        s.last_success_epoch = 123;
        for (int p = 0; p <= 2; ++p)
            printf("missing %d=%d\n", p, cloud_explicit_policy_choice(&s, p));
        char sp[4096];
        if (snprintf(sp, sizeof sp, "%s/steam-sync-state.txt", argv[3]) >=
            (int)sizeof sp) return 3;
        FILE *bf = fopen(sp, "wb");
        if (!bf) return 3;
        fputs("schema=1\nslot=1 sha=deadbeef\n", bf);
        fclose(bf);
        printf("present=%d\n", cloud_sync_state_present(&s));
        for (int p = 0; p <= 2; ++p)
            printf("choice1 %d=%d\n", p, cloud_explicit_policy_choice(&s, p));
        bf = fopen(sp, "wb");
        if (!bf) return 3;
        fclose(bf);
        printf("empty_state=%d\n", cloud_sync_state_present(&s));
        for (int p = 0; p <= 2; ++p)
            printf("choice_empty %d=%d\n", p, cloud_explicit_policy_choice(&s, p));
        (void)remove(sp);
        for (int m = 0; m <= 1; ++m)
            for (int p = 0; p <= 2; ++p)
                printf("askmode %d %d=%d\n", m, p, cloud_ask_mode(m, p));
        return 0;
    }
    if (!strcmp(cmd, "state_present")) {
        if (argc < 4) return 2;
        steam_cloud_state s;
        cloud_state_init(&s, argv[2], argv[3]);
        printf("%d\n", cloud_sync_state_present(&s));
        return 0;
    }
    if (!strcmp(cmd, "should_cancel")) {
        if (argc < 7) return 2;
        steam_cloud_state s;
        cloud_state_init(&s, argv[2], "");
        s.operation_active = atoi(argv[4]);
        s.cancel_on_run = atoi(argv[6]);
        if (atoi(argv[5]) != 0)
            (void)cloud_prompt_begin(&s, 1700000000, 1700000100);
        printf("%d\n", cloud_should_cancel_for_run(&s, atoi(argv[3])));
        return 0;
    }
    if (!strcmp(cmd, "resolve_in_run")) {
        if (argc < 4) return 2;
        steam_cloud_state s;
        cloud_state_init(&s, argv[2], "");
        int id = cloud_prompt_begin(&s, 1700000000, 1700000100);
        int pid = atoi(argv[3]);
        int rc;
        if (pid <= 0) rc = -CLOUD_ERR_BAD_ARG;
        else if (!cloud_prompt_is_current(&s, pid)) rc = -CLOUD_ERR_STALE_PROMPT;
        else {
            (void)cloud_cancel_for_run(&s);
            rc = -CLOUD_ERR_IN_RUN;
        }
        printf("id=%d rc=%d pending=%d cancel_pending=%d resolved=%d\n",
               id, rc, s.pending_prompt_id, s.cancel_pending,
               s.prompt_resolved);
        return 0;
    }
    if (!strcmp(cmd, "pushrun")) {
        if (argc < 7) return 2;
        steam_cloud_state s;
        cloud_state_init(&s, argv[2], "");
        int64_t now = (int64_t)strtoll(argv[3], NULL, 10);
        int rc = atoi(argv[4]);
        int is_push = atoi(argv[5]);
        int d = 0, u = 0, f = 0;
        for (int i = 6; i < argc; ++i)
            cloud_count_slot_status(is_push, atoi(argv[i]), &d, &u, &f);
        cloud_attempt_result r;
        memset(&r, 0, sizeof r);
        r.transport_error = CLOUD_CAT_NONE;
        cloud_apply_slot_counts(&r, rc, d, u, f);
        int frc = cloud_finish_attempt(&s, now, &r);
        printf("frc=%d\n", frc);
        print_state_pref("state ", &s);
        return 0;
    }
    if (!strcmp(cmd, "desc")) {
        for (int i = 2; i < argc; ++i)
            printf("desc %d=%lld\n", i - 2,
                   (long long)cloud_parse_desc_mtime(argv[i]));
        return 0;
    }
    if (!strcmp(cmd, "askmap")) {
        for (int p = -1; p <= 4; ++p)
            printf("choice %d=%d\n", p, cloud_ask_return_for_choice(p));
        printf("auto=%d\n", cloud_auto_conflict_return());
        return 0;
    }
    if (!strcmp(cmd, "autoblock")) {
        if (argc < 5) return 2;
        steam_cloud_state s;
        cloud_state_init(&s, argv[2], "");
        s.last_result_status = atoi(argv[3]);
        printf("%d\n", cloud_auto_sync_blocked(&s, atoi(argv[4])));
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
    if (!strcmp(cmd, "verify")) {
        if (argc < 4) return 2;
        printf("%d\n", cloud_verify_copy(argv[2], argv[3]));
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
        app, saves = self.make_dirs()
        result = self.harness.run("policy", app, saves)
        out = result.stdout
        self.assertIn("norm -1=0", out)
        self.assertIn("norm 0=0", out)
        self.assertIn("norm 1=1", out)
        self.assertIn("norm 2=2", out)
        self.assertIn("norm 3=0", out)
        self.assertIn("norm 99=0", out)
        # Missing sync cache is always defer (2), never an overwrite, even
        # when the settings file still remembers an old success epoch.
        self.assertIn("choice0 0=2", out)
        self.assertIn("choice0 1=2", out)
        self.assertIn("choice0 2=2", out)
        self.assertIn("missing 0=2", out)
        self.assertIn("missing 1=2", out)
        self.assertIn("missing 2=2", out)
        self.assertIn("present=1", out)
        # Patched upstream ask contract (patch 0003): 0 = keep the phone copy,
        # 1 = use the cloud copy, 2 = defer with no mutation. keep_local must
        # therefore be 0 and keep_remote 1.
        self.assertIn("choice1 1=0", out)
        self.assertIn("choice1 2=1", out)
        # Empty sync-state baseline is unusable and must defer.
        self.assertIn("empty_state=0", out)
        self.assertIn("choice_empty 0=2", out)
        self.assertIn("choice_empty 1=2", out)
        self.assertIn("choice_empty 2=2", out)
        self.assertIn("askmode 0 0=0", out)
        self.assertIn("askmode 0 1=0", out)
        self.assertIn("askmode 0 2=0", out)
        self.assertIn("askmode 1 0=2", out)
        self.assertIn("askmode 1 1=1", out)
        self.assertIn("askmode 1 2=1", out)

    def test_missing_or_unreadable_sync_state_defers_explicit_policy(self) -> None:
        app, saves = self.make_dirs()
        state = saves / "steam-sync-state.txt"
        self.assertEqual(
            self.harness.run("state_present", app, saves).stdout.strip(), "0"
        )
        state.write_text("schema=1\nslot=1 sha=deadbeef\n", encoding="utf-8")
        self.assertEqual(
            self.harness.run("state_present", app, saves).stdout.strip(), "1"
        )
        # Empty file is treated as a missing/corrupt baseline.
        state.write_text("", encoding="utf-8")
        self.assertEqual(
            self.harness.run("state_present", app, saves).stdout.strip(), "0"
        )
        # Non-regular state (directory) is rejected.
        state.unlink()
        state.mkdir()
        self.assertEqual(
            self.harness.run("state_present", app, saves).stdout.strip(), "0"
        )
        state.rmdir()
        # A symlinked state file is rejected (O_NOFOLLOW) even if target exists.
        target = app / "elsewhere-state.txt"
        target.write_text("schema=1\nslot=1 sha=deadbeef\n", encoding="utf-8")
        state.symlink_to(target)
        self.assertEqual(
            self.harness.run("state_present", app, saves).stdout.strip(), "0"
        )

    def test_run_cancel_gating_and_prompt_id_validation(self) -> None:
        app, _ = self.make_dirs()
        # app, in_run, active, pending, cancel_on_run
        cases = (
            ("out of run", (str(app), 0, 1, 0, 1), "0"),
            ("auto active is not cancelled", (str(app), 1, 1, 0, 0), "0"),
            ("manual active is cancelled", (str(app), 1, 1, 0, 1), "1"),
            ("pending prompt is cancelled", (str(app), 1, 0, 1, 0), "1"),
            ("idle manual is not cancelled", (str(app), 1, 0, 0, 1), "0"),
        )
        for label, args, expected in cases:
            with self.subTest(case=label):
                self.assertEqual(
                    self.harness.run("should_cancel", *args).stdout.strip(),
                    expected,
                    label,
                )
        # In-run resolve validates the prompt id before setting cancel flags.
        stale = self.harness.run("resolve_in_run", app, 99).stdout.strip()
        self.assertEqual(
            stale, "id=1 rc=-9 pending=1 cancel_pending=0 resolved=0"
        )
        bad = self.harness.run("resolve_in_run", app, 0).stdout.strip()
        self.assertEqual(
            bad, "id=1 rc=-8 pending=1 cancel_pending=0 resolved=0"
        )
        valid = self.harness.run("resolve_in_run", app, 1).stdout.strip()
        self.assertEqual(
            valid, "id=1 rc=-2 pending=1 cancel_pending=1 resolved=1"
        )

    def test_ask_choice_maps_to_upstream_boolean_and_defer(self) -> None:
        app, _ = self.make_dirs()
        out = self.harness.run("askmap", app).stdout
        # Java choices: 0=cancel, 1=keep_local, 2=keep_remote.
        # Patched upstream ask return: 0=keep_local, 1=use_cloud, 2=defer.
        self.assertIn("choice 0=2", out)
        self.assertIn("choice 1=0", out)
        self.assertIn("choice 2=1", out)
        self.assertIn("choice 3=2", out)
        # Out-of-range/unresolved choices always defer, never use the cloud copy.
        self.assertIn("choice -1=2", out)
        self.assertIn("choice 4=2", out)
        # Automatic startup/quit path always defers on conflict.
        self.assertIn("auto=2", out)

    def test_ask_conflict_never_overwrites_without_keep_remote_choice(self) -> None:
        app, _ = self.make_dirs()
        out = self.harness.run("askmap", app).stdout
        # Every unresolved/cancelled/unknown ask path maps to defer (2); only an
        # explicit keep_remote choice (2) maps to use_cloud (1).
        for choice in (-1, 0, 3, 4):
            self.assertIn(f"choice {choice}=2", out)
        self.assertIn("choice 2=1", out)
        self.assertIn("auto=2", out)
        prompt = self.harness.run("prompt", app).stdout
        # Timeout and unavailable/aborted prompts resolve to cancel (0), which
        # maps to defer rather than overwriting the local save.
        self.assertIn("wait2=0", prompt, "prompt timeout must resolve to cancel")
        self.assertIn("wait4=0", prompt, "unavailable prompt must cancel")
        self.assertIn("resolve3=0", prompt)
        self.assertIn("wait3=0", prompt, "explicit cancel must resolve to cancel")

    def test_auto_push_blocked_only_on_unresolved_conflict(self) -> None:
        app, _ = self.make_dirs()
        # statuses: 0 never, 1 synced, 2 partial, 3 conflict, 4 deferred,
        # 5 disabled, 6 failed.
        for status in (0, 1, 2, 4, 5, 6):
            for push in (0, 1):
                expected = "0"
                out = self.harness.run("autoblock", app, status, push).stdout.strip()
                self.assertEqual(out, expected, f"status={status} push={push}")
        for push, expected in ((0, "0"), (1, "1")):
            out = self.harness.run("autoblock", app, 3, push).stdout.strip()
            self.assertEqual(out, expected, f"conflict push={push}")
        # Uninitialized state never blocks and never reports conflict.
        self.assertEqual(
            self.harness.run("autoblock", "", 3, 1).stdout.strip(), "0"
        )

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

    def test_push_partial_and_last_pushed_via_slot_callback_stream(self) -> None:
        # Status codes mirror native_steamsync.h: 2=downloaded, 3=pending
        # upload/uploaded, 5=failed. Patch 0003 emits 3 on each successful
        # upload and 5 on each failed upload from the engine's push loop.
        app, _ = self.make_dirs()
        self.assertIn(
            "frc=0", self.harness.run("finish", app, "success", 1500000000).stdout
        )
        mixed = self.harness.run("pushrun", app, 1900000000, -1, 1, 3, 3, 5)
        self.assertIn("frc=0", mixed.stdout)
        mixed_state = self.harness.state_fields("load", app)
        self.assertEqual(mixed_state["ls"], 2, "mixed push must be partial")
        self.assertEqual(mixed_state["le"], 9, "partial_failure category")
        self.assertEqual(mixed_state["pushed"], 2)
        self.assertEqual(mixed_state["sepoch"], 1500000000)
        self.assertEqual(mixed_state["lepoch"], 1900000000)
        # Full push: every slot uploaded -> synced with exact uploaded count.
        app2, _ = self.make_dirs()
        full = self.harness.run("pushrun", app2, 1900000000, 0, 1, 3, 3)
        self.assertIn("frc=0", full.stdout)
        full_state = self.harness.state_fields("load", app2)
        self.assertEqual(full_state["ls"], 1)
        self.assertEqual(full_state["le"], 0)
        self.assertEqual(full_state["pushed"], 2)
        self.assertEqual(full_state["sepoch"], 1900000000)
        # Failed push with no uploaded slots remains failed/offline.
        app3, _ = self.make_dirs()
        failed = self.harness.run("pushrun", app3, 1900000000, -1, 1, 5)
        self.assertIn("frc=0", failed.stdout)
        failed_state = self.harness.state_fields("load", app3)
        self.assertEqual(failed_state["ls"], 6)
        self.assertEqual(failed_state["le"], 1)
        self.assertEqual(failed_state["pushed"], 0)
        # A pull's pending upload status (is_push=0) never counts as pushed.
        app4, _ = self.make_dirs()
        pull = self.harness.run("pushrun", app4, 1900000000, 0, 0, 3, 2)
        self.assertIn("frc=0", pull.stdout)
        pull_state = self.harness.state_fields("load", app4)
        self.assertEqual(pull_state["ls"], 1)
        self.assertEqual(pull_state["pulled"], 1)
        self.assertEqual(pull_state["pushed"], 0)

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

    def test_backup_verifies_copies_and_prunes_to_newest_five(self) -> None:
        app, saves = self.make_dirs()
        (saves / "persistentgamedata1.dat").write_bytes(b"save-one")
        # Copy verification helper: exact match passes; mismatch or symlink fails.
        src = self._temp_pair_source(app)
        same = app / "same.bin"
        same.write_bytes(b"save-one")
        diff = app / "diff.bin"
        diff.write_bytes(b"save-ONE")
        link = app / "link.bin"
        link.symlink_to(src)
        self.assertEqual(self.harness.run("verify", src, same).stdout.strip(), "0")
        self.assertEqual(self.harness.run("verify", src, diff).stdout.strip(), "-1")
        self.assertEqual(self.harness.run("verify", src, link).stdout.strip(), "-1")
        self.assertEqual(
            self.harness.run("verify", src, app / "missing.bin").stdout.strip(), "-1"
        )
        # A non-backup stray directory is never touched by retention.
        base = app / "steam-cloud-backup"
        base.mkdir(mode=0o700)
        stray = base / "keep-me"
        stray.mkdir()
        (stray / "note.txt").write_text("user file", encoding="utf-8")
        stamps = [1700000000 + i for i in range(8)]
        expected_names = []
        for stamp in stamps:
            result = self.harness.run("backup", app, saves, "pull", stamp)
            self.assertEqual(result.stdout.strip(), "count=1")
            ts = time.strftime("%Y%m%dT%H%M%SZ", time.gmtime(stamp))
            expected_names.append(ts)
        dirs = sorted(p.name for p in base.iterdir() if p.is_dir())
        self.assertEqual(
            dirs,
            sorted(expected_names[-5:] + ["keep-me"]),
            "retention must keep the newest five backups and leave stray dirs",
        )
        for name in expected_names[-5:]:
            d = base / name
            self.assertEqual(d.stat().st_mode & 0o777, 0o700)
            self.assertEqual(
                (d / "persistentgamedata1.dat").read_bytes(), b"save-one"
            )
            manifest = (d / "manifest.txt").read_text(encoding="utf-8")
            self.assertIn("side=local", manifest)
        self.assertTrue((stray / "note.txt").is_file())

    def test_prune_never_removes_ineligible_timestamp_named_entries(self) -> None:
        app, saves = self.make_dirs()
        (saves / "persistentgamedata1.dat").write_bytes(b"save-one")
        base = app / "steam-cloud-backup"
        base.mkdir(mode=0o700)
        # A symlink with a valid, older timestamp name must never be pruned.
        elsewhere = app.parent / "symlink-target"
        elsewhere.mkdir(mode=0o700)
        (elsewhere / "keep.txt").write_text("user file", encoding="utf-8")
        link_name = time.strftime("%Y%m%dT%H%M%SZ", time.gmtime(1577836800))
        (base / link_name).symlink_to(elsewhere)
        # A timestamp-named directory without a valid manifest is not owned.
        no_manifest_name = time.strftime(
            "%Y%m%dT%H%M%SZ", time.gmtime(1577836801)
        )
        no_manifest = base / no_manifest_name
        no_manifest.mkdir(mode=0o700)
        (no_manifest / "persistentgamedata1.dat").write_bytes(b"stray")
        # Six eligible backups so retention actually tries to prune.
        expected_names = []
        for stamp in (1700000000 + i for i in range(6)):
            result = self.harness.run("backup", app, saves, "pull", stamp)
            self.assertEqual(result.stdout.strip(), "count=1")
            ts = time.strftime("%Y%m%dT%H%M%SZ", time.gmtime(stamp))
            expected_names.append(ts)
        self.assertTrue((base / link_name).is_symlink())
        self.assertEqual(
            (base / link_name / "keep.txt").read_text(encoding="utf-8"),
            "user file",
        )
        self.assertTrue(no_manifest.is_dir())
        self.assertEqual(
            (no_manifest / "persistentgamedata1.dat").read_bytes(), b"stray"
        )
        dirs = sorted(
            p.name for p in base.iterdir()
            if p.is_dir() and not p.is_symlink()
        )
        self.assertEqual(
            dirs,
            sorted(expected_names[-5:] + [no_manifest_name]),
            "retention must prune only owned manifest backups",
        )

    def _temp_pair_source(self, app: Path) -> Path:
        src = app.parent / "verify-src.bin"
        src.write_bytes(b"save-one")
        return src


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
        # Pinned upstream contract: the ask hook return is a boolean
        # `use_cloud` (native_steamsync.h:70-73, native_steamsync.c:472),
        # while the Java-facing choice codes are 0=cancel, 1=keep_local,
        # 2=keep_remote. Passing choice 1 (keep_local) straight through makes
        # upstream download the cloud copy over the phone save.
        upstream_bytes = _upstream_head_bytes(UPSTREAM_SYNC_C_REL)
        if upstream_bytes is None:
            self.skipTest("pinned upstream tree not present")
        upstream = upstream_bytes.decode("utf-8")
        self.assertIn(
            "use_cloud = g_ask(g_ask_user, SLOTS[slot].local, local_when, cloud_when) != 0;",
            upstream,
        )

    def assert_patch_hunks_consistent(self, patch: str) -> None:
        lines = patch.splitlines()
        prev_old_end = None
        prev_new_end = None
        i = 0
        while i < len(lines):
            line = lines[i]
            if line.startswith("diff --git "):
                prev_old_end = None
                prev_new_end = None
                i += 1
                continue
            match = re.match(
                r"^@@ -(\d+)(?:,(\d+))? \+(\d+)(?:,(\d+))? @@", line
            )
            if not match:
                i += 1
                continue
            old_start = int(match.group(1))
            old_count_hdr = int(match.group(2) or "1")
            new_start = int(match.group(3))
            new_count_hdr = int(match.group(4) or "1")
            if prev_old_end is not None and prev_new_end is not None:
                self.assertEqual(
                    new_start,
                    prev_new_end + (old_start - prev_old_end),
                    f"inconsistent new-file offset in hunk header: {line}",
                )
            j = i + 1
            old_seen = new_seen = 0
            while j < len(lines):
                body_line = lines[j]
                if body_line.startswith(("@@", "diff --git")):
                    break
                if body_line.startswith("+"):
                    new_seen += 1
                elif body_line.startswith("-"):
                    old_seen += 1
                elif body_line.startswith(" "):
                    old_seen += 1
                    new_seen += 1
                else:
                    break
                j += 1
            self.assertEqual(old_seen, old_count_hdr,
                             f"old line count mismatch: {line}")
            self.assertEqual(new_seen, new_count_hdr,
                             f"new line count mismatch: {line}")
            if j > i + 1:
                self.assertTrue(
                    lines[j - 1].startswith(" "),
                    f"hunk must end with a trailing context line: {line}",
                )
            prev_old_end = old_start + old_count_hdr
            prev_new_end = new_start + new_count_hdr
            i = j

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
        # Deferral returns before state_write/marker_write, so no state entry
        # (pending=1) is recorded; any existing pull marker is removed.
        defer_at = patch.index("    if (deferred) {")
        state_at = patch.index("     state_write(cfg);", defer_at)
        marker_at = patch.index("     marker_write(cfg, now);", state_at)
        self.assertLess(defer_at, state_at)
        self.assertLess(state_at, marker_at)
        self.assertNotIn("deferred", patch[state_at:state_at + 40])
        self.assert_patch_hunks_consistent(patch)
        # Every hunk applies cleanly to the pinned upstream tree (checked on a
        # temp copy of the pristine git-HEAD files so neither the gitignored
        # upstream clone nor its patched working tree is touched).
        git = shutil.which("git")
        if git is None:
            self.skipTest("git not available")
        contents: dict[str, bytes] = {}
        for rel in (UPSTREAM_SYNC_H_REL, UPSTREAM_SYNC_C_REL):
            data = _upstream_head_bytes(rel)
            if data is None:
                self.skipTest("pinned upstream tree not present")
            contents[rel] = data
        with tempfile.TemporaryDirectory() as tmp:
            temp_root = Path(tmp) / "upstream"
            temp_root.mkdir()
            for rel, data in contents.items():
                dst = temp_root / rel
                dst.parent.mkdir(parents=True, exist_ok=True)
                dst.write_bytes(data)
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

    def test_patch_0003_deferred_pull_invalidates_marker_and_push_emits_slots(self) -> None:
        patch = PATCH3_PATH.read_text(encoding="utf-8")
        self.assert_patch_hunks_consistent(patch)
        defer_at = patch.index("    if (deferred) {")
        defer_end = patch.index("    state_write(cfg);", defer_at)
        branch = patch[defer_at:defer_end]
        # A deferred/cancelled pull must remove any pre-existing pull marker so
        # a later clean-quit push refuses instead of uploading local over cloud.
        self.assertIn("char marker[512];", branch)
        self.assertIn("marker_path(cfg, marker, sizeof marker);", branch)
        self.assertIn("remove(marker);", branch)
        self.assertLess(branch.index("remove(marker);"),
                        branch.index("return ISAAC_STEAMSYNC_DEFERRED;"))
        self.assertNotIn("untouched: no state_write entry", patch)
        # Push emits per-slot statuses so mixed pushes report partial counts.
        push_upload = patch.index("int upload_rc = t->upload(")
        tail = patch[push_upload:]
        self.assertIn(
            "if (upload_rc == 0) slot_status(slot, ISAAC_SYNC_SLOT_UPLOAD);",
            tail,
        )
        self.assertIn("else slot_status(slot, ISAAC_SYNC_SLOT_FAILED);", tail)
        self.assertIn("if (upload_rc != 0) {", tail)

    def test_cancel_on_run_gating_and_prompt_validation_before_cancel(self) -> None:
        self.assertIn("static int cloud_should_cancel_for_run", self.cloud_block)
        self.assertIn("cloud_should_cancel_for_run(&g_steam_cloud, in_run)",
                      self.source)
        status_start = self.source.index(
            "Java_org_tboi_recomp_NativeBridge_steamCloudStatus"
        )
        status_end = self.source.index("\n}\n", status_start)
        status_body = self.source[status_start:status_end]
        self.assertIn("cloud_should_cancel_for_run(&g_steam_cloud, in_run)",
                      status_body)
        self.assertNotIn("if (in_run && (g_steam_cloud.operation_active",
                         status_body)
        resolve_start = self.source.index(
            "Java_org_tboi_recomp_NativeBridge_steamCloudResolveConflict"
        )
        resolve_end = self.source.index("\n}\n", resolve_start)
        resolve_body = self.source[resolve_start:resolve_end]
        id_check = resolve_body.index("cloud_prompt_is_current(&g_steam_cloud")
        cancel_at = resolve_body.index("cloud_cancel_for_run(&g_steam_cloud)")
        self.assertLess(id_check, cancel_at,
                        "prompt id must be validated before cancelling")
        self.assertIn("-CLOUD_ERR_STALE_PROMPT", resolve_body)
        helper_start = self.cloud_block.index("static int cloud_prompt_is_current")
        helper_end = self.cloud_block.index("\n}\n", helper_start)
        helper_body = self.cloud_block[helper_start:helper_end]
        self.assertIn("pending_prompt_id != prompt_id", helper_body)
        self.assertIn("prompt_resolved", helper_body)

    def test_explicit_policy_requires_real_sync_state_baseline(self) -> None:
        self.assertIn('"steam-sync-state.txt"', self.cloud_block)
        self.assertIn("static int cloud_sync_state_present", self.cloud_block)
        choice_start = self.cloud_block.index(
            "static int cloud_explicit_policy_choice"
        )
        choice_end = self.cloud_block.index("\n}\n", choice_start)
        choice_body = self.cloud_block[choice_start:choice_end]
        self.assertIn("cloud_sync_state_present(s)", choice_body)
        self.assertNotIn("last_success_epoch", choice_body)

    def test_worker_finish_marked_under_operation_active_transition(self) -> None:
        finish_start = self.source.index("static void steam_cloud_worker_finish")
        finish_end = self.source.index("\n}\n", finish_start)
        finish_body = self.source[finish_start:finish_end]
        finish_call = finish_body.index("cloud_finish_attempt(&g_steam_cloud")
        mark_call = finish_body.index("steam_cloud_worker_mark_finished();")
        unlock_call = finish_body.index(
            "pthread_mutex_unlock(&g_steam_cloud_lock);"
        )
        self.assertLess(finish_call, mark_call)
        self.assertLess(mark_call, unlock_call)
        mark_start = self.source.index(
            "static void steam_cloud_worker_mark_finished"
        )
        mark_end = self.source.index("\n}\n", mark_start)
        mark_body = self.source[mark_start:mark_end]
        self.assertIn("pthread_equal(g_cloud_worker_thread, self)", mark_body)
        self.assertIn("static int steam_cloud_take_finished_worker", self.source)
        req_start = self.source.index("static jint steam_cloud_request_manual")
        req_end = self.source.index("\n}\n", req_start)
        req_body = self.source[req_start:req_end]
        self.assertIn("steam_cloud_take_finished_worker(&old_thread)", req_body)
        self.assertIn("pthread_join(old_thread, NULL);", req_body)

    def test_auto_push_skips_unresolved_conflict(self) -> None:
        run_start = self.source.index("static int steam_sync_run(")
        run_end = self.source.index("typedef struct", run_start)
        run_body = self.source[run_start:run_end]
        self.assertIn("cloud_auto_sync_blocked(&g_steam_cloud, push)", run_body)
        self.assertIn("conflict_blocked", run_body)
        self.assertIn("unresolved conflict (auto sync deferred)", run_body)
        helper_start = self.cloud_block.index("static int cloud_auto_sync_blocked")
        helper_end = self.cloud_block.index("\n}\n", helper_start)
        helper_body = self.cloud_block[helper_start:helper_end]
        self.assertIn("last_result_status == CLOUD_STATUS_CONFLICT", helper_body)
        self.assertIn("!push", helper_body)

    def test_worker_backs_up_before_network_and_aborts_on_backup_failure(self) -> None:
        worker_start = self.source.index("static void *steam_cloud_worker")
        worker_end = self.source.index("\n}\n", worker_start)
        worker_body = self.source[worker_start:worker_end]
        backup_at = worker_body.index(
            "cloud_backup_saves(job->internal_game, job->saves"
        )
        sync_at = worker_body.index("steam_sync_run_options(job->push")
        self.assertLess(
            backup_at,
            sync_at,
            "the manual worker must write the local backup before network/save work",
        )
        failure_branch = worker_body.index("if (backups < 0)")
        self.assertLess(backup_at, failure_branch)
        after_fail = worker_body[failure_branch:sync_at]
        self.assertIn("res.skip_error = CLOUD_CAT_SAVE_INVALID;", after_fail)
        # Re-check in-run after the backup copies and before any network/save.
        recheck = worker_body[failure_branch:sync_at]
        self.assertIn("if (android_in_run_now()) {", recheck)
        self.assertIn("res.skip_error = CLOUD_CAT_IN_RUN;", recheck)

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

    def test_reference_parity_matrix_covers_both_references_and_offline_caveat(self) -> None:
        self.assertTrue(PARITY_DOC_PATH.is_file(), "missing docs/reference-parity.md")
        text = PARITY_DOC_PATH.read_text(encoding="utf-8")
        self.assertIn("jakobkhansen/SilksongAndroid", text)
        self.assertIn("OmegaUwUr/SilksongAndroid-Achievements", text)
        self.assertIn("reference-only, not re-verified offline", text)
        self.assertIn("JavaSteam", text)
        self.assertIn("javac", text)
        self.assertIn("follow-up", text)
        self.assertIn("android/android_jni.c", text)
        self.assertIn("android/android_achievements.c", text)
        self.assertNotIn("/home/", text, "personal absolute path in parity doc")


JNI_STUB_H = r"""
#ifndef STUB_JNI_H
#define STUB_JNI_H
#include <stddef.h>
#include <stdint.h>
#ifdef __cplusplus
extern "C" {
#endif
typedef int8_t jbyte;
typedef int32_t jint;
typedef int64_t jlong;
typedef uint8_t jboolean;
typedef int32_t jsize;
typedef void *jobject;
typedef jobject jclass;
typedef jobject jstring;
typedef jobject jbyteArray;
typedef jobject jintArray;
typedef void *jmethodID;
struct JNINativeInterface;
typedef struct JNINativeInterface JNINativeInterface;
typedef JNINativeInterface *JNIEnv;
struct JNIInvokeInterface;
typedef struct JNIInvokeInterface JNIInvokeInterface;
typedef JNIInvokeInterface *JavaVM;
#define JNI_VERSION_1_6 0x00010006
#define JNI_OK 0
#define JNI_ERR (-1)
#define JNI_EDETACHED (-2)
#define JNI_TRUE 1
#define JNI_FALSE 0
#ifndef JNIEXPORT
#define JNIEXPORT
#endif
#ifndef JNICALL
#define JNICALL
#endif
struct JNINativeInterface {
    jclass (*FindClass)(JNIEnv *env, const char *name);
    jint (*ThrowNew)(JNIEnv *env, jclass clazz, const char *msg);
    jboolean (*ExceptionCheck)(JNIEnv *env);
    void (*ExceptionClear)(JNIEnv *env);
    jclass (*NewGlobalRef)(JNIEnv *env, jobject obj);
    void (*DeleteLocalRef)(JNIEnv *env, jobject obj);
    jmethodID (*GetStaticMethodID)(JNIEnv *env, jclass clazz,
                                   const char *name, const char *sig);
    jstring (*NewStringUTF)(JNIEnv *env, const char *bytes);
    jint (*CallStaticIntMethod)(JNIEnv *env, jclass clazz, jmethodID methodID, ...);
    void (*CallStaticVoidMethod)(JNIEnv *env, jclass clazz, jmethodID methodID, ...);
    jobject (*CallStaticObjectMethod)(JNIEnv *env, jclass clazz,
                                      jmethodID methodID, ...);
    jbyteArray (*NewByteArray)(JNIEnv *env, jsize length);
    void (*SetByteArrayRegion)(JNIEnv *env, jbyteArray array, jsize start,
                               jsize len, const jbyte *buf);
    void (*GetByteArrayRegion)(JNIEnv *env, jbyteArray array, jsize start,
                               jsize len, jbyte *buf);
    const char *(*GetStringUTFChars)(JNIEnv *env, jstring string, jboolean *isCopy);
    void (*ReleaseStringUTFChars)(JNIEnv *env, jstring string, const char *utf);
    jsize (*GetArrayLength)(JNIEnv *env, jintArray array);
    void (*SetIntArrayRegion)(JNIEnv *env, jintArray array, jsize start,
                              jsize len, const jint *buf);
};
struct JNIInvokeInterface {
    jint (*DestroyJavaVM)(JavaVM *vm);
    jint (*AttachCurrentThread)(JavaVM *vm, void **penv, void *args);
    jint (*DetachCurrentThread)(JavaVM *vm);
    jint (*GetEnv)(JavaVM *vm, void **penv, jint version);
};
#ifdef __cplusplus
}
#endif
#endif
"""

ANDROID_LOG_STUB_H = r"""
#ifndef STUB_ANDROID_LOG_H
#define STUB_ANDROID_LOG_H
#define ANDROID_LOG_INFO 4
#define ANDROID_LOG_WARN 5
#define ANDROID_LOG_ERROR 6
static inline int __android_log_print(int prio, const char *tag,
                                      const char *fmt, ...) {
    (void)prio;
    (void)tag;
    (void)fmt;
    return 0;
}
#endif
"""

STEAM_JNI_HARNESS_C = r"""
#include <jni.h>
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>

#include "android_steam_tls.h"

int android_steam_jni_warmup(JNIEnv *env);

static int h_find_calls;
static int h_find_allowed = 1;
static int h_find_violations;
static int h_local_refs;
static int h_globals;
static int h_exception_clears;
static int h_attach_calls;
static int h_detach_calls;
static int h_force_attached;
static int h_open_result = 7;
static int h_static_int_calls;
static const char *h_fail_method;

static int h_class_obj;
static int h_global_obj;
static int h_string_obj;
static int h_bytes_obj;
static int h_method_open;
static int h_method_write;
static int h_method_read;
static int h_method_close;
static int h_method_last_error;

static JNINativeInterface h_jni_table;
static JNIInvokeInterface h_vm_table;
static JNIEnv h_env_value;
static JavaVM h_vm_value;

static jclass h_find_class(JNIEnv *env, const char *name) {
    (void)env;
    h_find_calls++;
    if (!h_find_allowed) {
        h_find_violations++;
        return NULL;
    }
    if (!name || strcmp(name, "org/tboi/recomp/SteamTls") != 0) return NULL;
    h_local_refs++;
    return (jclass)&h_class_obj;
}

static jboolean h_exception_check(JNIEnv *env) {
    (void)env;
    return JNI_FALSE;
}

static void h_exception_clear(JNIEnv *env) {
    (void)env;
    h_exception_clears++;
}

static jclass h_new_global_ref(JNIEnv *env, jobject obj) {
    (void)env;
    if (!obj) return NULL;
    h_globals++;
    return (jclass)&h_global_obj;
}

static void h_delete_local_ref(JNIEnv *env, jobject obj) {
    (void)env;
    if (obj != NULL && h_local_refs > 0) h_local_refs--;
}

static jmethodID h_get_static_method_id(JNIEnv *env, jclass clazz,
                                        const char *name, const char *sig) {
    (void)env;
    (void)clazz;
    if (!name || !sig) return NULL;
    if (h_fail_method && strcmp(name, h_fail_method) == 0) return NULL;
    if (strcmp(name, "open") == 0 &&
        strcmp(sig, "(Ljava/lang/String;II)I") == 0)
        return (jmethodID)&h_method_open;
    if (strcmp(name, "write") == 0 && strcmp(sig, "(I[BII)I") == 0)
        return (jmethodID)&h_method_write;
    if (strcmp(name, "read") == 0 && strcmp(sig, "(I[BI)I") == 0)
        return (jmethodID)&h_method_read;
    if (strcmp(name, "close") == 0 && strcmp(sig, "(I)V") == 0)
        return (jmethodID)&h_method_close;
    if (strcmp(name, "lastError") == 0 &&
        strcmp(sig, "()Ljava/lang/String;") == 0)
        return (jmethodID)&h_method_last_error;
    return NULL;
}

static jstring h_new_string_utf(JNIEnv *env, const char *bytes) {
    (void)env;
    (void)bytes;
    h_local_refs++;
    return (jstring)&h_string_obj;
}

static jint h_call_static_int(JNIEnv *env, jclass clazz, jmethodID mid, ...) {
    (void)env;
    (void)clazz;
    (void)mid;
    h_static_int_calls++;
    return (jint)h_open_result;
}

static void h_call_static_void(JNIEnv *env, jclass clazz, jmethodID mid, ...) {
    (void)env;
    (void)clazz;
    (void)mid;
}

static jobject h_call_static_object(JNIEnv *env, jclass clazz,
                                    jmethodID mid, ...) {
    (void)env;
    (void)clazz;
    (void)mid;
    return NULL;
}

static jbyteArray h_new_byte_array(JNIEnv *env, jsize length) {
    (void)env;
    (void)length;
    h_local_refs++;
    return (jbyteArray)&h_bytes_obj;
}

static void h_set_byte_array_region(JNIEnv *env, jbyteArray array, jsize start,
                                    jsize len, const jbyte *buf) {
    (void)env;
    (void)array;
    (void)start;
    (void)len;
    (void)buf;
}

static void h_get_byte_array_region(JNIEnv *env, jbyteArray array, jsize start,
                                    jsize len, jbyte *buf) {
    (void)env;
    (void)array;
    (void)start;
    (void)len;
    (void)buf;
}

static const char *h_get_string_utf_chars(JNIEnv *env, jstring string,
                                          jboolean *is_copy) {
    (void)env;
    (void)string;
    if (is_copy) *is_copy = JNI_FALSE;
    return "stub";
}

static void h_release_string_utf_chars(JNIEnv *env, jstring string,
                                       const char *utf) {
    (void)env;
    (void)string;
    (void)utf;
}

static jint h_get_env(JavaVM *vm, void **penv, jint version) {
    (void)vm;
    (void)version;
    if (h_force_attached) return JNI_EDETACHED;
    if (penv) *penv = (void *)&h_env_value;
    return JNI_OK;
}

static jint h_attach_current_thread(JavaVM *vm, void **penv, void *args) {
    (void)vm;
    (void)args;
    h_attach_calls++;
    if (penv) *penv = (void *)&h_env_value;
    return JNI_OK;
}

static jint h_detach_current_thread(JavaVM *vm) {
    (void)vm;
    h_detach_calls++;
    return JNI_OK;
}

static void init_fake_jni(void) {
    memset(&h_jni_table, 0, sizeof h_jni_table);
    memset(&h_vm_table, 0, sizeof h_vm_table);
    h_jni_table.FindClass = h_find_class;
    h_jni_table.ExceptionCheck = h_exception_check;
    h_jni_table.ExceptionClear = h_exception_clear;
    h_jni_table.NewGlobalRef = h_new_global_ref;
    h_jni_table.DeleteLocalRef = h_delete_local_ref;
    h_jni_table.GetStaticMethodID = h_get_static_method_id;
    h_jni_table.NewStringUTF = h_new_string_utf;
    h_jni_table.CallStaticIntMethod = h_call_static_int;
    h_jni_table.CallStaticVoidMethod = h_call_static_void;
    h_jni_table.CallStaticObjectMethod = h_call_static_object;
    h_jni_table.NewByteArray = h_new_byte_array;
    h_jni_table.SetByteArrayRegion = h_set_byte_array_region;
    h_jni_table.GetByteArrayRegion = h_get_byte_array_region;
    h_jni_table.GetStringUTFChars = h_get_string_utf_chars;
    h_jni_table.ReleaseStringUTFChars = h_release_string_utf_chars;
    h_vm_table.AttachCurrentThread = h_attach_current_thread;
    h_vm_table.DetachCurrentThread = h_detach_current_thread;
    h_vm_table.GetEnv = h_get_env;
    h_env_value = &h_jni_table;
    h_vm_value = &h_vm_table;
    android_steam_jni_init((void *)&h_vm_value);
}

int main(int argc, char **argv) {
    if (argc < 2) return 2;
    init_fake_jni();
    if (strcmp(argv[1], "warmup_hit") == 0) {
        h_find_allowed = 1;
        int rc1 = android_steam_jni_warmup(&h_env_value);
        int finds_warm = h_find_calls;
        int locals_warm = h_local_refs;
        int globals_warm = h_globals;
        int rc2 = android_steam_jni_warmup(&h_env_value);
        int finds_second = h_find_calls - finds_warm;
        int globals_second = h_globals - globals_warm;
        h_find_calls = 0;
        h_find_allowed = 0;
        h_force_attached = 1;
        char err[128] = "";
        int handle = isaac_android_tls_open("example.invalid", 443, 100,
                                            err, sizeof err);
        printf("warmup_rc=%d warmup2_rc=%d finds_warm=%d finds_second=%d "
               "locals_warm=%d globals_warm=%d globals_second=%d handle=%d "
               "calls=%d finds_worker=%d violations=%d attaches=%d detaches=%d "
               "locals_end=%d err_class=%d\n",
               rc1, rc2, finds_warm, finds_second, locals_warm, globals_warm,
               globals_second, handle, h_static_int_calls, h_find_calls,
               h_find_violations, h_attach_calls, h_detach_calls, h_local_refs,
               strstr(err, "SteamTls class not found") != NULL);
        return 0;
    }
    if (strcmp(argv[1], "missing_fail_closed") == 0) {
        h_find_calls = 0;
        h_find_allowed = 0;
        h_force_attached = 1;
        char err[128] = "";
        int handle = isaac_android_tls_open("example.invalid", 443, 100,
                                            err, sizeof err);
        printf("handle=%d finds=%d violations=%d locals=%d globals=%d "
               "attaches=%d detaches=%d err_class=%d\n",
               handle, h_find_calls, h_find_violations, h_local_refs, h_globals,
               h_attach_calls, h_detach_calls,
               strstr(err, "SteamTls class not found") != NULL);
        return 0;
    }
    if (strcmp(argv[1], "partial_failure") == 0) {
        h_fail_method = "close";
        h_find_allowed = 1;
        int rc1 = android_steam_jni_warmup(&h_env_value);
        int finds1 = h_find_calls;
        int locals1 = h_local_refs;
        int globals1 = h_globals;
        int clears1 = h_exception_clears;
        h_find_calls = 0;
        h_find_allowed = 0;
        h_force_attached = 1;
        char err[128] = "";
        int handle = isaac_android_tls_open("example.invalid", 443, 100,
                                            err, sizeof err);
        int finds_worker = h_find_calls;
        int violations_worker = h_find_violations;
        int locals_worker = h_local_refs;
        int globals_worker = h_globals;
        h_fail_method = NULL;
        h_find_allowed = 1;
        h_force_attached = 0;
        h_find_calls = 0;
        int rc2 = android_steam_jni_warmup(&h_env_value);
        int finds_recover = h_find_calls;
        int locals_recover = h_local_refs;
        int globals_recover = h_globals;
        printf("warmup1_rc=%d finds1=%d locals1=%d globals1=%d clears1=%d "
               "handle=%d finds_worker=%d violations_worker=%d "
               "locals_worker=%d globals_worker=%d warmup2_rc=%d "
               "finds_recover=%d locals_recover=%d globals_recover=%d\n",
               rc1, finds1, locals1, globals1, clears1, handle, finds_worker,
               violations_worker, locals_worker, globals_worker, rc2,
               finds_recover, locals_recover, globals_recover);
        return 0;
    }
    return 2;
}
"""

BRIDGE_HARNESS_C = r"""
#include <jni.h>
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <pthread.h>
"""

BRIDGE_HARNESS_MAIN = r"""
static int h_find_calls;
static int h_find_allowed = 1;
static int h_find_violations;
static int h_local_refs;
static int h_globals;
static int h_exception_clears;
static int h_attach_calls;
static int h_detach_calls;
static int h_force_attached;
static int h_void_calls;
static const char *h_fail_method;

static int h_class_obj;
static int h_global_obj;
static int h_method_bridge;

static JNINativeInterface h_jni_table;
static JNIInvokeInterface h_vm_table;
static JNIEnv h_env_value;
static JavaVM h_vm_value;

static jclass h_find_class(JNIEnv *env, const char *name) {
    (void)env;
    h_find_calls++;
    if (!h_find_allowed) {
        h_find_violations++;
        return NULL;
    }
    if (!name || strcmp(name, "org/tboi/recomp/NativeBridge") != 0)
        return NULL;
    h_local_refs++;
    return (jclass)&h_class_obj;
}

static jboolean h_exception_check(JNIEnv *env) {
    (void)env;
    return JNI_FALSE;
}

static void h_exception_clear(JNIEnv *env) {
    (void)env;
    h_exception_clears++;
}

static jclass h_new_global_ref(JNIEnv *env, jobject obj) {
    (void)env;
    if (!obj) return NULL;
    h_globals++;
    return (jclass)&h_global_obj;
}

static void h_delete_local_ref(JNIEnv *env, jobject obj) {
    (void)env;
    if (obj != NULL && h_local_refs > 0) h_local_refs--;
}

static jmethodID h_get_static_method_id(JNIEnv *env, jclass clazz,
                                        const char *name, const char *sig) {
    (void)env;
    (void)clazz;
    if (!name || !sig) return NULL;
    if (h_fail_method && strcmp(name, h_fail_method) == 0) return NULL;
    if (strcmp(name, "steamCloudOnConflict") == 0 &&
        strcmp(sig, "(IJJ)V") == 0)
        return (jmethodID)&h_method_bridge;
    return NULL;
}

static void h_call_static_void(JNIEnv *env, jclass clazz, jmethodID mid, ...) {
    (void)env;
    (void)clazz;
    (void)mid;
    h_void_calls++;
}

static jint h_get_env(JavaVM *vm, void **penv, jint version) {
    (void)vm;
    (void)version;
    if (h_force_attached) return JNI_EDETACHED;
    if (penv) *penv = (void *)&h_env_value;
    return JNI_OK;
}

static jint h_attach_current_thread(JavaVM *vm, void **penv, void *args) {
    (void)vm;
    (void)args;
    h_attach_calls++;
    if (penv) *penv = (void *)&h_env_value;
    return JNI_OK;
}

static jint h_detach_current_thread(JavaVM *vm) {
    (void)vm;
    h_detach_calls++;
    return JNI_OK;
}

static void init_fake_jni(void) {
    memset(&h_jni_table, 0, sizeof h_jni_table);
    memset(&h_vm_table, 0, sizeof h_vm_table);
    h_jni_table.FindClass = h_find_class;
    h_jni_table.ExceptionCheck = h_exception_check;
    h_jni_table.ExceptionClear = h_exception_clear;
    h_jni_table.NewGlobalRef = h_new_global_ref;
    h_jni_table.DeleteLocalRef = h_delete_local_ref;
    h_jni_table.GetStaticMethodID = h_get_static_method_id;
    h_jni_table.CallStaticVoidMethod = h_call_static_void;
    h_vm_table.AttachCurrentThread = h_attach_current_thread;
    h_vm_table.DetachCurrentThread = h_detach_current_thread;
    h_vm_table.GetEnv = h_get_env;
    h_env_value = &h_jni_table;
    h_vm_value = &h_vm_table;
    steam_cloud_bridge_init((void *)&h_vm_value);
}

int main(int argc, char **argv) {
    if (argc < 2) return 2;
    init_fake_jni();
    if (strcmp(argv[1], "warmup_hit") == 0) {
        h_find_allowed = 1;
        int rc1 = steam_cloud_bridge_warmup(&h_env_value);
        int finds_warm = h_find_calls;
        int locals_warm = h_local_refs;
        int globals_warm = h_globals;
        int rc2 = steam_cloud_bridge_warmup(&h_env_value);
        int finds_second = h_find_calls - finds_warm;
        int globals_second = h_globals - globals_warm;
        h_find_calls = 0;
        h_find_allowed = 0;
        h_force_attached = 1;
        int ok = steam_cloud_notify_java(42, 1000, 2000);
        printf("warmup_rc=%d warmup2_rc=%d finds_warm=%d finds_second=%d "
               "locals_warm=%d globals_warm=%d globals_second=%d notify_ok=%d "
               "finds_worker=%d violations=%d attaches=%d detaches=%d "
               "void_calls=%d locals_end=%d\n",
               rc1, rc2, finds_warm, finds_second, locals_warm, globals_warm,
               globals_second, ok, h_find_calls, h_find_violations,
               h_attach_calls, h_detach_calls, h_void_calls, h_local_refs);
        return 0;
    }
    if (strcmp(argv[1], "missing_fail_closed") == 0) {
        h_find_allowed = 0;
        h_force_attached = 1;
        h_find_calls = 0;
        steam_cloud_bridge_init((void *)&h_vm_value);
        int finds_init = h_find_calls;
        int ok = steam_cloud_notify_java(42, 1000, 2000);
        printf("finds_init=%d notify_ok=%d finds=%d violations=%d locals=%d "
               "globals=%d attaches=%d detaches=%d void_calls=%d\n",
               finds_init, ok, h_find_calls, h_find_violations, h_local_refs,
               h_globals, h_attach_calls, h_detach_calls, h_void_calls);
        return 0;
    }
    if (strcmp(argv[1], "partial_failure") == 0) {
        h_fail_method = "steamCloudOnConflict";
        h_find_allowed = 1;
        int rc1 = steam_cloud_bridge_warmup(&h_env_value);
        int finds1 = h_find_calls;
        int locals1 = h_local_refs;
        int globals1 = h_globals;
        int clears1 = h_exception_clears;
        h_find_calls = 0;
        h_find_allowed = 0;
        h_force_attached = 1;
        int ok = steam_cloud_notify_java(42, 1000, 2000);
        int finds_worker = h_find_calls;
        int violations_worker = h_find_violations;
        int locals_worker = h_local_refs;
        int globals_worker = h_globals;
        h_fail_method = NULL;
        h_find_allowed = 1;
        h_force_attached = 0;
        h_find_calls = 0;
        int rc2 = steam_cloud_bridge_warmup(&h_env_value);
        int finds_recover = h_find_calls;
        int locals_recover = h_local_refs;
        int globals_recover = h_globals;
        printf("warmup1_rc=%d finds1=%d locals1=%d globals1=%d clears1=%d "
               "notify_ok=%d finds_worker=%d violations_worker=%d "
               "locals_worker=%d globals_worker=%d warmup2_rc=%d "
               "finds_recover=%d locals_recover=%d globals_recover=%d\n",
               rc1, finds1, locals1, globals1, clears1, ok, finds_worker,
               violations_worker, locals_worker, globals_worker, rc2,
               finds_recover, locals_recover, globals_recover);
        return 0;
    }
    return 2;
}
"""


def extract_bridge_host_block(source: str) -> str:
    begin = source.find(BRIDGE_BLOCK_BEGIN)
    if begin < 0:
        raise AssertionError("missing STEAM_CLOUD_BRIDGE_HOST_BEGIN marker")
    end = source.find(BRIDGE_BLOCK_END, begin)
    if end < 0:
        raise AssertionError("missing STEAM_CLOUD_BRIDGE_HOST_END marker")
    return source[begin:end]


def parse_kv_int_output(text: str) -> dict[str, int]:
    values: dict[str, int] = {}
    for token in text.split():
        key, sep, value = token.partition("=")
        if sep:
            values[key] = int(value)
    return values


def host_cc() -> str:
    cc = shutil.which("cc") or shutil.which("gcc") or shutil.which("clang")
    if not cc:
        raise unittest.SkipTest("no host C compiler available")
    return cc


def write_jni_stub_headers(root: Path) -> Path:
    stub = root / "stub"
    (stub / "android").mkdir(parents=True, exist_ok=True)
    (stub / "jni.h").write_text(JNI_STUB_H, encoding="utf-8")
    (stub / "android" / "log.h").write_text(ANDROID_LOG_STUB_H, encoding="utf-8")
    return stub


def compile_harness(
    cc: str, sources: list[Path], include_dirs: list[Path], exe: Path
) -> None:
    argv = [
        cc, "-std=gnu11", "-Wall", "-Wextra", "-Werror",
        "-Wno-unused-function", "-Wno-unused-parameter",
        "-D_GNU_SOURCE", "-pthread",
    ]
    for inc in include_dirs:
        argv.extend(["-I", str(inc)])
    argv.extend(str(s) for s in sources)
    argv.extend(["-o", str(exe)])
    result = subprocess.run(
        argv,
        stdout=subprocess.PIPE,
        stderr=subprocess.PIPE,
        text=True,
        encoding="utf-8",
        errors="replace",
        check=False,
    )
    if result.returncode != 0:
        raise AssertionError(
            "JNI cache harness build failed:\n" + result.stdout + result.stderr
        )


def build_steam_jni_harness(root: Path) -> Path:
    cc = host_cc()
    root.mkdir(parents=True, exist_ok=True)
    stub = write_jni_stub_headers(root)
    harness = root / "steam_jni_harness.c"
    harness.write_text(STEAM_JNI_HARNESS_C, encoding="utf-8")
    exe = root / "steam_jni_harness"
    compile_harness(
        cc,
        [STEAM_JNI_C_PATH, harness],
        [stub, ANDROID_DIR],
        exe,
    )
    return exe


def build_bridge_harness(root: Path) -> Path:
    cc = host_cc()
    root.mkdir(parents=True, exist_ok=True)
    stub = write_jni_stub_headers(root)
    block = extract_bridge_host_block(
        JNI_C_PATH.read_text(encoding="utf-8")
    )
    harness = root / "bridge_harness.c"
    harness.write_text(
        BRIDGE_HARNESS_C + "\n" + block + "\n" + BRIDGE_HARNESS_MAIN,
        encoding="utf-8",
    )
    exe = root / "bridge_harness"
    compile_harness(cc, [harness], [stub], exe)
    return exe


class SteamCloudJniCacheHarnessTest(unittest.TestCase):
    @classmethod
    def setUpClass(cls) -> None:
        cls.tmp = tempfile.TemporaryDirectory()
        cls.root = Path(cls.tmp.name)
        cls.steam_jni = build_steam_jni_harness(cls.root / "steam_jni")
        cls.bridge = build_bridge_harness(cls.root / "bridge")

    @classmethod
    def tearDownClass(cls) -> None:
        cls.tmp.cleanup()

    def run_kv(self, exe: Path, command: str) -> dict[str, int]:
        result = subprocess.run(
            [str(exe), command],
            stdout=subprocess.PIPE,
            stderr=subprocess.PIPE,
            text=True,
            encoding="utf-8",
            errors="replace",
            check=False,
        )
        if result.returncode != 0:
            self.fail(
                f"harness {exe.name} {command} failed rc={result.returncode}\n"
                + result.stdout + result.stderr
            )
        values = parse_kv_int_output(result.stdout.strip())
        self.assertTrue(values, f"no key=value output: {result.stdout!r}")
        return values

    def test_steam_tls_cache_hit_worker_never_calls_find_class(self) -> None:
        values = self.run_kv(self.steam_jni, "warmup_hit")
        self.assertEqual(values["warmup_rc"], 0)
        self.assertEqual(values["warmup2_rc"], 0)
        self.assertEqual(values["finds_warm"], 1)
        self.assertEqual(values["finds_second"], 0)
        self.assertEqual(values["locals_warm"], 0)
        self.assertEqual(values["globals_warm"], 1)
        self.assertEqual(values["globals_second"], 0)
        self.assertEqual(values["handle"], 7)
        self.assertEqual(values["calls"], 1)
        self.assertEqual(values["finds_worker"], 0)
        self.assertEqual(values["violations"], 0)
        self.assertEqual(values["attaches"], 1)
        self.assertEqual(values["detaches"], 1)
        self.assertEqual(values["locals_end"], 0)
        self.assertEqual(values["err_class"], 0)

    def test_steam_tls_missing_cache_fails_closed_no_leak(self) -> None:
        values = self.run_kv(self.steam_jni, "missing_fail_closed")
        self.assertEqual(values["handle"], -1)
        self.assertEqual(values["finds"], 0)
        self.assertEqual(values["violations"], 0)
        self.assertEqual(values["locals"], 0)
        self.assertEqual(values["globals"], 0)
        self.assertEqual(values["attaches"], 1)
        self.assertEqual(values["detaches"], 1)
        self.assertEqual(values["err_class"], 1)

    def test_steam_tls_partial_cache_failure_no_leak_and_recovers(self) -> None:
        values = self.run_kv(self.steam_jni, "partial_failure")
        self.assertEqual(values["warmup1_rc"], -1)
        self.assertEqual(values["finds1"], 1)
        self.assertEqual(values["locals1"], 0)
        self.assertEqual(values["globals1"], 0)
        self.assertGreaterEqual(values["clears1"], 1)
        self.assertEqual(values["handle"], -1)
        self.assertEqual(values["finds_worker"], 0)
        self.assertEqual(values["violations_worker"], 0)
        self.assertEqual(values["locals_worker"], 0)
        self.assertEqual(values["globals_worker"], 0)
        self.assertEqual(values["warmup2_rc"], 0)
        self.assertEqual(values["finds_recover"], 1)
        self.assertEqual(values["locals_recover"], 0)
        self.assertEqual(values["globals_recover"], 1)

    def test_nativebridge_cache_hit_worker_never_calls_find_class(self) -> None:
        values = self.run_kv(self.bridge, "warmup_hit")
        self.assertEqual(values["warmup_rc"], 1)
        self.assertEqual(values["warmup2_rc"], 1)
        self.assertEqual(values["finds_warm"], 1)
        self.assertEqual(values["finds_second"], 0)
        self.assertEqual(values["locals_warm"], 0)
        self.assertEqual(values["globals_warm"], 1)
        self.assertEqual(values["globals_second"], 0)
        self.assertEqual(values["notify_ok"], 1)
        self.assertEqual(values["finds_worker"], 0)
        self.assertEqual(values["violations"], 0)
        self.assertEqual(values["attaches"], 1)
        self.assertEqual(values["detaches"], 1)
        self.assertEqual(values["void_calls"], 1)
        self.assertEqual(values["locals_end"], 0)

    def test_nativebridge_missing_cache_fails_closed_no_leak(self) -> None:
        values = self.run_kv(self.bridge, "missing_fail_closed")
        self.assertEqual(values["finds_init"], 0)
        self.assertEqual(values["notify_ok"], 0)
        self.assertEqual(values["finds"], 0)
        self.assertEqual(values["violations"], 0)
        self.assertEqual(values["locals"], 0)
        self.assertEqual(values["globals"], 0)
        self.assertEqual(values["attaches"], 0)
        self.assertEqual(values["detaches"], 0)
        self.assertEqual(values["void_calls"], 0)

    def test_nativebridge_partial_cache_failure_no_leak_and_recovers(self) -> None:
        values = self.run_kv(self.bridge, "partial_failure")
        self.assertEqual(values["warmup1_rc"], 0)
        self.assertEqual(values["finds1"], 1)
        self.assertEqual(values["locals1"], 0)
        self.assertEqual(values["globals1"], 0)
        self.assertGreaterEqual(values["clears1"], 1)
        self.assertEqual(values["notify_ok"], 0)
        self.assertEqual(values["finds_worker"], 0)
        self.assertEqual(values["violations_worker"], 0)
        self.assertEqual(values["locals_worker"], 0)
        self.assertEqual(values["globals_worker"], 0)
        self.assertEqual(values["warmup2_rc"], 1)
        self.assertEqual(values["finds_recover"], 1)
        self.assertEqual(values["locals_recover"], 0)
        self.assertEqual(values["globals_recover"], 1)


class SteamCloudJniCacheStaticTest(unittest.TestCase):
    @classmethod
    def setUpClass(cls) -> None:
        cls.source = JNI_C_PATH.read_text(encoding="utf-8")
        cls.steam_source = STEAM_JNI_C_PATH.read_text(encoding="utf-8")
        cls.bridge_block = extract_bridge_host_block(cls.source)
        cls.native_bridge_java = NATIVE_BRIDGE_JAVA_PATH.read_text(encoding="utf-8")
        cls.steam_tls_java = STEAM_TLS_JAVA_PATH.read_text(encoding="utf-8")
        cls.activity_java = ISAAC_ACTIVITY_JAVA_PATH.read_text(encoding="utf-8")

    def function_body(self, source: str, start_marker: str) -> str:
        start = source.index(start_marker)
        end = source.index("\n}\n", start)
        return source[start:end]

    def test_steam_tls_methods_cached_and_worker_fails_closed(self) -> None:
        self.assertIn("static int cache_handles_locked", self.steam_source)
        self.assertIn("int android_steam_jni_warmup(JNIEnv *env)", self.steam_source)
        self.assertEqual(
            self.steam_source.count("FindClass("),
            1,
            "SteamTls FindClass must only exist in the Java-thread cache populator",
        )
        cache_body = self.function_body(
            self.steam_source, "static int cache_handles_locked"
        )
        self.assertIn("FindClass(env, TLS_CLASS)", cache_body)
        self.assertIn('"open", "(Ljava/lang/String;II)I"', self.steam_source)
        self.assertIn('"write", "(I[BII)I"', self.steam_source)
        self.assertIn('"read", "(I[BI)I"', self.steam_source)
        self.assertIn('"close", "(I)V"', self.steam_source)
        self.assertIn('"lastError", "()Ljava/lang/String;"', self.steam_source)
        self.assertIn("g_handles_ready = 1;", cache_body)
        self.assertIn("DeleteLocalRef(env, c)", cache_body)
        ensure_body = self.function_body(self.steam_source, "static int ensure_class")
        self.assertNotIn("FindClass", ensure_body)
        self.assertIn("g_handles_ready", ensure_body)
        self.assertIn("return -1;", ensure_body)
        worker_start = self.steam_source.index("int isaac_android_tls_open")
        self.assertNotIn("FindClass", self.steam_source[worker_start:])

    def test_nativebridge_method_cached_and_worker_fails_closed(self) -> None:
        self.assertEqual(
            self.bridge_block.count("FindClass("),
            1,
            "NativeBridge FindClass must only exist in the Java-thread cache populator",
        )
        cache_body = self.function_body(
            self.bridge_block, "static int steam_cloud_bridge_cache_locked"
        )
        self.assertIn("FindClass(env, CLOUD_BRIDGE_CLASS)", cache_body)
        self.assertIn("GetStaticMethodID", cache_body)
        self.assertIn("CLOUD_BRIDGE_METHOD, CLOUD_BRIDGE_SIG", cache_body)
        self.assertIn("NewGlobalRef", cache_body)
        self.assertIn("DeleteLocalRef(env, c)", cache_body)
        self.assertIn("g_cloud_bridge_ready = 1;", cache_body)
        resolve_body = self.function_body(
            self.bridge_block, "static int steam_cloud_bridge_resolve"
        )
        self.assertNotIn("FindClass", resolve_body)
        self.assertIn("g_cloud_bridge_ready", resolve_body)
        notify_body = self.function_body(
            self.bridge_block, "static int steam_cloud_notify_java"
        )
        self.assertNotIn("FindClass", notify_body)
        init_body = self.function_body(
            self.bridge_block, "static void steam_cloud_bridge_init"
        )
        self.assertNotIn("FindClass", init_body)
        self.assertNotIn("AttachCurrentThread", init_body)

    def test_jni_onload_and_java_startup_warmup(self) -> None:
        onload_body = self.function_body(self.source, "JNIEXPORT jint JNICALL JNI_OnLoad")
        self.assertIn("android_steam_jni_warmup(env)", onload_body)
        self.assertIn("steam_cloud_bridge_warmup(env)", onload_body)
        self.assertIn("GetEnv", onload_body)
        self.assertNotIn("AttachCurrentThread", onload_body)
        self.assertIn(
            "Java_org_tboi_recomp_NativeBridge_steamJniWarmup", self.source
        )
        warmup_body = self.function_body(
            self.source,
            "Java_org_tboi_recomp_NativeBridge_steamJniWarmup",
        )
        self.assertIn("android_steam_jni_warmup(env)", warmup_body)
        self.assertIn("steam_cloud_bridge_warmup(env)", warmup_body)
        self.assertIn("public static native int steamJniWarmup();",
                      self.native_bridge_java)
        warmup_call = self.activity_java.index("NativeBridge.steamJniWarmup();")
        thread_start = self.activity_java.index("new Thread(")
        self.assertLess(
            warmup_call,
            thread_start,
            "Java startup warmup must run before the game thread starts",
        )
        self.assertIn("steamJniWarmup", self.steam_tls_java)


if __name__ == "__main__":
    unittest.main(verbosity=2)
