#!/usr/bin/env bash

set -e

# shellcheck source=/dev/null
# file only accessible when using devcontainer CLI
source dev-container-features-test-lib

check "terraform version" terraform version
check "terraform wrapper target" test -x /usr/local/bin/terraform-bin
check "terraform featurerc existence" stat /home/vscode/.devcontainer/featurerc.d/terraform-cli.sh

check "terraform-docs version" terraform-docs --version

check "tflint version" tflint --version

reportResults
