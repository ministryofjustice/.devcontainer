#checkov:skip=CKV_DOCKER_2: HEALTHCHECK not required - This image is supervised by VS Code's Remote Containers extension
#checkov:skip=CKV_DOCKER_3: USER not required - A non-root user is created, and used by VS Code's Remote Containers extension
# hadolint global ignore=DL3008,DL3013

FROM mcr.microsoft.com/devcontainers/base:3.0.14-ubuntu26.04@sha256:e15941f70f26542ef9b0ef4bb64f88b8ecdfe8c3372e730ab6e405792805e742

ARG VERSION="latest" \
    REVISION="latest"

LABEL org.opencontainers.image.vendor="Ministry of Justice" \
      org.opencontainers.image.authors="Developer Experience" \
      org.opencontainers.image.title="Base" \
      org.opencontainers.image.description="Extension of Microsoft's image https://github.com/devcontainers/images/tree/main/src/base-ubuntu" \
      org.opencontainers.image.url="https://github.com/ministryofjustice/.devcontainer/images/base" \
      org.opencontainers.image.version="${VERSION}" \
      org.opencontainers.image.revision="${REVISION}"

SHELL ["/bin/bash", "-e", "-u", "-o", "pipefail", "-c"]

ENV NODE_USE_SYSTEM_CA=1 \
    DEVCONTAINER_VERSION="${VERSION}" \
    DEVCONTAINER_REVISION="${REVISION}"

COPY --chown=root:root --chmod=0644 src/usr/local/share/ca-certificates/moj-root.crt /usr/local/share/ca-certificates/moj-root.crt
COPY --chown=nobody:nobody --chmod=0755 src/usr/local/bin/devcontainer-utils /usr/local/bin/devcontainer-utils
COPY --chown=nobody:nobody --chmod=0444 src/usr/local/etc/vscode-dev-containers/first-run-notice.txt /usr/local/etc/vscode-dev-containers/first-run-notice.txt
COPY --chown=vscode:vscode --chmod=0755 src/home/vscode/.zshrc.snippet /home/vscode/.zshrc.snippet
COPY --chown=vscode:vscode --chmod=0755 src/home/vscode/.oh-my-zsh/custom/themes/devcontainers.zsh-theme /home/vscode/.oh-my-zsh/custom/themes/devcontainers.zsh-theme

RUN <<EOF

update-ca-certificates

apt-get update --yes

apt-get upgrade --yes

apt-get install --yes \
  python3-pip

apt-get clean --yes

rm --force --recursive /var/lib/apt/lists/*

chsh --shell "$(which zsh)" vscode

cat /home/vscode/.zshrc.snippet >> /home/vscode/.zshrc

rm --force /home/vscode/.zshrc.snippet

install --directory --owner=vscode --group=vscode /home/vscode/.devcontainer

install --directory --owner=vscode --group=vscode /home/vscode/.devcontainer/featurerc.d

install --directory --owner=vscode --group=vscode /home/vscode/.devcontainer/promptrc.d

install --directory --owner=vscode --group=vscode /home/vscode/.dotfiles
EOF


ONBUILD RUN <<EOF
apt-get update --yes

apt-get upgrade --yes

apt-get clean --yes

rm --force --recursive /var/lib/apt/lists/*
EOF
