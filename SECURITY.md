# Security policy

## Reporting a vulnerability

Please do not open a public issue for a security problem. Use GitHub's private
vulnerability reporting:

<https://github.com/caos-obliquo/tboi-recomp/security/advisories/new>

Include the affected version or commit, a short description, reproduction
steps and any relevant logs. Do not attach game binaries, Steam tokens, save
files containing personal data, or other sensitive material.

This is a community project maintained on a best-effort basis. Reports are
reviewed as time allows, and fixes are released through normal GitHub releases.

## Scope

Relevant areas include:

- the Android application and its JNI/native platform layer;
- build, install and synchronization scripts;
- data handling in the Steam Cloud token flow;
- repository configuration and release artifacts.

The upstream game, Steam client and third-party projects are outside this
project's security scope. Please report issues in those projects to their
respective maintainers.

## Handling sensitive information

- Never commit Steam tokens, account identifiers, save files or personal logs.
- The Android app stores its Steam token only in app-private storage.
- Issues and pull requests should use sanitized excerpts and synthetic paths.
- Suspected token exposure should be treated as compromised: revoke/regenerate
  the token and remove it from the affected device or service.

## Supported versions

Security fixes are provided for the latest published release. Older debug APKs
are not separately maintained.
