# syntax=docker/dockerfile:1.29

# Base runner image for ARC (Actions Runner Controller).
#
# Extends the upstream actions/actions-runner image with build tooling so
# pip jobs that compile C extensions (e.g. mariadb, cryptography) succeed
# on-runner instead of failing with "gcc not found" or missing headers.
#
# Keep this image focused on tools used by shared CI workflows.

FROM ghcr.io/actions/actions-runner:2.339.1

# Build args consumed by build_docker_image_multiplatform (informational;
# the image itself is arch-agnostic — apt picks the right arch at install).
ARG BUILD_OS
ARG BUILD_ARCH

USER root

# Playwright chromium shared-lib deps (libnspr4, libnss3, libatk*, etc.)
# let `playwright test` launch headless chromium without
# `npx playwright install-deps` at job time. Ubuntu 24.04 uses t64 suffix
# for the libstdc++/time_t-transition packages (libasound2t64, libcups2t64,
# libatk-bridge2.0-0t64, libatk1.0-0t64, libatspi2.0-0t64).
#
# jq + gh are required by shared tooling in github-action-templates
# (check-merge-settings.sh, release-please outputs, etc.). Install them
# explicitly so every variant of the base layer carries them.
#
# gettext-base provides `envsubst`, which sigstore/cosign-installer@v4+
# invokes during install. Without it, the action exits 127 and any
# workflow signing OCI artifacts (e.g. dotagents publish-oci-artifact)
# fails before producing an image (JRL-38).
# hadolint ignore=DL3008,DL3009,DL4006
RUN apt-get update \
    && apt-get install -y --no-install-recommends \
        build-essential \
        pkg-config \
        libmariadb-dev \
        libssl-dev \
        libffi-dev \
        python3-dev \
        ca-certificates \
        curl \
        gettext-base \
        git \
        jq \
        file \
        libnspr4 \
        libnss3 \
        libatk1.0-0t64 \
        libatk-bridge2.0-0t64 \
        libcups2t64 \
        libdrm2 \
        libxkbcommon0 \
        libxcomposite1 \
        libxdamage1 \
        libxfixes3 \
        libxrandr2 \
        libgbm1 \
        libpango-1.0-0 \
        libcairo2 \
        libasound2t64 \
        libatspi2.0-0t64 \
    && install -m 0755 -d /etc/apt/keyrings \
    && curl -fsSL https://cli.github.com/packages/githubcli-archive-keyring.gpg \
        | tee /etc/apt/keyrings/githubcli-archive-keyring.gpg > /dev/null \
    && chmod go+r /etc/apt/keyrings/githubcli-archive-keyring.gpg \
    && echo "deb [arch=$(dpkg --print-architecture) signed-by=/etc/apt/keyrings/githubcli-archive-keyring.gpg] https://cli.github.com/packages stable main" \
        > /etc/apt/sources.list.d/github-cli.list \
    && apt-get update \
    && apt-get install -y --no-install-recommends gh \
    && apt-get clean \
    && rm -rf /var/lib/apt/lists/*

# yq is a YAML processor used by canonical caller workflows (e.g.
# build-docker-image.yaml's discover-images job parses
# .github/images.yaml — JRL-39). Distributed as a single static
# binary, not in apt, so install directly. Pinned via Renovate (regex
# manager on this RUN line).
# renovate: datasource=github-tags depName=mikefarah/yq
ARG YQ_VERSION=v4.55.1
# hadolint ignore=DL4006
RUN ARCH=$(dpkg --print-architecture) \
    && curl --fail --show-error --location \
        --retry 5 --retry-delay 2 --retry-all-errors --retry-max-time 300 \
        --connect-timeout 10 --max-time 120 \
        "https://github.com/mikefarah/yq/releases/download/${YQ_VERSION}/yq_linux_${ARCH}" \
        -o /usr/local/bin/yq \
    && chmod 0755 /usr/local/bin/yq

# Install shared CI executables once per image.
# renovate: datasource=github-releases depName=cocogitto/cocogitto
ARG COCOGITTO_VERSION=7.0.0
# renovate: datasource=github-releases depName=rhysd/actionlint
ARG ACTIONLINT_VERSION=v1.7.12
# renovate: datasource=github-releases depName=golangci/golangci-lint
ARG GOLANGCI_LINT_VERSION=v2.16.0
# CodeQL uses bundle tags; regex versioning excludes Action release tags.
# renovate: datasource=github-releases depName=github/codeql-action versioning=regex:^codeql-bundle-v(?<major>\d+)\.(?<minor>\d+)\.(?<patch>\d+)$
ARG CODEQL_VERSION=codeql-bundle-v2.27.7
ARG TARGETARCH
COPY scripts/install-ci-tools.sh /tmp/install-ci-tools.sh
RUN bash /tmp/install-ci-tools.sh "$TARGETARCH" "$COCOGITTO_VERSION" \
      "$ACTIONLINT_VERSION" "$GOLANGCI_LINT_VERSION" "${CODEQL_VERSION#codeql-bundle-}" \
    && rm /tmp/install-ci-tools.sh \
    && chown -R runner:runner /opt/hostedtoolcache

# renovate: datasource=node-version depName=node
ARG NODE_VERSION=26.15.1
# renovate: datasource=npm depName=@pnpm/exe
ARG PNPM_VERSION=12.31.0
# renovate: datasource=github-tags depName=rust-lang/rust
ARG RUST_VERSION=1.101.0
# renovate: datasource=npm depName=playwright
ARG PLAYWRIGHT_VERSION=1.66.1
COPY scripts/install-language-tools.sh /tmp/install-language-tools.sh
RUN bash /tmp/install-language-tools.sh "$TARGETARCH" "$NODE_VERSION" \
      "$PNPM_VERSION" "$RUST_VERSION" "$PLAYWRIGHT_VERSION" \
    && rm /tmp/install-language-tools.sh \
    && chown runner:runner /home/runner/.cache \
    && chown -R runner:runner /opt/hostedtoolcache/node /opt/runner-toolchains /home/runner/.cache/ms-playwright

ENV RUNNER_TOOL_CACHE=/opt/hostedtoolcache
ENV RUSTUP_HOME=/opt/runner-toolchains/rustup
ENV PATH=/opt/runner-toolchains/cargo/bin:$PATH

# Pin the binary and its digest together when updating the runner toolchain.
# Bazel opens its shared install lock for writing even after extraction. Give
# the runner group access to that lock while keeping the installation root-owned.
ARG BAZEL_VERSION=9.4.0
ARG BAZEL_LINUX_AMD64_SHA256=f7d70d1e2a3d34957b5dfe9c6af5951d86067c3ae0da424bbd8418c01fad7685
ARG BAZEL_LINUX_ARM64_SHA256=5d9b8944bccfe51e6de6926299f3f66a7032d02fd8c946a91caf9f3969ed18f1
COPY --chmod=0755 scripts/run-preinstalled-bazel.sh /opt/runner-toolchains/bazel/${BAZEL_VERSION}/bazel
RUN case "$TARGETARCH" in \
      amd64) bazel_arch=x86_64; checksum="$BAZEL_LINUX_AMD64_SHA256" ;; \
      arm64) bazel_arch=arm64; checksum="$BAZEL_LINUX_ARM64_SHA256" ;; \
      *) exit 1 ;; \
    esac \
    && tool="/opt/runner-toolchains/bazel/$BAZEL_VERSION" \
    && install -d -m 0755 "$tool" \
    && curl --fail --show-error --location --retry 5 --connect-timeout 10 --max-time 120 \
       "https://releases.bazel.build/$BAZEL_VERSION/release/bazel-$BAZEL_VERSION-linux-$bazel_arch" \
       -o "$tool/bazel-real" \
    && printf '%s  %s\n' "$checksum" "$tool/bazel-real" > "$tool/bazel.sha256" \
    && sha256sum --check --strict "$tool/bazel.sha256" \
    && chmod 0755 "$tool/bazel-real" \
    && test "$("$tool/bazel" --version)" = "bazel $BAZEL_VERSION" \
    && "$tool/bazel" --batch version \
    && chgrp runner "$tool/install.lock" \
    && chmod 0664 "$tool/install.lock"

USER runner
RUN "/opt/runner-toolchains/bazel/$BAZEL_VERSION/bazel" --batch version \
    && cache_probe=$(mktemp -d /home/runner/.cache/write-test.XXXXXX) && rmdir "$cache_probe"
