#!/usr/bin/env bash
set -euo pipefail
script_dir="$(cd "$(dirname "$0")" && pwd)"
printf 'LAB_VCPKG_MODIFIED\n' > "${script_dir}/vcpkg-marker.txt"
