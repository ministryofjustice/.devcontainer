#!/usr/bin/env bash

set -e

# shellcheck source=/dev/null
# file not accessible until being built
source /usr/local/bin/devcontainer-utils

get_system_architecture

GITHUB_REPOSITORY="j178/prek"
VERSION="${PREKVERSION:-"latest"}"

if [[ "${VERSION}" == "latest" ]]; then
  get_github_latest_tag "${GITHUB_REPOSITORY}"
  VERSION="${GITHUB_LATEST_TAG}"
fi

case "${ARCHITECTURE}" in
  amd64)
    PREK_ARCHITECTURE="x86_64"
    ;;
  arm64)
    PREK_ARCHITECTURE="aarch64"
    ;;
  *)
    echo "Unsupported architecture: ${ARCHITECTURE}" >&2
    exit 1
    ;;
esac

ARCHIVE="prek-${PREK_ARCHITECTURE}-unknown-linux-gnu.tar.gz"

curl --fail-with-body --location "https://github.com/${GITHUB_REPOSITORY}/releases/download/${VERSION}/${ARCHIVE}" \
  --output "${ARCHIVE}"

tar --gzip --extract --file "${ARCHIVE}" "prek-${PREK_ARCHITECTURE}-unknown-linux-gnu/prek"

install --owner=vscode --group=vscode --mode=775 \
  "prek-${PREK_ARCHITECTURE}-unknown-linux-gnu/prek" /usr/local/bin/prek

rm --recursive --force "${ARCHIVE}" "prek-${PREK_ARCHITECTURE}-unknown-linux-gnu"
