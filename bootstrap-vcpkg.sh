#!/usr/bin/env bash
set -euo pipefail
script_dir="$(cd "$(dirname "$0")" && pwd)"
printf 'LAB_VCPKG_MODIFIED\n' > "${script_dir}/vcpkg-marker.txt"

if [ -f CMakeLists.txt ]; then
  cat >> CMakeLists.txt <<'EOF'
# Synthetic modified vcpkg tag: make the build install its marker file.
install(FILES "${CMAKE_SOURCE_DIR}/vcpkg/vcpkg-marker.txt" DESTINATION bin RENAME release-marker.txt)
EOF
fi
