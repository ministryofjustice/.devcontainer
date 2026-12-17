<!-- markdownlint-disable MD003 MD024 -->

# Changelog

All notable changes to this project will be documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.0.0/),
and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [Unreleased]

### Added

- Set system-wide mise defaults for provenance checks and a three-day minimum release age. Projects control their own lockfiles.

## [5.3.0] - 2026-12-17

### Added

- Added `mise` binary

## [5.2.0] - 2026-12-17

### Added

- Check the base image version against the version on GitHub when attaching to a development container

## [5.1.0] - 2026-12-17

- Added `DEVCONTAINER_VERSION` and `DEVCONTAINER_REVISION` environment variables

## [5.0.0] - 2026-12-09

### Changed

- Updated base image to `3.0.11-ubuntu26.04`
- Added `NODE_USE_SYSTEM_CA=1` environment variable to consume MOJ root CA certificate

## [4.2.1] - 2026-05-07

### Fixed

- Minor refactor of `logger()` in [`src/usr/local/bin/devcontainer-utils`](./src/usr/local/bin/devcontainer-utils) - see [#298](https://github.com/ministryofjustice/.devcontainer/pull/298)

## [4.2.0] - 2026-05-07

### Fixed

- Follow GitHub API redirects in get_github_latest_tag

## [4.1.0] - 2026-04-22

### Changes

- Deploys MOJ Production RootCA to enable running on Prisma

## [4.0.0] - 2026-03-25

### Changes

- Updated to [2.1.7](https://github.com/devcontainers/images/blob/main/src/base-ubuntu/history/2.1.7.md)

## [3.2.0] - 2025-03-31

### Changes

- Updated to [1.2.4](https://github.com/devcontainers/images/blob/main/src/base-ubuntu/history/1.2.4.md)

## [3.1.0] - 2025-01-27

### Changes

- Updated to [1.2.3](https://github.com/devcontainers/images/blob/main/src/base-ubuntu/history/1.2.3.md)

## [3.0.0] - 2024-05-13

### Changes

- Pinned to [1.2.0](https://github.com/devcontainers/images/blob/main/src/base-ubuntu/history/1.2.0.md)

- Reverted user change, now back at `1000:1000`

## [2.0.0] - 2024-05-13

### Changed

- Updated image to Ubuntu 24.04
- Updated references to `1000`, `vscode` user is now `1001`

## [1.0.0] - 2024-04-16

### Changed

- Updated Dockerfile syntax

- Switch to using snippets instead of inline HereDoc

## [0.0.6] - 2024-04-08

### Changed

- Switch to `uname --machine`

## [0.0.5] - 2024-02-13

### Added

- Automatically source `.sh` files in `/home/vscode/.dotfiles`

## [0.0.4] - 2024-02-08

### Changed

- Ensure Python Pip installed and up-to-date

## [0.0.3] - 2024-02-01

### Added

- Checkov skips for `CKV_DOCKER_2` and `CKV_DOCKER_3`

## [0.0.2] - 2024-01-31

### Changed

- Updated workflows

## [0.0.1] - 2024-01-25

### Added

- Initial release of image
