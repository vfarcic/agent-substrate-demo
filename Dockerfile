# opencode runs as a server inside the agent; we connect to it from a laptop
# through `kubectl ate proxy` with `opencode --server`.
FROM alpine:3.24
LABEL org.opencontainers.image.source=https://github.com/vfarcic/agent-substrate-demo
ARG TARGETARCH
ARG OPENCODE_VERSION=2.5.1
RUN apk add --no-cache bash ca-certificates curl git libgcc libstdc++ ripgrep \
    && case "$TARGETARCH" in arm64) arch=arm64 ;; *) arch=x64 ;; esac \
    && curl -fsSL "https://github.com/anomalyco/opencode/releases/download/v${OPENCODE_VERSION}/opencode-linux-${arch}-musl.tar.gz" \
    | tar -xz -C /usr/local/bin opencode \
    && opencode --version
WORKDIR /workspace
ENTRYPOINT ["opencode", "serve", "--hostname", "0.0.0.0", "--port", "80"]
