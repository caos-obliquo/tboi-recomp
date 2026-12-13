#!/usr/bin/env python3
"""Version and release-notes plumbing for tboi-recomp.

The version lives in exactly one place, the `project(... VERSION ...)` line of
CMakeLists.txt, because CMake already has to agree with whatever ships. This
script is the only thing that reads or writes it, so there is no second copy to
drift.

    release.py version            print the current version
    release.py body <version>     render the GitHub release body for it
    release.py check              exit nonzero if CHANGELOG has no section for it
    release.py documented         print the newest version that has a section
    release.py bump patch         bump and rewrite CMakeLists.txt in place
    release.py bump-notes --pr N  bump patch and write the CHANGELOG section
                              from pull request N: title, body, linked
                              issues, changed files and docs touched
    release.py record-missing     bump patch once and record every merged pull
                              request that has no section yet, in one
                              accumulating section (the catch-up PR path)
    release.py selftest           check the issue-reference parser against the
                              bodies it has already misread once

`body` prefers the curated CHANGELOG section, because that is where the Why and
Effect lines live, and falls back to the commit log only when there is no
section. A release must never publish a commit list in place of the explanation
someone bothered to write.
"""

from __future__ import annotations

import argparse
import datetime as dt
import json
import re
import subprocess
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
CMAKE_LISTS = ROOT / "CMakeLists.txt"
CHANGELOG = ROOT / "CHANGELOG.md"
REPO_URL = "https://github.com/caos-obliquo/tboi-recomp"
REPO_SLUG = "/".join(REPO_URL.rsplit("/", 2)[-2:])

# Issue references are taken from links, not from bare `#N` text everywhere.
# A dependabot body embeds upstream release notes, which contain anchors such as
# `<a href="https://redirect.github.com/actions/setup-java/issues/597">#597</a>`.
# Reading that as *our* issue 597 killed the record step for every merge after
# PR #125 (issue #187).
MARKDOWN_LINK = re.compile(r"\[([^\]]*)\]\(([^)\s]+)\)")
HTML_ANCHOR = re.compile(
    r'<a\s[^>]*?href="([^"]+)"[^>]*>(.*?)</a>', re.IGNORECASE | re.DOTALL
)
BARE_ISSUE = re.compile(r"#(\d+)\b")
RAW_URL = re.compile(r"https?://[^\s)>\]]+")
OWN_ISSUE_URL = re.compile(
    r"/" + re.escape(REPO_SLUG) + r"/(?:issues|pull|discussions)/(\d+)"
)

PROJECT_LINE = re.compile(
    r"^\s*project\(\s*\S+\s+VERSION\s+(?P<version>\d+\.\d+\.\d+)\s",
    re.MULTILINE,
)
HEADER = re.compile(
    r"^## \[(?P<tag>[^\]]+)\](?: - (?P<date>[\d-]+))?[^\S\n]*$", re.MULTILINE
)


def read_version() -> str:
    text = CMAKE_LISTS.read_text(encoding="utf-8")
    match = PROJECT_LINE.search(text)
    if match is None:
        raise SystemExit(
            f"no `project(... VERSION x.y.z ...)` line in {CMAKE_LISTS.name}; "
            "this script refuses to guess the version"
        )
    return match.group("version")


def write_version(new: str) -> None:
    text = CMAKE_LISTS.read_text(encoding="utf-8")
    updated = PROJECT_LINE.sub(
        lambda m: m.group(0).replace(m.group("version"), new), text, count=1
    )
    if updated == text:
        raise SystemExit(f"rewriting the version in {CMAKE_LISTS.name} changed nothing")
    CMAKE_LISTS.write_text(updated, encoding="utf-8")


def section_for(version: str) -> tuple[str, str] | None:
    if not CHANGELOG.exists():
        return None
    text = CHANGELOG.read_text(encoding="utf-8")
    headers = list(HEADER.finditer(text))
    wanted = version.lstrip("v")

    for index, header in enumerate(headers):
        if header.group("tag").lstrip("v") != wanted:
            continue
        end = headers[index + 1].start() if index + 1 < len(headers) else len(text)
        body = text[header.end() : end].strip()
        if not header.group("date"):
            return None
        return header.group("date"), strip_link_refs(body)

    return None


