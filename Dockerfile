# syntax=docker/dockerfile:1.7

ARG DEBIAN_BASE=debian:trixie-slim@sha256:faa19aad47c2bab02ff384beff2e98af8a452d6a089015a639b502e123d48979
ARG GO_VERSION=1.27.5
ARG GO_SHA256_AMD64=174b28eaedab04ef98bf14ee72d24122d14f66fcde618c76028b61d9f88fff91
ARG GO_SHA256_ARM64=6646f0fca41f88090aef3ebbfc2b93a80b33c329f16f8a140302809eea0ebbdb
ARG HEADSCALE_VERSION=0.29.9

ARG IMAGE_CREATED=""
ARG IMAGE_REVISION=""
ARG IMAGE_SOURCE="https://github.com/dgcosenza/headscale-docker"

# ---- Stage 1: compile Headscale from official Go source on Debian 13 -------
FROM ${DEBIAN_BASE} AS golang-builder

SHELL ["/bin/bash", "-o", "pipefail", "-c"]

ARG DEBIAN_FRONTEND=noninteractive
ARG GO_VERSION
ARG GO_SHA256_AMD64
ARG GO_SHA256_ARM64
ARG HEADSCALE_VERSION
ARG TARGETOS=linux
ARG TARGETARCH

WORKDIR /src

# hadolint ignore=DL3062
RUN set -eux; \
    apt-get update; \
    apt-get install -y --no-install-recommends \
        ca-certificates \
        curl \
        git; \
    rm -rf /var/lib/apt/lists/*; \
    case "${TARGETARCH}" in \
        amd64) GO_SHA="${GO_SHA256_AMD64}" ;; \
        arm64) GO_SHA="${GO_SHA256_ARM64}" ;; \
        *) echo "Unsupported TARGETARCH: ${TARGETARCH}" >&2; exit 1 ;; \
    esac; \
    curl -fsSL --retry 3 \
        "https://go.dev/dl/go${GO_VERSION}.linux-${TARGETARCH}.tar.gz" \
        -o /tmp/go.tar.gz; \
    printf '%s  /tmp/go.tar.gz\n' "${GO_SHA}" | sha256sum -c -; \
    tar -C /usr/local -xzf /tmp/go.tar.gz; \
    rm -f /tmp/go.tar.gz; \
    export PATH="/usr/local/go/bin:${PATH}"; \
    git clone --depth 1 --branch "v${HEADSCALE_VERSION}" https://github.com/juanfont/headscale.git /src; \
    GOTOOLCHAIN=local CGO_ENABLED=0 GOOS="${TARGETOS}" GOARCH="${TARGETARCH}" \
        go build -trimpath \
            -ldflags="-s -w" \
            -o /out/headscale ./cmd/headscale; \
    install -d /opt/notices; \
    install -m 0644 /src/LICENSE /opt/notices/HEADSCALE-LICENSE

# ---- Stage 2: hardened, rootless Debian 13 runtime -------------------------
FROM ${DEBIAN_BASE} AS os-base

SHELL ["/bin/bash", "-o", "pipefail", "-c"]

ARG DEBIAN_FRONTEND=noninteractive

RUN set -eux; \
    apt-get update; \
    apt-get -y --no-install-recommends upgrade; \
    apt-get install -y --no-install-recommends \
        ca-certificates \
        tzdata; \
    apt-get clean; \
    rm -rf /var/lib/apt/lists/* /tmp/* /var/tmp/* /var/cache/apt/archives/*; \
    groupadd --gid 10001 headscale; \
    useradd --uid 10001 --gid 10001 --home-dir /var/lib/headscale --no-create-home --shell /usr/sbin/nologin headscale; \
    install -d -o 10001 -g 10001 -m 0750 /etc/headscale /var/lib/headscale /var/run/headscale

COPY --from=golang-builder /out/headscale /usr/local/bin/headscale
COPY --from=golang-builder /opt/notices/ /usr/share/doc/headscale-notices/

RUN set -eux; \
    ln -sf /usr/local/bin/headscale /usr/bin/headscale; \
    /usr/local/bin/headscale version

# ---- Stage 3: flattened runtime image (zero Dive waste) --------------------
FROM scratch

ARG HEADSCALE_VERSION
ARG GO_VERSION
ARG IMAGE_CREATED
ARG IMAGE_REVISION
ARG IMAGE_SOURCE

# hadolint ignore=DL3067
COPY --from=os-base / /

ENV PATH=/usr/local/sbin:/usr/local/bin:/usr/sbin:/usr/bin:/sbin:/bin \
    TZ=Etc/UTC \
    HOME=/var/lib/headscale

WORKDIR /var/lib/headscale
VOLUME ["/etc/headscale", "/var/lib/headscale"]
EXPOSE 8080/tcp 9090/tcp 50443/tcp

USER 10001:10001

HEALTHCHECK --interval=30s --timeout=5s --start-period=10s --retries=3 \
    CMD ["/usr/local/bin/headscale", "health"]

ENTRYPOINT ["headscale"]
CMD ["serve"]

LABEL org.opencontainers.image.title="Headscale (Debian 13)" \
      org.opencontainers.image.description="Hardened, rootless multi-arch Headscale self-hosted Tailscale control server compiled from official Go source on Debian 13 (trixie-slim), maintained by Daniel G. Cosenza from FNX Labs." \
      org.opencontainers.image.url="https://hub.docker.com/r/dgcosenza/headscale" \
      org.opencontainers.image.source="${IMAGE_SOURCE}" \
      org.opencontainers.image.documentation="${IMAGE_SOURCE}#readme" \
      org.opencontainers.image.version="${HEADSCALE_VERSION}" \
      org.opencontainers.image.revision="${IMAGE_REVISION}" \
      org.opencontainers.image.created="${IMAGE_CREATED}" \
      org.opencontainers.image.licenses="MIT AND BSD-3-Clause" \
      org.opencontainers.image.vendor="Daniel G. Cosenza from FNX Labs" \
      org.opencontainers.image.authors="Daniel G. Cosenza from FNX Labs" \
      org.opencontainers.image.base.name="debian:trixie-slim" \
      io.github.dgcosenza.headscale.upstream_version="${HEADSCALE_VERSION}" \
      io.github.dgcosenza.headscale.go_version="${GO_VERSION}"
