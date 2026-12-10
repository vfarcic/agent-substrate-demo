# The command server is Agent Substrate's demos/sandbox server (Apache-2.0,
# see server/LICENSE): it runs whatever command it's sent over HTTP.
FROM golang:1.27-alpine AS build
WORKDIR /src
COPY server/ .
RUN CGO_ENABLED=0 go build -o /server .

FROM alpine:3.24
LABEL org.opencontainers.image.source=https://github.com/vfarcic/agent-substrate-demo
ARG TARGETARCH
ARG OPENCODE_VERSION=2.5.1
RUN apk add --no-cache bash ca-certificates curl git libgcc libstdc++ ripgrep \
    && case "$TARGETARCH" in arm64) arch=arm64 ;; *) arch=x64 ;; esac \
    && curl -fsSL "https://github.com/anomalyco/opencode/releases/download/v${OPENCODE_VERSION}/opencode-linux-${arch}-musl.tar.gz" \
    | tar -xz -C /usr/local/bin opencode \
    && opencode --version
COPY --from=build /server /usr/local/bin/server
WORKDIR /workspace
ENV PORT=80
ENTRYPOINT ["/usr/local/bin/server"]