def latest_documented() -> str | None:
    """The newest version that has a dated CHANGELOG section.

    This is not the same as the declared version. The Release workflow bumps
    the patch after publishing, so main normally sits one version ahead of the
    changelog until the next section is written.
    """
    if not CHANGELOG.exists():
        return None
    found = [
        match.group("tag").lstrip("v")
        for match in HEADER.finditer(CHANGELOG.read_text(encoding="utf-8"))
        if match.group("date") and re.fullmatch(r"v?[\d.]+", match.group("tag"))
    ]
    return found[0] if found else None


def strip_link_refs(body: str) -> str:
    """Drop the trailing `[v0.1.0]: https://...` definitions.

    They belong to the changelog's own footnote block, not in release notes,
    where the equivalent link is the Full Changelog line already appended.
    """
    kept = [
        line
        for line in body.splitlines()
        if not re.match(r"^\[[^\]]+\]:\s*\S", line)
    ]
    return "\n".join(kept).strip()


def previous_tag(version: str) -> str:
    """The highest tag strictly below `version`, for the compare link."""
    completed = subprocess.run(
        ["git", "tag", "--list", "v*", "--sort=-v:refname"],
        cwd=ROOT,
        capture_output=True,
        text=True,
        check=False,
    )
    wanted = version.lstrip("v")
    for line in completed.stdout.split():
        candidate = line.lstrip("v")
        if candidate == wanted:
            break
        return line
    return ""


def compare_url(version: str) -> str:
    """The compare link, which degrades to the tag itself on a first release."""
    tag = f"v{version.lstrip('v')}"
    previous = previous_tag(version)
    return f"{REPO_URL}/compare/{previous}...{tag}" if previous else f"{REPO_URL}/releases/tag/{tag}"


def commit_list(since: str) -> list[str]:
    args = ["git", "log", "--no-merges", "--pretty=- %s"]
    args += [f"{since}..HEAD"] if since else ["HEAD"]
    out = subprocess.run(
        args, cwd=ROOT, capture_output=True, text=True, check=False
    )
    return [line for line in out.stdout.splitlines() if line.startswith("- ")]


def render_body(version: str) -> str:
    tag = f"v{version.lstrip('v')}"
    section = section_for(version)
    parts = [f"## {tag}", ""]

    if section is not None:
        date, body = section
        parts += [
            f"Released {date}.", "",
            "### Changes", "",
            body, "",
            f"**Full Changelog**: {compare_url(version)}",
        ]
    else:
        parts += [
            "### Changes", "",
            "No CHANGELOG section was written for this version, so this is a bare "
            "commit list and not an explanation.", "",
        ]
        parts += commit_list(previous_tag(version))
        parts += ["", f"**Full Changelog**: {compare_url(version)}"]

    return "\n".join(parts).rstrip() + "\n"


def gh_pr(number: str) -> dict:
    """Pull request metadata, from the GitHub CLI that runners already have."""
    out = subprocess.run(
        ["gh", "pr", "view", str(number),
         "--json", "title,body,number,mergedAt,files,url,commits,"
                  "comments,reviews,author"],
        capture_output=True, text=True, check=True,
    )
    return json.loads(out.stdout)


def gh_issue(number: int) -> dict:
    """Issue metadata, or nothing if the reference does not resolve here.

    A body can cite an issue that no longer exists. That is a gap in the record,
    not a reason to abandon the whole catch-up: the caller skips the row and the
    warning says which number was lost.
    """
    try:
        out = subprocess.run(
            ["gh", "issue", "view", str(number), "--json", "title,state,url"],
            capture_output=True, text=True, check=True,
        )
    except subprocess.CalledProcessError as error:
        detail = (error.stderr or "").strip().splitlines()
        print(
            f"::warning::issue #{number} could not be read"
            + (f": {detail[-1]}" if detail else ""),
            file=sys.stderr,
        )
        return {}
    return json.loads(out.stdout)


