<!-- markdownlint-disable MD003 MD024 -->

# Changelog

All notable changes to this project will be documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.0.0/),
and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [Unreleased]

### Changed

- Install Terraform, terraform-docs and TFLint with mise and Aqua. Requires the MoJ base image 5.3.0 or later.
- Keep the feature's tool definitions in `/root/.config/mise/config.terraform.toml`. Only the Terraform installer selects this mise environment.
- By default, select the latest release at least three days old where release dates are available. Exact version overrides bypass this delay.

## [1.3.0] - 2026-05-06

- Added [terraform-docs](https://terraform-docs.io/)

## [1.2.1] - 2026-04-15

- Minor internal changes and improvements.

## [1.2.0] - 2024-10-17

### Added

- Default to installing wrapper script that sets `TF_DATA_DIR` to `/tmp/terraform/${currentDirectory}` ([#140](https://github.com/ministryofjustice/.devcontainer/issues/140))

## [1.1.0] - 2024-08-22

### Changed

- Added `tflint`

## [1.0.0] - 2024-05-13

### Changed

- Promoting to 1.0.0

## [0.0.5] - 2024-04-05

### Changed

- Tidied files from install

## [0.0.4] - 2024-03-25

### Added

- Included settings to automatically format `terraform` and `terraform-vars` on save

## [0.0.3] - 2024-02-01

### Added

- Terraform extension (`HashiCorp.terraform`)

## [0.0.2] - 2024-01-31

### Changed

- Updated workflows

## [0.0.1] - 2024-01-25

### Added

- Initial release of feature
