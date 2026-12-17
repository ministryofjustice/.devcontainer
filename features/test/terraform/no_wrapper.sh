#!/usr/bin/env bash

set -e

# shellcheck source=/dev/null
# file only accessible when using devcontainer CLI
source dev-container-features-test-lib

check "terraform installed without wrapper" test ! -e /usr/local/bin/terraform-bin
check "terraform version" test "$(terraform version -json | jq -r .terraform_version)" = "1.10.5"
check "terraform-docs version" grep -F "v0.20.0" <<<"$(terraform-docs --version)"
check "tflint version" grep -F "0.55.1" <<<"$(tflint --version)"

reportResults