def _refs_in_url(url: str) -> set[int]:
    """Numbers cited by a URL, but only when the URL names this repository."""
    match = OWN_ISSUE_URL.search(url)
    return {int(match.group(1))} if match else set()


def linked_issue_numbers(body: str) -> list[int]:
    """Issue numbers a pull request body actually references.

    Links are resolved before the text is scanned: a link or anchor to another
    repository contributes nothing, and its visible text is dropped so an
    upstream `#597` cannot be mistaken for ours. Bare `#N` in prose still counts,
    which is how most of our own references are written.
    """
    found: set[int] = set()

    def anchor(match: re.Match) -> str:
        found.update(_refs_in_url(match.group(1)))
        return " "

    def link(match: re.Match) -> str:
        found.update(_refs_in_url(match.group(2)))
        return " "

    text = HTML_ANCHOR.sub(anchor, body)
    text = MARKDOWN_LINK.sub(link, text)
    for url in RAW_URL.findall(text):
        found.update(_refs_in_url(url))
    text = RAW_URL.sub(" ", text)
    found.update(int(number) for number in BARE_ISSUE.findall(text))
    return sorted(found)


def short(oid: str) -> str:
    return oid[:8]


def compose_pr_block(pr: dict, date: str) -> str:
    """Build the `### Merged: ...` block for one pull request.

    Deliberately large. A changelog is the durable record of what shipped and why,
    and a terse one-line summary is what forces the next session to redig the pull
    request in order to understand it. Every field here is pulled from GitHub, so
    the section cannot drift from the change it describes.
    """
    lines = []
    lines.append(
        f"### Merged: [#{pr['number']}]({pr.get('url', '')}) — {pr['title']}"
    )
    lines.append("")

    files = pr.get("files") or []
    adds = sum(f.get("additions", 0) for f in files)
    dels = sum(f.get("deletions", 0) for f in files)
    author = (pr.get("author") or {}).get("login", "unknown")
    merged = (pr.get("mergedAt") or "")[:10]
    lines += [
        f"**Author:** @{author}  **Merged:** {merged or date}  "
        f"**Files:** {len(files)} changed, +{adds}/-{dels}.",
        "",
    ]

    body = (pr.get("body") or "").strip()
    if body:
        lines += [
            "<details>",
            "<summary>Pull request body</summary>",
            "",
            body,
            "",
            "</details>",
            "",
        ]

    linked = linked_issue_numbers(body)
    if linked:
        lines.append("#### Closes")
        lines.append("")
        for n in linked:
            info = gh_issue(n)
            if not info:
                continue
            state = info.get("state", "?").lower()
            marker = "x" if state == "closed" else " "
            lines.append(
                f"- [`{marker}`] [#{n}]({info.get('url', '')}) "
                f"{info.get('title', '')} ({state})"
            )
        lines.append("")

    commits = pr.get("commits") or []
    if commits:
        lines.append("#### Commits")
        lines.append("")
        for commit in commits:
            # The GitHub CLI returns these as messageHeadline/messageBody,
            # not as a single `message`. Reading the wrong key produced a
            # changelog of 26 identical "(no subject)" lines.
            subject = (commit.get("messageHeadline") or "").strip() or "(no subject)"
            detail = (commit.get("messageBody") or "").strip()
            lines.append(f"- `{short(commit.get('oid', ''))}` {subject}")
            if detail:
                lines += [f"  {line}" for line in detail.splitlines() if line.strip()]
        lines.append("")

    if files:
        lines.append("#### Files changed")
        lines.append("")
        lines.append("| file | + | - |")
        lines.append("|---|---:|---:|")
        for f in sorted(files, key=lambda x: str(x.get("path", ""))):
            lines.append(
                f"| `{f.get('path', '')}` | {f.get('additions', 0)} "
                f"| {f.get('deletions', 0)} |"
            )
        lines.append("")

    docs = sorted(f.get("path", "") for f in files if str(f.get("path", "")).endswith(".md"))
    if docs:
        lines.append("#### Documentation")
        lines.append("")
        lines += [f"- `{d}`" for d in docs]
        lines.append("")

    comments = pr.get("comments") or []
    if comments:
        lines.append("#### Discussion")
        lines.append("")
        for comment in comments:
            who = (comment.get("author") or {}).get("login", "unknown")
            when = (comment.get("createdAt") or "")[:10]
            text = (comment.get("body") or "").strip()
            lines.append(f"**@{who}** ({when}):")
            lines.append("")
            for paragraph in text.split("\n\n"):
                lines += [f"> {line}" for line in paragraph.splitlines()]
                lines.append(">")
        lines.append("")

    reviews = pr.get("reviews") or []
    if reviews:
        lines.append("#### Review")
        lines.append("")
        for review in reviews:
            who = (review.get("author") or {}).get("login", "unknown")
            state = review.get("state", "?")
            text = (review.get("body") or "").strip()
            lines.append(f"- **@{who}** — {state}" + (f": {text}" if text else ""))
        lines.append("")

    return "\n".join(lines).rstrip() + "\n"


