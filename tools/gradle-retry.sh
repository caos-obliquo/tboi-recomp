#!/usr/bin/env bash
# Run a Gradle command with bounded retries on transient registry rate limits.
#
# Maven Central and the Gradle plugin portal occasionally answer GitHub-hosted
# runners with HTTP 429 Too Many Requests (issue #202). That is infrastructure,
# not a build defect: the same command passes on a later attempt. Retry only
# rate-limit errors, with exponential backoff and a hard attempt cap, so a real
# build failure still fails immediately and is never hidden.
#
# Environment:
#   GRADLE_RETRY_ATTEMPTS  total attempts, default 4 (1 initial + 3 retries)
#   GRADLE_RETRY_DELAY     initial backoff in seconds, default 15
#   GRADLE_RETRY_MAX_DELAY cap on backoff in seconds, default 120
set -uo pipefail

max_attempts="${GRADLE_RETRY_ATTEMPTS:-4}"
delay="${GRADLE_RETRY_DELAY:-15}"
max_delay="${GRADLE_RETRY_MAX_DELAY:-120}"

if ! [[ "$max_attempts" =~ ^[1-9][0-9]*$ ]]; then
  echo "gradle-retry: GRADLE_RETRY_ATTEMPTS must be a positive integer" >&2
  exit 2
fi
if ! [[ "$delay" =~ ^[0-9]+$ ]] || ! [[ "$max_delay" =~ ^[0-9]+$ ]]; then
  echo "gradle-retry: delays must be non-negative integers" >&2
  exit 2
fi
if [ "$#" -eq 0 ]; then
  echo "gradle-retry: no command given" >&2
  exit 2
fi

log="$(mktemp)"
trap 'rm -f "$log"' EXIT

attempt=1
while :; do
  : >"$log"
  "$@" 2>&1 | tee "$log"
  status=${PIPESTATUS[0]}
  if [ "$status" -eq 0 ]; then
    exit 0
  fi

  if [ "$attempt" -ge "$max_attempts" ]; then
    echo "gradle-retry: attempt ${attempt}/${max_attempts} failed (exit ${status}); giving up" >&2
    exit "$status"
  fi

  if ! grep -qiE '(status code 429|Too Many Requests|HTTP 429)' "$log"; then
    echo "gradle-retry: attempt ${attempt}/${max_attempts} failed (exit ${status}) with a non-rate-limit error; not retrying" >&2
    exit "$status"
  fi

  echo "gradle-retry: attempt ${attempt}/${max_attempts} hit a registry rate limit (429); retrying in ${delay}s" >&2
  if [ "$delay" -gt 0 ]; then
    sleep "$delay"
  fi
  attempt=$((attempt + 1))
  delay=$((delay * 2))
  if [ "$delay" -gt "$max_delay" ]; then
    delay="$max_delay"
  fi
done
