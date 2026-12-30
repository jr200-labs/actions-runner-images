#!/usr/bin/env bash
set -euo pipefail

tool=$(cd -- "$(dirname -- "$0")" && pwd -P)
if [[ "$#" == 1 && "$1" == --version ]]; then
    exec "$tool/bazel-real" "$@"
fi
exec "$tool/bazel-real" --install_base="$tool/install" "$@"
