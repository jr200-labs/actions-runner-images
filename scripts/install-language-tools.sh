#!/usr/bin/env bash
# Provision native language tools in the ARC base image.
set -euo pipefail

case "${1:?architecture required}" in
  amd64) node_arch=x64 ;;
  arm64) node_arch=arm64 ;;
  *) echo "Unsupported runner architecture: $1" >&2; exit 1 ;;
esac
node_version=${2:?Node version required}
pnpm_version=${3:?pnpm version required}
rust_version=${4:?Rust version required}
playwright_version=${5:?Playwright version required}
for version in "$node_version" "$pnpm_version" "$rust_version" "$playwright_version"; do
  [[ "$version" =~ ^[0-9]+\.[0-9]+\.[0-9]+$ ]] || { echo "Invalid tool version: $version" >&2; exit 1; }
done

root=${DESTDIR:-}
prefix="$root/usr/local"
node_cache="$root/opt/hostedtoolcache/node/$node_version/$node_arch"
browser_cache="$root/home/runner/.cache/ms-playwright"
toolchains="$root/opt/runner-toolchains"
work=$(mktemp -d)
trap 'rm -rf "$work"' EXIT
cd "$work"

download() {
  curl --fail --silent --show-error --location \
    --retry 5 --retry-delay 2 --retry-all-errors --retry-max-time 300 \
    --connect-timeout 10 --max-time 300 --output "$2" "$1"
}

# setup-node requires both the version/architecture directory and its marker.
archive="node-v$node_version-linux-$node_arch.tar.gz"
node_url="https://nodejs.org/dist/v$node_version"
download "$node_url/$archive" "$archive"
download "$node_url/SHASUMS256.txt" SHASUMS256.txt
awk -v archive="$archive" '$2 == archive { print }' SHASUMS256.txt | sha256sum -c -
install -d "$node_cache" "$prefix/bin" "$browser_cache"
tar -xzf "$archive" --strip-components=1 -C "$node_cache"
test "$("$node_cache/bin/node" --version)" = "v$node_version"
touch "$node_cache.complete"
for executable in node npm npx; do
  ln -s "../../../opt/hostedtoolcache/node/$node_version/$node_arch/bin/$executable" "$prefix/bin/$executable"
done

export PATH="$node_cache/bin:$PATH"
export npm_config_cache="$work/npm-cache"
npm install --global --prefix "$prefix" --no-audit --no-fund --allow-scripts=@pnpm/exe "@pnpm/exe@$pnpm_version"
test "$("$prefix/bin/pnpm" --version)" = "$pnpm_version"

npm install --prefix "$work/playwright" --no-audit --no-fund "playwright@$playwright_version"
export PLAYWRIGHT_BROWSERS_PATH="$browser_cache"
./playwright/node_modules/.bin/playwright install --only-shell chromium
node <<'NODE'
const { chromium } = require("./playwright/node_modules/playwright");
(async () => {
  const browser = await chromium.launch();
  await browser.close();
})().catch(error => {
  console.error(error);
  process.exitCode = 1;
});
NODE

export RUSTUP_HOME="$toolchains/rustup" CARGO_HOME="$toolchains/cargo"
download https://sh.rustup.rs rustup-init.sh
sh rustup-init.sh -y --profile minimal --default-toolchain "$rust_version" --no-modify-path \
  --component rustfmt --component clippy
"$CARGO_HOME/bin/rustc" --version
"$CARGO_HOME/bin/cargo" --version
