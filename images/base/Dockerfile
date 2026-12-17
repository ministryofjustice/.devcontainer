#checkov:skip=CKV_DOCKER_2: HEALTHCHECK not required - This image is supervised by VS Code's Remote Containers extension
#checkov:skip=CKV_DOCKER_3: USER not required - A non-root user is created, and used by VS Code's Remote Containers extension
# hadolint global ignore=DL3008,DL3013

FROM ghcr.io/jdx/mise:2026.12.10@sha256:0749d41c00102a3ae7030fd96789974dab72838b69d013541c651a77b38045ed AS mise

FROM mcr.microsoft.com/devcontainers/base:3.0.11-ubuntu26.04@sha256:32f08d689904c6de7967f9a80b0ae9abc9411aeafbac420ca0adfd10297ac9cf

ARG VERSION="latest" \
    REVISION="latest"

LABEL org.opencontainers.image.vendor="Ministry of Justice" \
      org.opencontainers.image.authors="Developer Experience" \
      org.opencontainers.image.title="Base" \
      org.opencontainers.image.description="Extension of Microsoft's image https://github.com/devcontainers/images/tree/main/src/base-ubuntu" \
      org.opencontainers.image.url="https://github.com/ministryofjustice/.devcontainer/images/base" \
      org.opencontainers.image.version="${VERSION}" \
      org.opencontainers.image.revision="${REVISION}" \
      devcontainer.metadata='[{"remoteUser":"vscode"},{"postAttachCommand":"/usr/local/bin/devcontainer-image-check"}]'

SHELL ["/bin/bash", "-e", "-u", "-o", "pipefail", "-c"]

ENV NODE_USE_SYSTEM_CA=1 \
    DEVCONTAINER_VERSION="${VERSION}" \
    DEVCONTAINER_REVISION="${REVISION}"

COPY --from=mise /usr/local/bin/mise /usr/local/bin/mise
COPY --chown=root:root --chmod=0644 src/usr/local/share/ca-certificates/moj-root.crt /usr/local/share/ca-certificates/moj-root.crt
COPY --chown=nobody:nobody --chmod=0755 src/usr/local/bin/devcontainer-image-check /usr/local/bin/devcontainer-image-check
COPY --chown=nobody:nobody --chmod=0755 src/usr/local/bin/devcontainer-utils /usr/local/bin/devcontainer-utils
COPY --chown=nobody:nobody --chmod=0444 src/usr/local/etc/vscode-dev-containers/first-run-notice.txt /usr/local/etc/vscode-dev-containers/first-run-notice.txt
COPY --chown=vscode:vscode --chmod=0755 src/home/vscode/.zshrc.snippet /home/vscode/.zshrc.snippet
COPY --chown=vscode:vscode --chmod=0755 src/home/vscode/.oh-my-zsh/custom/themes/devcontainers.zsh-theme /home/vscode/.oh-my-zsh/custom/themes/devcontainers.zsh-theme

RUN <<EOF

update-ca-certificates

apt-get update --yes

apt-get upgrade --yes

apt-get install --yes \
  curl \
  jq \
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

COPY --chown=root:root --chmod=0644 src/root/.config/mise/config.toml /root/.config/mise/config.toml

ONBUILD RUN <<EOF
apt-get update --yes

apt-get upgrade --yes

apt-get clean --yes

rm --force --recursive /var/lib/apt/lists/*
EOF
