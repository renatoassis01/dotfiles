# shortcut: binários só para arm64 (Apple Silicon), parametrizar a arquitetura se for usar em amd64
# A variante -docker traz o daemon do Docker e o privilégio de rede
FROM docker/sandbox-templates:claude-code-docker

ARG KUBECTL_VERSION=1.33.13
ARG KUBECTX_VERSION=0.11.0
# Mesma versão do cliente no host (brew telepresence-oss)
ARG TELEPRESENCE_VERSION=2.31.2
# A API precisa ser >= a exigida pelo onnxruntime_go
ARG ONNXRUNTIME_VERSION=1.32.0
ARG NVM_VERSION=0.42.0
ARG GO_VERSION=1.27.5

USER root
SHELL ["/bin/bash", "-euo", "pipefail", "-c"]

# libgl1 e libglib2.0-0t64: opencv-python; iproute2 e iptables: telepresence
RUN apt-get update \
 && apt-get install -y --no-install-recommends \
      build-essential pkg-config libpq-dev postgresql-client \
      tesseract-ocr tesseract-ocr-eng tesseract-ocr-por \
      poppler-utils ghostscript libgl1 libglib2.0-0t64 \
      fd-find zip unzip openssl lsof iproute2 iptables \
 && ln -s /usr/bin/fdfind /usr/local/bin/fd \
 && rm -rf /var/lib/apt/lists/*

RUN curl -fsSL -o /usr/local/bin/kubectl "https://dl.k8s.io/release/v${KUBECTL_VERSION}/bin/linux/arm64/kubectl" \
 && curl -fsSL -o /usr/local/bin/telepresence "https://github.com/telepresenceio/telepresence/releases/download/v${TELEPRESENCE_VERSION}/telepresence-linux-arm64" \
 && for b in kubectx kubens; do \
      curl -fsSL "https://github.com/ahmetb/kubectx/releases/download/v${KUBECTX_VERSION}/${b}_v${KUBECTX_VERSION}_linux_arm64.tar.gz" | tar -xz -C /usr/local/bin "$b"; \
    done \
 && chmod 755 /usr/local/bin/{kubectl,telepresence,kubectx,kubens}

# Os contextos do kubeconfig (EKS) autenticam com `aws eks get-token`
RUN cd "$(mktemp -d)" \
 && curl -fsSL -o aws.zip https://awscli.amazonaws.com/awscli-exe-linux-aarch64.zip \
 && unzip -q aws.zip && ./aws/install && rm -rf "$PWD"

RUN curl -fsSL "https://github.com/microsoft/onnxruntime/releases/download/v${ONNXRUNTIME_VERSION}/onnxruntime-linux-aarch64-${ONNXRUNTIME_VERSION}.tgz" \
  | tar -xz --no-same-owner --strip-components=1 -C /usr/local --wildcards '*/lib/*' '*/include/*' \
 && ldconfig

USER agent

RUN go env -w "GOTOOLCHAIN=go${GO_VERSION}+auto" && go version

# O nvm recusa NPM_CONFIG_PREFIX, que a imagem base define
RUN unset NPM_CONFIG_PREFIX \
 && git clone -q --depth 1 --branch "v${NVM_VERSION}" https://github.com/nvm-sh/nvm.git ~/.nvm \
 && . ~/.nvm/nvm.sh --no-use \
 && for v in 18 20 24 22; do nvm install "$v"; npm install -g yarn; done \
 && nvm alias default 22 \
 && nvm cache clear \
 && ln -s "$(dirname "$(dirname "$(nvm which 22)")")" ~/.nvm/default

COPY env.sh /tmp/env.sh
RUN cat /tmp/env.sh >> /etc/sandbox-persistent.sh
