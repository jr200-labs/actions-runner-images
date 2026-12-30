# Changelog

## [0.3.11](https://github.com/jr200-labs/actions-runner-images/compare/v0.3.10...v0.3.11) (2026-12-30)


### Bug Fixes

* **image:** let the runner acquire the Bazel install lock ([#100](https://github.com/jr200-labs/actions-runner-images/issues/100)) ([59be53d](https://github.com/jr200-labs/actions-runner-images/commit/59be53d1a50e94f979dbaa20cff851804ee1257d))

## [0.3.10](https://github.com/jr200-labs/actions-runner-images/compare/v0.3.9...v0.3.10) (2026-12-30)


### Bug Fixes

* **deps:** update all non-major dependencies ([#90](https://github.com/jr200-labs/actions-runner-images/issues/90)) ([4bd6976](https://github.com/jr200-labs/actions-runner-images/commit/4bd69766cace634534d6c2cc550b1315ccd0fda2))
* **deps:** update ghcr.io/actions/actions-runner docker tag to v2.339.1 ([#91](https://github.com/jr200-labs/actions-runner-images/issues/91)) ([d745958](https://github.com/jr200-labs/actions-runner-images/commit/d745958d4152f1282d458256a7a7d69812c3309d))
* **deps:** update peter-evans/create-pull-request action to v8.1.5 ([#96](https://github.com/jr200-labs/actions-runner-images/issues/96)) ([675f31a](https://github.com/jr200-labs/actions-runner-images/commit/675f31a82cfe44801ebe63eeb95033d74930f80a))
* **deps:** update peter-evans/create-pull-request action to v8.1.5 ([#99](https://github.com/jr200-labs/actions-runner-images/issues/99)) ([a916355](https://github.com/jr200-labs/actions-runner-images/commit/a9163554083ac259cd94a790689f14568a8cbf2f))


### Build System

* preinstall Bazel in the ARC runner image ([#97](https://github.com/jr200-labs/actions-runner-images/issues/97)) ([c908fd2](https://github.com/jr200-labs/actions-runner-images/commit/c908fd258927ff5d5316790fbdef7462ac474915))

## [0.3.9](https://github.com/jr200-labs/actions-runner-images/compare/v0.3.8...v0.3.9) (2026-11-30)


### Bug Fixes

* make the user cache writable by the runner ([#87](https://github.com/jr200-labs/actions-runner-images/issues/87)) ([49f19a6](https://github.com/jr200-labs/actions-runner-images/commit/49f19a6c1b0c84c5674deff7e6e6a64ee5474845))

## [0.3.8](https://github.com/jr200-labs/actions-runner-images/compare/v0.3.7...v0.3.8) (2026-11-30)


### Features

* **ci:** preinstall language toolchains and Chromium in the base runner ([#82](https://github.com/jr200-labs/actions-runner-images/issues/82)) ([d46b02b](https://github.com/jr200-labs/actions-runner-images/commit/d46b02bdafeaf41d0f4d4598489148c88ab12515))


### Bug Fixes

* **deps:** update all non-major dependencies ([#79](https://github.com/jr200-labs/actions-runner-images/issues/79)) ([f87f7b5](https://github.com/jr200-labs/actions-runner-images/commit/f87f7b57861634d73d6c98e4467ef97ca1c9ccae))
* **deps:** update dependency jr200-labs/github-action-templates to shared-v0.1.114 ([#84](https://github.com/jr200-labs/actions-runner-images/issues/84)) ([c3c3c37](https://github.com/jr200-labs/actions-runner-images/commit/c3c3c373967ff03b3ac8d950720dcc8ef34a05fb))
* **deps:** update dependency jr200-labs/github-action-templates to shared-v0.1.96 ([#78](https://github.com/jr200-labs/actions-runner-images/issues/78)) ([af36e9e](https://github.com/jr200-labs/actions-runner-images/commit/af36e9e12886ed40fff41d662d3c44b87b5397da))
* **deps:** update dependency rust-lang/rust to v1.100.1 ([#85](https://github.com/jr200-labs/actions-runner-images/issues/85)) ([fc7cf06](https://github.com/jr200-labs/actions-runner-images/commit/fc7cf061a930e4e4100e6862b5bf016701a93ae3))
* **deps:** update docker/dockerfile docker tag to v1.29 ([#81](https://github.com/jr200-labs/actions-runner-images/issues/81)) ([65bbde8](https://github.com/jr200-labs/actions-runner-images/commit/65bbde8448965e8d113df2286e0ae6fdde31e887))
* **deps:** update github-actions ([#86](https://github.com/jr200-labs/actions-runner-images/issues/86)) ([e20ace8](https://github.com/jr200-labs/actions-runner-images/commit/e20ace861b0a85f146d8b843e84a0be25d362185))
* **deps:** update peter-evans/create-pull-request action to v8.1.2 ([#80](https://github.com/jr200-labs/actions-runner-images/issues/80)) ([4f34bf7](https://github.com/jr200-labs/actions-runner-images/commit/4f34bf7e53117a16a7da99973a488fb721f7db59))

## [0.3.7](https://github.com/jr200-labs/actions-runner-images/compare/v0.3.6...v0.3.7) (2026-11-08)


### Features

* **ci:** preinstall pinned CI tools in the runner image ([#76](https://github.com/jr200-labs/actions-runner-images/issues/76)) ([66d28bf](https://github.com/jr200-labs/actions-runner-images/commit/66d28bf074dee8ac105f1e206a280590f07688d4))


### Bug Fixes

* **deps:** update dependency jr200-labs/github-action-templates to shared-v0.1.93 ([#73](https://github.com/jr200-labs/actions-runner-images/issues/73)) ([918053b](https://github.com/jr200-labs/actions-runner-images/commit/918053b0440103170236a3128a5e3c4a45295557))
* **deps:** update dependency mikefarah/yq to v4.54.2 ([#75](https://github.com/jr200-labs/actions-runner-images/issues/75)) ([1c708d7](https://github.com/jr200-labs/actions-runner-images/commit/1c708d7b257cee35d1b74255194f93517aa41543))
* **deps:** update ghcr.io/actions/actions-runner docker tag to v2.338.2 ([#74](https://github.com/jr200-labs/actions-runner-images/issues/74)) ([2dc5e61](https://github.com/jr200-labs/actions-runner-images/commit/2dc5e6150f9c71bcb67e72f4eade91aa54f6f280))

## [0.3.6](https://github.com/jr200-labs/actions-runner-images/compare/v0.3.5...v0.3.6) (2026-10-24)


### Bug Fixes

* **deps:** update actions/create-github-app-token action to v3.3.0 ([#68](https://github.com/jr200-labs/actions-runner-images/issues/68)) ([02fa5ec](https://github.com/jr200-labs/actions-runner-images/commit/02fa5ec67c270c96a18cc2116545a20b8d6ea0da))
* **deps:** update dependency jr200-labs/github-action-templates to shared-v0.1.37 ([#60](https://github.com/jr200-labs/actions-runner-images/issues/60)) ([e550015](https://github.com/jr200-labs/actions-runner-images/commit/e5500152ec3a5969a0503750b96de17a8dd71b82))
* **deps:** update dependency jr200-labs/github-action-templates to shared-v0.1.38 ([#62](https://github.com/jr200-labs/actions-runner-images/issues/62)) ([98e326e](https://github.com/jr200-labs/actions-runner-images/commit/98e326ea1df9837cc66aff35e1b386c5136dd725))
* **deps:** update dependency jr200-labs/github-action-templates to shared-v0.1.39 ([#65](https://github.com/jr200-labs/actions-runner-images/issues/65)) ([306d5b7](https://github.com/jr200-labs/actions-runner-images/commit/306d5b772ab1a32379b833c9bd60f3d6778d71c1))
* **deps:** update dependency jr200-labs/github-action-templates to shared-v0.1.74 ([#66](https://github.com/jr200-labs/actions-runner-images/issues/66)) ([bf1ac1f](https://github.com/jr200-labs/actions-runner-images/commit/bf1ac1f9324d3314551061123a2005f55d3f5d87))
* **deps:** update dependency mikefarah/yq to v4.54.1 ([#63](https://github.com/jr200-labs/actions-runner-images/issues/63)) ([341d4cd](https://github.com/jr200-labs/actions-runner-images/commit/341d4cd6ff74eb714a14e3946948a4a4114a339d))
* **deps:** update docker base images ([#64](https://github.com/jr200-labs/actions-runner-images/issues/64)) ([fd1fdfd](https://github.com/jr200-labs/actions-runner-images/commit/fd1fdfdd3ae125eed18741f9dc77ea7073bbaa80))
* **deps:** update docker base images ([#67](https://github.com/jr200-labs/actions-runner-images/issues/67)) ([f9a4e0b](https://github.com/jr200-labs/actions-runner-images/commit/f9a4e0bea4cb8dfa0e0e9247dde452c1934c0e10))

## [0.3.5](https://github.com/jr200-labs/actions-runner-images/compare/v0.3.4...v0.3.5) (2026-08-11)


### Features

* **deps:** update github-actions to v7 ([#40](https://github.com/jr200-labs/actions-runner-images/issues/40)) ([0ac6843](https://github.com/jr200-labs/actions-runner-images/commit/0ac684331b524daa0dc9ea20a3fd33f80d791fee))


### Bug Fixes

* configure simple releases ([#58](https://github.com/jr200-labs/actions-runner-images/issues/58)) ([2c20da6](https://github.com/jr200-labs/actions-runner-images/commit/2c20da6dc36c8fb0c046a072ec15ae33cfe50fa4))
* **deps:** update actions/create-github-app-token action to v3.2.0 ([#33](https://github.com/jr200-labs/actions-runner-images/issues/33)) ([419a355](https://github.com/jr200-labs/actions-runner-images/commit/419a355e59eebba06c7667b9ffb0bccc0fba6daa))
* **deps:** update all non-major dependencies to shared-v0.1.8 ([#37](https://github.com/jr200-labs/actions-runner-images/issues/37)) ([9d68aba](https://github.com/jr200-labs/actions-runner-images/commit/9d68aba48bef243e2ff3f6ab06c862ec96fe3958))
* **deps:** update all non-major dependencies to shared-v0.1.9 ([#38](https://github.com/jr200-labs/actions-runner-images/issues/38)) ([5437747](https://github.com/jr200-labs/actions-runner-images/commit/54377478b6899a63058b71863b88eb5a3d2288eb))
* **deps:** update all non-major dependencies to v4.53.3 ([#36](https://github.com/jr200-labs/actions-runner-images/issues/36)) ([60d0a97](https://github.com/jr200-labs/actions-runner-images/commit/60d0a972b800bff255493e6e9a4c771469456d86))
* **deps:** update dependency jr200-labs/github-action-templates to shared-v0.1.19 ([#46](https://github.com/jr200-labs/actions-runner-images/issues/46)) ([27ddd93](https://github.com/jr200-labs/actions-runner-images/commit/27ddd93020c3dc44e9efb474a9369664797a6331))
* **deps:** update dependency jr200-labs/github-action-templates to shared-v0.1.20 ([#47](https://github.com/jr200-labs/actions-runner-images/issues/47)) ([f787177](https://github.com/jr200-labs/actions-runner-images/commit/f787177a09b1bdc1a1a1b25a7d2e6a31bbaa963b))
* **deps:** update dependency jr200-labs/github-action-templates to shared-v0.1.21 ([#48](https://github.com/jr200-labs/actions-runner-images/issues/48)) ([a261767](https://github.com/jr200-labs/actions-runner-images/commit/a261767a062bccd41ff1438a3a68560d0df0819f))
* **deps:** update dependency jr200-labs/github-action-templates to shared-v0.1.23 ([#49](https://github.com/jr200-labs/actions-runner-images/issues/49)) ([920efbb](https://github.com/jr200-labs/actions-runner-images/commit/920efbbd0fd30e8450def7201a20b19405860e6b))
* **deps:** update dependency jr200-labs/github-action-templates to shared-v0.1.27 ([#50](https://github.com/jr200-labs/actions-runner-images/issues/50)) ([ef8a1fb](https://github.com/jr200-labs/actions-runner-images/commit/ef8a1fb8c77ba08681d35287f8f34c6827ade5c8))
* **deps:** update dependency jr200-labs/github-action-templates to shared-v0.1.29 ([#51](https://github.com/jr200-labs/actions-runner-images/issues/51)) ([99937a3](https://github.com/jr200-labs/actions-runner-images/commit/99937a344004b0080d5a189fe25c1c11883066f6))
* **deps:** update dependency jr200-labs/github-action-templates to shared-v0.1.30 ([#52](https://github.com/jr200-labs/actions-runner-images/issues/52)) ([ad5fa15](https://github.com/jr200-labs/actions-runner-images/commit/ad5fa158bf50858ae3891099401ffb4be0a8f6dc))
* **deps:** update dependency jr200-labs/github-action-templates to shared-v0.1.31 ([#53](https://github.com/jr200-labs/actions-runner-images/issues/53)) ([a4b2454](https://github.com/jr200-labs/actions-runner-images/commit/a4b245493c477e42b21f05250f7c23bededd4c15))
* **deps:** update dependency jr200-labs/github-action-templates to shared-v0.1.35 ([#54](https://github.com/jr200-labs/actions-runner-images/issues/54)) ([0a58fd8](https://github.com/jr200-labs/actions-runner-images/commit/0a58fd8814cf46b35d334f49030a9645f439040a))
* **deps:** update dependency jr200-labs/github-action-templates to shared-v0.1.36 ([#56](https://github.com/jr200-labs/actions-runner-images/issues/56)) ([cdd486a](https://github.com/jr200-labs/actions-runner-images/commit/cdd486a063aa621693704895bce55e50ab94ef71))
* **deps:** update docker base images to v1.25 ([#39](https://github.com/jr200-labs/actions-runner-images/issues/39)) ([e1fe5e3](https://github.com/jr200-labs/actions-runner-images/commit/e1fe5e34aa5019d4728da53eb8cf61e1bc26d42b))
* **deps:** update docker/dockerfile docker tag to v1.24 ([#34](https://github.com/jr200-labs/actions-runner-images/issues/34)) ([082a21d](https://github.com/jr200-labs/actions-runner-images/commit/082a21d8cddee42d409fe4c14fa47e2b75077121))
* **deps:** update docker/dockerfile docker tag to v1.26 ([#55](https://github.com/jr200-labs/actions-runner-images/issues/55)) ([77f6aa9](https://github.com/jr200-labs/actions-runner-images/commit/77f6aa94a60fc71cd3b13ecee49598a2c865a2af))
* **deps:** update shared workflow ref ([#41](https://github.com/jr200-labs/actions-runner-images/issues/41)) ([fd00ed2](https://github.com/jr200-labs/actions-runner-images/commit/fd00ed2796a26a26205e870f0c8d6cb07b30f951))
* **deps:** update shared workflow ref ([#42](https://github.com/jr200-labs/actions-runner-images/issues/42)) ([2f7f06b](https://github.com/jr200-labs/actions-runner-images/commit/2f7f06b3d33e3bafceac3baf163d695aa4e941c8))
* **deps:** update shared workflow ref ([#43](https://github.com/jr200-labs/actions-runner-images/issues/43)) ([3f2ca0c](https://github.com/jr200-labs/actions-runner-images/commit/3f2ca0cc835399bca0f2ea997322123625861560))
* **deps:** update shared workflow ref ([#44](https://github.com/jr200-labs/actions-runner-images/issues/44)) ([d4aa262](https://github.com/jr200-labs/actions-runner-images/commit/d4aa2622686139897eb2563e74541d7e3ca9f0a8))
* **deps:** update shared workflow ref ([#45](https://github.com/jr200-labs/actions-runner-images/issues/45)) ([0000a1a](https://github.com/jr200-labs/actions-runner-images/commit/0000a1ae1a1e9827f0e2fa7d74dc2b398efaf523))
* update GitHub Actions runner ([#57](https://github.com/jr200-labs/actions-runner-images/issues/57)) ([ea002cf](https://github.com/jr200-labs/actions-runner-images/commit/ea002cf6e3b9851c577927625a281626a9467130))

## [0.3.4](https://github.com/jr200-labs/actions-runner-images/compare/v0.3.3...v0.3.4) (2026-05-05)


### Features

* **deps:** update actions/checkout action to v6 ([#29](https://github.com/jr200-labs/actions-runner-images/issues/29)) ([340bbbb](https://github.com/jr200-labs/actions-runner-images/commit/340bbbb06b14e9b34790036273f4cc37538e0e4b))
* pass build-contexts down to docker build job ([#31](https://github.com/jr200-labs/actions-runner-images/issues/31)) ([289567c](https://github.com/jr200-labs/actions-runner-images/commit/289567cb6b3653c2dc17468acab144ef345ac6cc))


### Bug Fixes

* resync canonical workflows for build_secrets passthrough (JRL-39) ([#28](https://github.com/jr200-labs/actions-runner-images/issues/28)) ([829793a](https://github.com/jr200-labs/actions-runner-images/commit/829793ac27ca7077408dd0a5437e811e4fb26000))
* resync canonical workflows for context passthrough (JRL-39) ([#26](https://github.com/jr200-labs/actions-runner-images/issues/26)) ([94ca93a](https://github.com/jr200-labs/actions-runner-images/commit/94ca93a8284374f8d792680bc4d48ed82cc9a45a))

## [0.3.3](https://github.com/jr200-labs/actions-runner-images/compare/v0.3.2...v0.3.3) (2026-04-29)


### Bug Fixes

* **base:** install yq for canonical multi-image caller (JRL-39) ([#23](https://github.com/jr200-labs/actions-runner-images/issues/23)) ([b55bdc7](https://github.com/jr200-labs/actions-runner-images/commit/b55bdc76d900d9f54c1f64056d509a60bf8f00b9))
* resync canonical workflows for yq-step drop (JRL-39) ([#25](https://github.com/jr200-labs/actions-runner-images/issues/25)) ([93ac020](https://github.com/jr200-labs/actions-runner-images/commit/93ac0204d1ce6745dcd2f453c2738b892712b9ce))

## [0.3.2](https://github.com/jr200-labs/actions-runner-images/compare/v0.3.1...v0.3.2) (2026-04-29)


### Features

* migrate to canonical multi-image build caller (JRL-39) ([#20](https://github.com/jr200-labs/actions-runner-images/issues/20)) ([e5c445b](https://github.com/jr200-labs/actions-runner-images/commit/e5c445b37161e543fae5e2c39614e6b66655a8b2))


### Bug Fixes

* resync canonical workflows for yq tag fix (JRL-39) ([#22](https://github.com/jr200-labs/actions-runner-images/issues/22)) ([2439ab1](https://github.com/jr200-labs/actions-runner-images/commit/2439ab1a51a680e8dd9b026af86ad8c10982d8ad))

## [0.3.1](https://github.com/jr200-labs/actions-runner-images/compare/v0.3.0...v0.3.1) (2026-04-29)


### Bug Fixes

* **base:** install gettext-base for cosign-installer@v4 (JRL-38) ([#16](https://github.com/jr200-labs/actions-runner-images/issues/16)) ([b68ee46](https://github.com/jr200-labs/actions-runner-images/commit/b68ee467e37f4696212d7f08b054f08339881c0f))
* **release:** set release-type=simple in release-please-config ([#17](https://github.com/jr200-labs/actions-runner-images/issues/17)) ([0cd3ce3](https://github.com/jr200-labs/actions-runner-images/commit/0cd3ce310f472b1974e62e70a85067d183ffff88))

## [0.3.0](https://github.com/jr200-labs/actions-runner-images/compare/v0.2.0...v0.3.0) (2026-04-24)


### Features

* **base:** install gh CLI + jq in runner image ([#8](https://github.com/jr200-labs/actions-runner-images/issues/8)) ([f0669d0](https://github.com/jr200-labs/actions-runner-images/commit/f0669d0d8db5d5f800c412598b1d2f911effae9e))

## [0.2.0](https://github.com/jr200-labs/actions-runner-images/compare/v0.1.0...v0.2.0) (2026-04-24)


### Features

* **base:** add playwright chromium system deps ([5ebd11d](https://github.com/jr200-labs/actions-runner-images/commit/5ebd11d296b64aedfb1249f6f547a65e8ad919fa))
* **base:** add playwright chromium system deps ([2da8d85](https://github.com/jr200-labs/actions-runner-images/commit/2da8d85ef8284b349024489e139db71bf566d816))

## 0.1.0 (2026-04-24)


### Features

* scaffold actions-runner-images repo (WG-103) ([7968e22](https://github.com/jr200-labs/actions-runner-images/commit/7968e2274f55b6255394549fb149f35b40a186b0))
* scaffold actions-runner-images repo (WG-103) ([9df8256](https://github.com/jr200-labs/actions-runner-images/commit/9df825660dccda1c03c1231d8ffc255bc8f86733))


### Miscellaneous Chores

* pin initial release to v0.1.0 ([36765c7](https://github.com/jr200-labs/actions-runner-images/commit/36765c71dab2ae1712ecd8a12ef594ac39a0e736))