def compose_version_section(pr: dict, version: str, date: str, carried: str) -> str:
    """Build the `## [x.y.z]` section for one merged pull request.

    `carried` is whatever was sitting under `## [Unreleased]`, which this version
    is taking out of flight.
    """
    return compose_multi_section([pr], version, date, carried)


def compose_multi_section(prs: list[dict], version: str, date: str, carried: str) -> str:
    """Build one `## [x.y.z]` section carrying a block per merged pull request.

    This is the catch-up shape: the many merges that the per-merge workflow could
    not record share a single patch bump, exactly as the earlier catch-ups did.
    """
    lines = [f"## [{version}] - {date}", ""]
    for pr in prs:
        lines += [compose_pr_block(pr, date), ""]

    if carried.strip():
        lines += ["#### Carried from Unreleased", "", carried.strip(), ""]

    return "\n".join(lines).rstrip() + "\n"


def unreleased_span(text: str) -> tuple[re.Match, int, str]:
    """Locate `## [Unreleased]` and return its header match, end offset and body."""
    headers = list(HEADER.finditer(text))
    unreleased = next(
        (h for h in headers if h.group("tag").lstrip("v").lower() == "unreleased"),
        None,
    )
    if unreleased is None:
        raise SystemExit(f"{CHANGELOG.name} has no `## [Unreleased]` section")
    index = headers.index(unreleased)
    end = headers[index + 1].start() if index + 1 < len(headers) else len(text)
    return unreleased, end, text[unreleased.end():end].strip()


def insert_before_unreleased(section: str) -> None:
    """Put a composed version section above `## [Unreleased]`.

    Inserting here rather than at the file top is what keeps the newest section
    and the declared version next to each other; `cmd_bump_notes` has always
    written at this boundary and the catch-up path must not invent a second one.
    """
    text = CHANGELOG.read_text(encoding="utf-8")
    unreleased, end, _ = unreleased_span(text)
    text = (
        text[:unreleased.start()]
        + section
        + "\n\n## [Unreleased]\n\n"
        + text[end:]
    )
    CHANGELOG.write_text(text, encoding="utf-8")


def cmd_bump_notes(pr_number: str) -> int:
    """Bump the patch and record the pull request that caused it.

    The section is written *before* the bump is reported, so a failure here
    leaves CMakeLists.txt untouched: a version with no notes must never exist,
    because `release.py check` would then pass a release built on a commit list.
    """
    old = read_version()
    major, minor, patch = (int(part) for part in old.split("."))
    new = f"{major}.{minor}.{patch + 1}"

    pr = gh_pr(pr_number)

    text = CHANGELOG.read_text(encoding="utf-8")
    _, _, carried = unreleased_span(text)
    section = compose_version_section(pr, new, dt.date.today().isoformat(), carried)

    write_version(new)
    insert_before_unreleased(section)
    print(f"{old} -> {new}   (PR #{pr_number})")
    return 0


