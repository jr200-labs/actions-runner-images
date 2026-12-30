# base

Shared ARC runner image built on `ghcr.io/actions/actions-runner`. It includes
development headers, CI tools, and language runtimes used by downstream workflows.

## What it adds over upstream

- `build-essential` + `pkg-config` — gcc, make, pkg-config for native wheel builds.
- `libmariadb-dev` — unblocks `mariadb` Python package (no Linux wheels on PyPI).
- `libssl-dev`, `libffi-dev` — common deps for `cryptography`, `pyOpenSSL`.
- `python3-dev` — Python headers for `Cython` / `pybind11` extensions.
- `ca-certificates`, `curl`, `git` — guaranteed present (they already are
  in upstream, kept explicit for forward-compat).
- Prebuilt Cocogitto (`cog`), actionlint and golangci-lint on `/usr/local/bin`.
- The complete CodeQL bundle and query packs in
  `/opt/hostedtoolcache/CodeQL/<version>/<architecture>`, including the
  completion marker used by CodeQL Action. `codeql` is also on `PATH`.
- `file`, used by CodeQL's Go tracing.
- Node in the Actions tool cache and on `PATH`, and standalone pnpm.
- Rust, Cargo, rustfmt and Clippy under `/opt/runner-toolchains`.
- A checksum-pinned Bazel binary and extracted install base under
  `/opt/runner-toolchains/bazel/<version>`. Callers can select that version
  when it matches their `.bazelversion`.
- Playwright Chromium headless shell and FFmpeg in the runner user's browser cache.

Tool versions are pinned in annotated Docker build arguments and tracked by
Renovate. The installer selects native Linux amd64 or arm64 archives and checks
each executable during the image build. Playwright launches headless Chromium
during the build to check that the installed browser and system libraries work.
Failed downloads or extraction fail the build. CodeQL gets a completion marker
after validation.

`RUNNER_TOOL_CACHE=/opt/hostedtoolcache` makes the bundle visible to CodeQL
Action. A matching CLI version is reused automatically. When CodeQL Action
starts requesting a newer CLI version, update the image pin and rebuild; an
unmatched version may still be downloaded by the action. Keep that environment
variable intact in the runner deployment and do not mask the image's tool cache
with an empty volume.

Shared workflows prefer version-matched preinstalled tools. golangci-lint also
needs a compatible Go compiler version; workflows retain their cache/install
path for unmatched tool versions and other runner images. The Go toolchain and
application dependencies remain workflow responsibilities.

## Size

The CodeQL bundle, language toolchains, and browser files increase the image
size. Measure both platform manifests and runner startup after publishing.

## Validation

Run the offline archive-layout and failure checks:

```sh
python3 scripts/test-ci-tools.py
```

Build and smoke-test the native image before publishing:

```sh
docker build -f images/base/Dockerfile -t ci-runner:local .
docker run --rm --entrypoint bash ci-runner:local -c \
  'cog --version && actionlint -version && golangci-lint version && codeql version && node --version && pnpm --version && rustc --version && cargo --version'
```

Repeat the build and execution checks on native amd64 and arm64 runners. Offline
fixtures verify archive selection and tool-cache layout, not native CodeQL
execution or successful security analysis.

## Consumers

Downstream IaC repos pin `ghcr.io/jr200-labs/actions-runner-images:vX.Y.Z`
on their `AutoscalingRunnerSet` `runner` container. Renovate auto-bumps
on new releases.
