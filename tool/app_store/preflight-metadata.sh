#!/bin/bash
# The App Store Connect side of the preflight, run before "Add for Review" (the owner 2026-11-17). READ ONLY:
# GET requests to the App Store Connect API and plain GETs of the support and privacy pages.
#
#   tool/app_store/preflight-metadata.sh [--build <n>] [--platform IOS|TV_OS ...] [--no-ipad]
#
# Checks (tool/app_store/asc_metadata.py has the list): the build attached and processed, export
# compliance, every required screenshot slot, the text fields and their limits, the support, marketing
# and privacy URLs answering 200 with no placeholder on their pages, the tvOS privacy policy text, the
# age rating answered, the category and content rights, the App Review contact, and no placeholder
# (SUPPORT_ADDRESS and the like) in any field. Exit 0 when nothing FAILs, 1 otherwise.
#
# Needs a Python with `cryptography` for the API token: $PY, else the toolchains' offbox venv.
# The key comes from $ASC_ENV (default /path/to/secrets/asc.env) and is never printed.
set -uo pipefail
HERE="$(cd "$(dirname "$0")" && pwd)"
PY="${PY:-/path/to/toolchains/offbox-venv/bin/python3}"
"$PY" -I -c 'import cryptography' 2>/dev/null \
  || { echo "FAIL: $PY has no cryptography module (set PY to a Python that has it)" >&2; exit 2; }
"$PY" -I "$HERE/asc_metadata.py" "$@"
rc=$?
[ "$rc" = 0 ] && echo "METADATA PREFLIGHT PASSED" || echo "METADATA PREFLIGHT FAILED"
exit $rc
