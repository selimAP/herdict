#!/usr/bin/env bash
# For maintainers: regenerates the patch from an edited Herdr checkout, then the
# checksums, and prints the fingerprint to put in README.md and docs/INSTALL.md.
#
#   HERDR_FORK=path/to/herdr ./release.sh      (default: ./herdr-fork)
set -euo pipefail
cd "$(dirname "$0")"
fork=${HERDR_FORK:-herdr-fork}
[ -d "$fork/.git" ] || { echo "release.sh: no Herdr checkout at $fork" >&2; exit 1; }
. ./pins
new=(src/client/voice.rs src/client/shell/dictation.rs src/client/shell/dictation/tests.rs)
git -C "$fork" add -N "${new[@]}"
{
    echo "Herdict: unofficial voice dictation changes to Herdr $HERDR_TAG ($HERDR_COMMIT)."
    echo "Herdr is licensed under Apache-2.0. The files below were modified or added by"
    echo "Herdict, which is not affiliated with or endorsed by the Herdr project."
    echo
    git -C "$fork" diff
} > herdr-voice.patch
git -C "$fork" reset -q
if command -v sha256sum >/dev/null; then sum=(sha256sum); else sum=(shasum -a 256); fi
"${sum[@]}" herdr-voice herdr-voice.patch pins > SHA256SUMS
echo "Fingerprint: $("${sum[@]}" SHA256SUMS | cut -d' ' -f1)"
