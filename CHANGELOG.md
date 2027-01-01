# Changelog

## [1.6.11](https://github.com/alrayyes/hush-hush-action/compare/v1.6.10...v1.6.11) (2027-01-01)


### Bug Fixes

* **ci:** merge Dependabot pull requests with RELEASE_TOKEN ([#142](https://github.com/alrayyes/hush-hush-action/issues/142)) ([cd97244](https://github.com/alrayyes/hush-hush-action/commit/cd97244215ff7df11326331443c4ea0caa571d4c))

## [1.6.10](https://github.com/alrayyes/hush-hush-action/compare/v1.6.9...v1.6.10) (2026-12-06)


### Bug Fixes

* **ci:** name the Pages artifact per attempt so a re-run can deploy ([#125](https://github.com/alrayyes/hush-hush-action/issues/125)) ([2098b50](https://github.com/alrayyes/hush-hush-action/commit/2098b501b9a808ca134c45bbd9484d9e0bba9895))

## [1.6.9](https://github.com/alrayyes/hush-hush-action/compare/v1.6.8...v1.6.9) (2026-12-01)


### Bug Fixes

* let tests/coverage.sh measure something ([#104](https://github.com/alrayyes/hush-hush-action/issues/104)) ([3b4efe7](https://github.com/alrayyes/hush-hush-action/commit/3b4efe7a0048a035bd114e70f96f339db4455448))

## [1.6.8](https://github.com/alrayyes/hush-hush-action/compare/v1.6.7...v1.6.8) (2026-12-01)


### Bug Fixes

* retry a release download answered with HTTP 618 ([#99](https://github.com/alrayyes/hush-hush-action/issues/99)) ([b04a83c](https://github.com/alrayyes/hush-hush-action/commit/b04a83cbb85ab562b001a1bb629d10db5e4507e8))

## [1.6.7](https://github.com/alrayyes/hush-hush-action/compare/v1.6.6...v1.6.7) (2026-11-30)


### Bug Fixes

* **ci:** pin the Vale style packages ([#94](https://github.com/alrayyes/hush-hush-action/issues/94)) ([f7e3650](https://github.com/alrayyes/hush-hush-action/commit/f7e365091bdf450c708ea6c67acd840d0ec11959)), closes [#93](https://github.com/alrayyes/hush-hush-action/issues/93)

## [1.6.6](https://github.com/alrayyes/hush-hush-action/compare/v1.6.5...v1.6.6) (2026-11-11)


### Bug Fixes

* fail early when cli-version predates --consumer-token ([#86](https://github.com/alrayyes/hush-hush-action/issues/86)) ([e31018a](https://github.com/alrayyes/hush-hush-action/commit/e31018aa81317696800a110537b27970587fa7ba)), closes [#85](https://github.com/alrayyes/hush-hush-action/issues/85)

## [1.6.5](https://github.com/alrayyes/hush-hush-action/compare/v1.6.4...v1.6.5) (2026-11-11)


### Bug Fixes

* anchor the 5xx retry match and re-wrap the input description ([#77](https://github.com/alrayyes/hush-hush-action/issues/77)) ([eb89317](https://github.com/alrayyes/hush-hush-action/commit/eb893177d5856d37381fb79e0c55d73539cb9d73))

## [1.6.4](https://github.com/alrayyes/hush-hush-action/compare/v1.6.3...v1.6.4) (2026-11-11)


### Bug Fixes

* retry HTTP 5xx answers from the hush-hush server ([#75](https://github.com/alrayyes/hush-hush-action/issues/75)) ([d783184](https://github.com/alrayyes/hush-hush-action/commit/d7831840777d6fba4644db80d113255f147be4e5)), closes [#74](https://github.com/alrayyes/hush-hush-action/issues/74)

## [1.6.3](https://github.com/alrayyes/hush-hush-action/compare/v1.6.2...v1.6.3) (2026-11-08)


### Bug Fixes

* cap the direct download near a minute so the fallback runs ([#71](https://github.com/alrayyes/hush-hush-action/issues/71)) ([819820f](https://github.com/alrayyes/hush-hush-action/commit/819820f162f8d272bf46d10a0dbd79d191d383e0))

## [1.6.2](https://github.com/alrayyes/hush-hush-action/compare/v1.6.1...v1.6.2) (2026-11-08)


### Bug Fixes

* never send GITHUB_TOKEN to api.github.com ([#68](https://github.com/alrayyes/hush-hush-action/issues/68)) ([c018b06](https://github.com/alrayyes/hush-hush-action/commit/c018b063f73d9ef75337cf40c22297ea041f7689)), closes [#67](https://github.com/alrayyes/hush-hush-action/issues/67)

## [1.6.1](https://github.com/alrayyes/hush-hush-action/compare/v1.6.0...v1.6.1) (2026-11-08)


### Bug Fixes

* retry the CLI download and fall back to the release API ([#65](https://github.com/alrayyes/hush-hush-action/issues/65)) ([6ead371](https://github.com/alrayyes/hush-hush-action/commit/6ead371f1bdb83ebf2bde61270d5130c3641b674))

## [1.6.0](https://github.com/alrayyes/hush-hush-action/compare/v1.5.2...v1.6.0) (2026-10-26)


### Features

* retry the fetch on a timeout or connection error ([#62](https://github.com/alrayyes/hush-hush-action/issues/62)) ([370476f](https://github.com/alrayyes/hush-hush-action/commit/370476f8364cc8c865d9c44c15a8b0fd9f31ae38))

## [1.5.2](https://github.com/alrayyes/hush-hush-action/compare/v1.5.1...v1.5.2) (2026-10-19)


### Bug Fixes

* **ci:** skip codecov uploads on dependabot pull requests ([#59](https://github.com/alrayyes/hush-hush-action/issues/59)) ([09b3ee8](https://github.com/alrayyes/hush-hush-action/commit/09b3ee8f8deb57a28dc1bb897702ae14ec93457a)), closes [#57](https://github.com/alrayyes/hush-hush-action/issues/57)

## [1.5.1](https://github.com/alrayyes/hush-hush-action/compare/v1.5.0...v1.5.1) (2026-10-15)


### Bug Fixes

* **ci:** run release-auto-merge when the autorelease label is added ([#49](https://github.com/alrayyes/hush-hush-action/issues/49)) ([0ccf671](https://github.com/alrayyes/hush-hush-action/commit/0ccf671de69692634ddad053412478d91e4eedfc)), closes [#48](https://github.com/alrayyes/hush-hush-action/issues/48)

## [1.5.0](https://github.com/alrayyes/hush-hush-action/compare/v1.4.1...v1.5.0) (2026-10-11)


### Features

* fail clearly when bash or curl is missing ([c8679a9](https://github.com/alrayyes/hush-hush-action/commit/c8679a9100283649ced3bf8fdbc6271fe5437cfc))
* fail clearly when bash or curl is missing ([6372633](https://github.com/alrayyes/hush-hush-action/commit/63726339d3964265239259d89f38d7427fad08a5)), closes [#43](https://github.com/alrayyes/hush-hush-action/issues/43)

## [1.4.1](https://github.com/alrayyes/hush-hush-action/compare/v1.4.0...v1.4.1) (2026-10-09)


### Bug Fixes

* **deps:** clear bun audit advisories ([d57164c](https://github.com/alrayyes/hush-hush-action/commit/d57164c11e01fe02b384202217321979b35ff6ac))
* **deps:** pin patched versions of audited transitive packages ([65038f2](https://github.com/alrayyes/hush-hush-action/commit/65038f208b1eae63a675a0679cebb9373e0d6ab4)), closes [#37](https://github.com/alrayyes/hush-hush-action/issues/37)

## [1.4.0](https://github.com/alrayyes/hush-hush-action/compare/v1.3.0...v1.4.0) (2026-10-09)


### Features

* **ci:** publish test and coverage reports to GitHub Pages ([9379b88](https://github.com/alrayyes/hush-hush-action/commit/9379b886405222866717b8636ed093a63c24835a))
* **ci:** publish test and coverage reports to GitHub Pages ([d0543e3](https://github.com/alrayyes/hush-hush-action/commit/d0543e3a8eb4743a5d0d5f7cceee777186ec4ed1))

## [1.3.0](https://github.com/alrayyes/hush-hush-action/compare/v1.2.3...v1.3.0) (2026-09-28)


### Features

* support a consumer-token input for GET /objects/{slug} ([38517e7](https://github.com/alrayyes/hush-hush-action/commit/38517e77a51cf9f9eb29843f08d391e9ae629d5c))
* support a consumer-token input for GET /objects/{slug} ([215f1fe](https://github.com/alrayyes/hush-hush-action/commit/215f1fe091e5d7e355148f5d4ff30592f982e509))

## [1.2.3](https://github.com/alrayyes/hush-hush-action/compare/v1.2.2...v1.2.3) (2026-09-25)


### Bug Fixes

* **deps:** pause bun ecosystem in dependabot.yml, upstream can't parse it ([8f5b8e3](https://github.com/alrayyes/hush-hush-action/commit/8f5b8e3aa500e378d72a9bd189cfd07052b2b1e2))
* **deps:** pause bun ecosystem in dependabot.yml, upstream can't parse it ([945ac4d](https://github.com/alrayyes/hush-hush-action/commit/945ac4d0ab06fef39ef33a5b6e93366ddaaac764)), closes [#28](https://github.com/alrayyes/hush-hush-action/issues/28)

## [1.2.2](https://github.com/alrayyes/hush-hush-action/compare/v1.2.1...v1.2.2) (2026-09-10)


### Bug Fixes

* **ci:** gate release auto-merge on label, merge with RELEASE_TOKEN ([#22](https://github.com/alrayyes/hush-hush-action/issues/22)) ([957ce0d](https://github.com/alrayyes/hush-hush-action/commit/957ce0db5d629ba2a8a76b18ed3a8ab347d1d05d)), closes [#21](https://github.com/alrayyes/hush-hush-action/issues/21)

## [1.2.1](https://github.com/alrayyes/hush-hush-action/compare/v1.2.0...v1.2.1) (2026-09-10)


### Bug Fixes

* **ci:** match release-please's real actor when auto-merging ([#19](https://github.com/alrayyes/hush-hush-action/issues/19)) ([89fd325](https://github.com/alrayyes/hush-hush-action/commit/89fd32546c65d49736c657d6d154cf11acdb2233))

## [1.2.0](https://github.com/alrayyes/hush-hush-action/compare/v1.1.0...v1.2.0) (2026-09-10)


### Features

* wire LTeX and Vale prose linting ([#15](https://github.com/alrayyes/hush-hush-action/issues/15)) ([b1fde55](https://github.com/alrayyes/hush-hush-action/commit/b1fde559f84aea313c39ea23f290d7d0d465a356))


### Bug Fixes

* **ci:** report_type is underscore-separated, not report-type ([#17](https://github.com/alrayyes/hush-hush-action/issues/17)) ([e4418b4](https://github.com/alrayyes/hush-hush-action/commit/e4418b4ae1dd85cd6b493c0709a6ca0e3f26b639))

## [1.1.0](https://github.com/alrayyes/hush-hush-action/compare/v1.0.0...v1.1.0) (2026-09-10)


### Features

* add Codecov Test Analytics ([#14](https://github.com/alrayyes/hush-hush-action/issues/14)) ([a1da6da](https://github.com/alrayyes/hush-hush-action/commit/a1da6dad760b928d949e7f5ffdd9c7b3196a7b5d)), closes [#7](https://github.com/alrayyes/hush-hush-action/issues/7)
* wire code coverage for the bash test suite ([#12](https://github.com/alrayyes/hush-hush-action/issues/12)) ([527cb9f](https://github.com/alrayyes/hush-hush-action/commit/527cb9f3f2b4468f138cbbbb55cd966f0ec80bb6)), closes [#6](https://github.com/alrayyes/hush-hush-action/issues/6)

## 1.0.0 (2026-09-10)


### Features

* fetch and mask a secret from hush-hush ([f034fdb](https://github.com/alrayyes/hush-hush-action/commit/f034fdb03aaa7e48708f95a82922f303612a2b8c))
* fetch and mask a secret from hush-hush ([f574e8a](https://github.com/alrayyes/hush-hush-action/commit/f574e8a4b7cdcd0a622a5b02485d1eb2fcd7d8f5)), closes [#2](https://github.com/alrayyes/hush-hush-action/issues/2)


### Bug Fixes

* **ci:** use RELEASE_TOKEN for release-please, not GITHUB_TOKEN ([#10](https://github.com/alrayyes/hush-hush-action/issues/10)) ([f7bf811](https://github.com/alrayyes/hush-hush-action/commit/f7bf8115d5dda98a4b2bfbb3338f4bec126d6058))