def recorded_pr_numbers() -> set[int]:
    text = CHANGELOG.read_text(encoding="utf-8")
    return {
        int(number)
        for number in re.findall(r"^### Merged: \[#(\d+)\]", text, re.MULTILINE)
    }


def merged_prs() -> list[dict]:
    out = subprocess.run(
        ["gh", "pr", "list", "--state", "merged", "--limit", "500",
         "--json", "number,title,mergedAt"],
        capture_output=True, text=True, check=True,
    )
    return json.loads(out.stdout)


def cmd_record_missing(summary_path: str | None) -> int:
    """Bump the patch once and record every merged pull request still unrecorded.

    The per-merge workflow opens a PR that GITHUB_TOKEN cannot make CI-checkable,
    so those PRs used to pile up unmerged. This command is the accumulating
    replacement: it records all merges that have no section yet into a single
    section behind a single bump, and the workflow force-pushes that onto one
    long-lived `release/changelog` branch.

    The cutoff is the newest *recorded* merge, not a date. Everything merged
    before the last recorded section belongs to the pre-tooling gap (#8-#60) and
    is deliberately not resurrected; everything after it is in scope.
    """
    recorded = recorded_pr_numbers()
    prs = merged_prs()
    if not prs:
        print("::error::gh returned no merged pull requests", file=sys.stderr)
        return 1

    recorded_merges = [p for p in prs if p["number"] in recorded]
    if not recorded_merges:
        raise SystemExit(f"{CHANGELOG.name} records no merged pull request")
    cutoff = max(p["mergedAt"] for p in recorded_merges)

    missing = [
        p for p in prs
        if p["number"] not in recorded
        and p["mergedAt"] > cutoff
        and not p["title"].startswith("chore(release)")
    ]
    missing.sort(key=lambda p: (p["mergedAt"], p["number"]))

    if not missing:
        print("nothing to record")
        if summary_path:
            Path(summary_path).write_text(
                json.dumps({"version": read_version(), "count": 0, "prs": []}),
                encoding="utf-8",
            )
        return 0

    old = read_version()
    major, minor, patch = (int(part) for part in old.split("."))
    new = f"{major}.{minor}.{patch + 1}"

    details = [gh_pr(str(p["number"])) for p in missing]
    text = CHANGELOG.read_text(encoding="utf-8")
    _, _, carried = unreleased_span(text)
    section = compose_multi_section(details, new, dt.date.today().isoformat(), carried)

    write_version(new)
    insert_before_unreleased(section)

    numbers = [p["number"] for p in missing]
    if summary_path:
        Path(summary_path).write_text(
            json.dumps({"version": new, "count": len(numbers), "prs": numbers}),
            encoding="utf-8",
        )
    print(
        f"{old} -> {new}   ({len(numbers)} PRs: "
        + ", ".join(f"#{n}" for n in numbers)
        + ")"
    )
    return 0


def cmd_bump(part: str) -> int:
    old = read_version()
    major, minor, patch = (int(p) for p in old.split("."))
    new = {
        "major": f"{major + 1}.0.0",
        "minor": f"{major}.{minor + 1}.0",
        "patch": f"{major}.{minor}.{patch + 1}",
    }[part]
    write_version(new)
    today = dt.date.today().isoformat()
    print(f"{old} -> {new}   (today is {today})")
    print(
        f"next: add a `## [{new}] - {today}` section to {CHANGELOG.name}, "
        f"commit, push, then tag {new}"
    )
    return 0


