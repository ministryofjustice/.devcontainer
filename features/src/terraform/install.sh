#!/usr/bin/env bash

set -euo pipefail

feature_dir="$(cd "$(dirname "$0")" && pwd)"

# Keep the feature config for reference, and select it only during this install.
export MISE_CONFIG_DIR=/root/.config/mise MISE_ENV=terraform
install -D --mode=0644 "$feature_dir/mise.toml" "$MISE_CONFIG_DIR/config.terraform.toml"

# Keep mise's installs, cache and state in a disposable home.
work_dir="$(mktemp -d)"
trap 'rm --recursive --force "$work_dir"' EXIT
export HOME="$work_dir"
cd "$work_dir"

mise install
install --mode=0755 "$(mise which terraform)" "$(mise which terraform-docs)" "$(mise which tflint)" /usr/local/bin/

if [[ "${INSTALLTERRAFORMWRAPPER:-true}" == "true" ]]; then
  mv /usr/local/bin/terraform /usr/local/bin/terraform-bin
  install --mode=0755 "$feature_dir/src/usr/local/bin/terraform" /usr/local/bin/terraform
fi

install --owner=vscode --group=vscode --mode=775 "$feature_dir/src/home/vscode/.devcontainer/featurerc.d/terraform-cli.sh" /home/vscode/.devcontainer/featurerc.d/terraform-cli.sh