SELFTEST_CASES = [
    (
        "dependabot upstream release notes",
        """Bumps [actions/setup-java](https://github.com/actions/setup-java) from 4 to 6.
<details>
<summary>Release notes</summary>
<ul>
<li>feat: expose cache-primary-key output (<a href="https://redirect.github.com/actions/setup-java/issues/597">#597</a>) by <a href="https://github.com/foo">@foo</a></li>
</ul>
</details>""",
        [],
    ),
    (
        "our issue link in a details block",
        "Advances [#110](https://github.com/caos-obliquo/tboi-recomp/issues/110).",
        [110],
    ),
    (
        "external markdown link must not leak its number",
        "[#597](https://github.com/actions/setup-java/issues/597) is upstream; this "
        "one is #12.",
        [12],
    ),
    (
        "bare reference keeps working",
        "Refs #185, #110.",
        [110, 185],
    ),
    (
        "raw issue URL with a comment fragment",
        "See https://github.com/caos-obliquo/tboi-recomp/issues/185#issuecomment-1",
        [185],
    ),
    (
        "html anchor into this repository",
        '<a href="https://github.com/caos-obliquo/tboi-recomp/pull/184">#184</a>',
        [184],
    ),
    (
        "external URL without an anchor",
        "Upstream: https://github.com/actions/setup-java/issues/597",
        [],
    ),
]


def cmd_selftest() -> int:
    """Check the issue-reference parser against bodies it has misread before."""
    failures = 0
    for name, body, expected in SELFTEST_CASES:
        actual = linked_issue_numbers(body)
        if actual != expected:
            failures += 1
            print(f"FAIL {name}: expected {expected}, got {actual}")
        else:
            print(f"ok   {name}")
    if failures:
        print(f"{failures} selftest case(s) failed", file=sys.stderr)
        return 1
    print(f"{len(SELFTEST_CASES)} selftest cases passed")
    return 0


def main(argv: list[str]) -> int:
    parser = argparse.ArgumentParser(description=__doc__.splitlines()[0])
    sub = parser.add_subparsers(dest="command", required=True)
    sub.add_parser("version")
    sub.add_parser("documented")
    sub.add_parser("selftest")
    body = sub.add_parser("body")
    body.add_argument("version")
    check = sub.add_parser("check")
    check.add_argument(
        "--expect",
        metavar="X.Y.Z",
        help="check this version instead of the one declared in CMakeLists.txt",
    )
    bump = sub.add_parser("bump")
    bump.add_argument("part", choices=["major", "minor", "patch"])
    bump_notes = sub.add_parser(
        "bump-notes",
        help="bump patch and write the changelog section from a merged PR",
    )
    bump_notes.add_argument("--pr", required=True, metavar="N",
                            help="merged pull request number")
    record_missing = sub.add_parser(
        "record-missing",
        help="bump patch once and record every merged PR that has no section",
    )
    record_missing.add_argument(
        "--summary",
        metavar="PATH",
        help="write {version,count,prs} JSON here for the workflow to read",
    )

    args = parser.parse_args(argv)

    if args.command == "version":
        print(read_version())
        return 0
    if args.command == "body":
        print(render_body(args.version), end="")
        return 0
    if args.command == "documented":
        latest = latest_documented()
        if latest is None:
            print(f"::error::{CHANGELOG.name} has no dated version section", file=sys.stderr)
            return 1
        print(latest)
        return 0
    if args.command == "selftest":
        return cmd_selftest()
    if args.command == "bump":
        return cmd_bump(args.part)
    if args.command == "bump-notes":
        return cmd_bump_notes(args.pr)
    if args.command == "record-missing":
        return cmd_record_missing(args.summary)
    if args.command == "check":
        version = args.expect or read_version()
        if args.expect is None and section_for(version) is None:
            print(
                f"::error::CMakeLists.txt is at {version} but {CHANGELOG.name} has no "
                f"`## [v{version}]` section, so the release notes would fall back to a "
                "bare commit list",
                file=sys.stderr,
            )
            return 1
        if section_for(version) is None:
            print(
                f"::error::{CHANGELOG.name} has no `## [v{version}]` section",
                file=sys.stderr,
            )
            return 1
        print(f"changelog ok for {version}")
        return 0
    return 2


if __name__ == "__main__":
    sys.exit(main(sys.argv[1:]))