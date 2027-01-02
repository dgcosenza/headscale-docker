# Headscale for Debian 13 (trixie-slim)

[![Daily CI](https://github.com/dgcosenza/headscale-docker/actions/workflows/daily.yml/badge.svg)](https://github.com/dgcosenza/headscale-docker/actions/workflows/daily.yml)
[![OpenSSF Scorecard Workflow](https://github.com/dgcosenza/headscale-docker/actions/workflows/scorecard.yml/badge.svg)](https://github.com/dgcosenza/headscale-docker/actions/workflows/scorecard.yml)
[![Gitleaks Secret Scan](https://github.com/dgcosenza/headscale-docker/actions/workflows/gitleaks.yml/badge.svg)](https://github.com/dgcosenza/headscale-docker/actions/workflows/gitleaks.yml)
[![Public Content Check](https://github.com/dgcosenza/headscale-docker/actions/workflows/public-check.yml/badge.svg)](https://github.com/dgcosenza/headscale-docker/actions/workflows/public-check.yml)
[![Static Security](https://github.com/dgcosenza/headscale-docker/actions/workflows/static-security.yml/badge.svg)](https://github.com/dgcosenza/headscale-docker/actions/workflows/static-security.yml)
[![OpenSSF Scorecard](https://api.scorecard.dev/projects/github.com/dgcosenza/headscale-docker/badge)](https://scorecard.dev/viewer/?uri=github.com/dgcosenza/headscale-docker)
[![OpenSSF Best Practices](https://www.bestpractices.dev/projects/18812/badge)](https://www.bestpractices.dev/projects/18812)

[![Trivy + Grype CVEs](https://img.shields.io/endpoint?url=https%3A%2F%2Fdgcosenza.github.io%2Fbadges%2Fheadscale%2Fcves.json&logo=trivy&logoColor=white)](https://github.com/dgcosenza/headscale-docker/security/code-scanning)
[![Supply Chain: Cosign + SLSA L3 + SBOM](https://img.shields.io/endpoint?url=https%3A%2F%2Fdgcosenza.github.io%2Fbadges%2Fheadscale%2Fsupply-chain.json)](https://github.com/dgcosenza/headscale-docker/attestations)
[![Rootless Runtime](https://img.shields.io/endpoint?url=https%3A%2F%2Fdgcosenza.github.io%2Fbadges%2Fheadscale%2Frootless.json&logo=linux&logoColor=white)](https://github.com/dgcosenza/headscale-docker/blob/main/Dockerfile)
[![SBOM: SPDX + CycloneDX](https://img.shields.io/badge/SBOM-SPDX%20%2B%20CycloneDX-0A7BBB?logo=spdx&logoColor=white)](https://github.com/dgcosenza/headscale-docker/releases/latest)
[![Base OS](https://img.shields.io/badge/base-Debian%2013%20(trixie--slim)-A81D33?logo=debian&logoColor=white)](https://github.com/dgcosenza/headscale-docker/blob/main/Dockerfile)
[![Architectures](https://img.shields.io/badge/arch-amd64%20%7C%20arm64-007ec6?logo=linux&logoColor=white)](https://github.com/dgcosenza/headscale-docker#supported-architectures)
[![Healthcheck: CI Verified](https://img.shields.io/badge/healthcheck-CI%20verified-brightgreen?logo=docker&logoColor=white)](https://github.com/dgcosenza/headscale-docker#healthcheck)
[![Renovate Enabled](https://img.shields.io/badge/renovate-enabled-1A1F6C?logo=renovate&logoColor=white)](https://github.com/dgcosenza/headscale-docker/blob/main/renovate.json)
[![Dependabot Enabled](https://img.shields.io/badge/dependabot-enabled-025E8C?logo=dependabot&logoColor=white)](https://github.com/dgcosenza/headscale-docker/blob/main/.github/dependabot.yml)
[![Daily Rebuilds](https://img.shields.io/badge/rebuilds-daily-2088FF?logo=githubactions&logoColor=white)](https://github.com/dgcosenza/headscale-docker/actions/workflows/daily.yml)

[![Latest Release](https://img.shields.io/github/v/release/dgcosenza/headscale-docker?label=version&logo=github)](https://github.com/dgcosenza/headscale-docker/releases/latest)
[![Release Date](https://img.shields.io/github/release-date/dgcosenza/headscale-docker?label=released&logo=github)](https://github.com/dgcosenza/headscale-docker/releases/latest)
[![Last Commit](https://img.shields.io/github/last-commit/dgcosenza/headscale-docker?logo=github)](https://github.com/dgcosenza/headscale-docker/commits/main)
[![Docker Pulls](https://img.shields.io/docker/pulls/dgcosenza/headscale?logo=docker&logoColor=white)](https://hub.docker.com/r/dgcosenza/headscale)
[![Docker Image Size](https://img.shields.io/docker/image-size/dgcosenza/headscale/latest?logo=docker&logoColor=white)](https://hub.docker.com/r/dgcosenza/headscale)
[![Registries: Docker Hub + GHCR + GitLab](https://img.shields.io/badge/registries-Docker%20Hub%20%2B%20GHCR%20%2B%20GitLab-2496ED?logo=docker&logoColor=white)](https://github.com/dgcosenza/headscale-docker/pkgs/container/headscale)
[![Packaging License: MIT](https://img.shields.io/badge/packaging-MIT-blue?logo=opensourceinitiative&logoColor=white)](https://github.com/dgcosenza/headscale-docker/blob/main/LICENSE)
[![Upstream License: BSD-3-Clause](https://img.shields.io/badge/upstream-BSD--3--Clause-green?logo=opensourceinitiative&logoColor=white)](https://github.com/juanfont/headscale/blob/main/LICENSE)
[![GitHub Issues](https://img.shields.io/github/issues/dgcosenza/headscale-docker?logo=github)](https://github.com/dgcosenza/headscale-docker/issues)
[![FNX Labs Catalog](https://img.shields.io/badge/catalog-FNX%20Labs-0b1020?logo=githubpages&logoColor=white)](https://dgcosenza.github.io/)
[![Retention Policy](https://img.shields.io/endpoint?url=https%3A%2F%2Fdgcosenza.github.io%2Fbadges%2Fcatalog%2Fretention.json)](https://dgcosenza.github.io/#retention-policy)

> **What it is for (Networking, DNS & VPN):** Open-source, self-hosted control server for Tailscale clients so you can run a private WireGuard mesh VPN without depending on Tailscale's hosted control plane.

A source-built, multi-arch, rootless **Debian 13 (`trixie-slim`)** container image of [Headscale](https://github.com/juanfont/headscale), an open-source, self-hosted implementation of the Tailscale control server. Compiled natively from official Go source (`CGO_ENABLED=0`) into a flattened minimal runtime containing only `ca-certificates` and `tzdata`. Maintained by **Daniel G. Cosenza from FNX Labs**.

- **Docker Hub:** [`dgcosenza/headscale`](https://hub.docker.com/r/dgcosenza/headscale)
- **GitHub Container Registry (GHCR):** [`ghcr.io/dgcosenza/headscale`](https://github.com/dgcosenza/headscale-docker/pkgs/container/headscale) (identical signed multi-arch digest)
- **GitLab Container Registry:** [`registry.gitlab.com/dgcosenza/containers/headscale`](https://gitlab.com/dgcosenza/containers/container_registry) (identical signed digest)
- **Source Repository:** [`dgcosenza/headscale-docker`](https://github.com/dgcosenza/headscale-docker)
- **Upstream Application:** [`juanfont/headscale`](https://github.com/juanfont/headscale) (`BSD-3-Clause`)

---

## Overview

`dgcosenza/headscale` compiles official tagged releases of Headscale (`juanfont/headscale`) from source using a SHA-256-verified official Go toolchain (`CGO_ENABLED=0`, `-trimpath`) for `linux/amd64` and `linux/arm64`:

- **Rootless & read-only rootfs ready:** Runs as `USER 10001:10001` (`headscale`) with pre-owned `/etc/headscale`, `/var/lib/headscale`, and `/var/run/headscale`, verified under `--network none --read-only --cap-drop ALL --security-opt no-new-privileges:true`.
- **Minimal flattened runtime:** Built from `debian:trixie-slim` with only `ca-certificates` and `tzdata`, then flattened into a single rootfs layer (`FROM scratch`) for zero Dive waste.
- **Hardened supply chain:** Zero fixable CVEs (Trivy + Grype on SPDX SBOM), Dive `>= 95%`, Cosign OIDC signatures, SPDX + CycloneDX SBOMs, and SLSA Build L3 provenance.

---

## Current Versions

<!-- versions:start -->
| Component | Resolved Version |
| --- | --- |
| Headscale | `0.29.9` |
| Go Toolchain | `1.27.5` |
| Base OS | `Debian 13.8 (trixie-slim)` |
| Architectures | `linux/amd64, linux/arm64` |
| Compressed size (per arch) | `amd64: 51.6 MB, arm64: 50.6 MB` |
| Last verified build (UTC) | `2027-01-02` |
| Published multi-arch digest | `dgcosenza/headscale@sha256:17ec8983690c1cf8c697ff6fb37fbf7f1f81b6f2aa13ce4b04c116624817a3ad` |
| GHCR mirror | `ghcr.io/dgcosenza/headscale@sha256:17ec8983690c1cf8c697ff6fb37fbf7f1f81b6f2aa13ce4b04c116624817a3ad` |
| GitLab mirror | `registry.gitlab.com/dgcosenza/containers/headscale@sha256:17ec8983690c1cf8c697ff6fb37fbf7f1f81b6f2aa13ce4b04c116624817a3ad` |
| Supply chain | Cosign OIDC signed + SPDX & CycloneDX SBOM attestations + SLSA Build L3 provenance |
| Security gate (Trivy + Grype on SBOM) | **0 fixable findings of any severity** (17 upstream-unfixed) |

Currently tracked upstream-unfixed findings (no fix released): `CVE-2025-69720`, `CVE-2026-119373`, `CVE-2026-119374`, `CVE-2026-119379`, `CVE-2026-119586`, `CVE-2026-146838`, `CVE-2026-154739`, `CVE-2026-154740`, `CVE-2026-159452`, `CVE-2026-16742` (+7 more in CI artifacts).
<!-- versions:end -->

---

## Supported Tags & Tag Policy

Identical OCI digests are published to **Docker Hub** (`dgcosenza/headscale`), **GHCR** (`ghcr.io/dgcosenza/headscale`), and **GitLab Container Registry** (`registry.gitlab.com/dgcosenza/containers/headscale`), accompanied by an automated signed [GitHub Release](https://github.com/dgcosenza/headscale-docker/releases):

| Tag | Policy | Description |
| --- | --- | --- |
| `<version>-<YYYYMMDD>` (e.g. `0.29.9-20261226`) | **Immutable** | Date-stamped daily rebuild. |
| `sha-<short>` | **Immutable** | Packaging Git commit tag. |
| `<version>` (e.g. `0.29.9`) | Moving | Latest Debian 13 rebuild of that Headscale release. |
| `latest` | Moving | Latest verified Headscale build. |

**Retention policy:** Floating tags (`latest`) and GitHub Releases are kept indefinitely; current + 2 prior upstream versions are protected; daily `*-YYYYMMDD` snapshots are retained for **30 days** (min 14) and `sha-*` tags for **14 days** (min 7), pruned weekly on Sundays - see the [FNX Labs Retention & Cleanup Policy](https://dgcosenza.github.io/#retention-policy).

**Production pinning:** Pin by immutable digest:

```yaml
image: dgcosenza/headscale:0.29.9@sha256:<digest>
# or via GitHub Container Registry (identical digest):
image: ghcr.io/dgcosenza/headscale:0.29.9@sha256:<digest>
# or via GitLab Container Registry (identical digest):
image: registry.gitlab.com/dgcosenza/containers/headscale:0.29.9@sha256:<digest>
```

---

## Supported Architectures

| Architecture | Status | Verification |
| --- | --- | --- |
| `linux/amd64` | **Published & natively tested** | Smoke-tested (UID/GID `10001`, `headscale version`, live `headscale serve` HTTP `/health` `200 OK`, gRPC CLI, and Docker `HEALTHCHECK` under `--network none --read-only --cap-drop ALL`), Dive-gated, and scanned on x86_64 runners. |
| `linux/arm64` | **Published & natively tested** | Smoke-tested (UID/GID `10001`, `headscale version`, live `headscale serve` HTTP `/health` `200 OK`, gRPC CLI, and Docker `HEALTHCHECK` under `--network none --read-only --cap-drop ALL`), Dive-gated, and scanned on ARM64 runners. |

---

## Quick Start

### Prepare Configuration and Data Directories

Download the upstream [`config-example.yaml`](https://github.com/juanfont/headscale/blob/main/config-example.yaml) to `./config/config.yaml`, adjust `server_url`, `listen_addr` (`0.0.0.0:8080`), and `dns.base_domain`, and assign ownership to UID/GID `10001`:

```bash
mkdir -p ./config ./data
chown -R 10001:10001 ./data
```

### Run Headscale Server (Hardened)

```bash
docker run -d --name headscale \
  --read-only \
  --cap-drop ALL \
  --security-opt no-new-privileges:true \
  --tmpfs /var/run/headscale:uid=10001,gid=10001,mode=0750,size=16m \
  --tmpfs /tmp:noexec,nosuid,size=16m \
  -v "$PWD/config:/etc/headscale:ro" \
  -v "$PWD/data:/var/lib/headscale" \
  -p 127.0.0.1:8080:8080 \
  -p 127.0.0.1:9090:9090 \
  dgcosenza/headscale:latest
```

### Manage Users and Nodes via CLI

```bash
docker exec headscale headscale users create myuser
docker exec headscale headscale nodes list
docker exec headscale headscale health
```

### Hardened Docker Compose

See [`docker-compose.example.yml`](https://github.com/dgcosenza/headscale-docker/blob/main/docker-compose.example.yml) for a hardened compose configuration.

---

## Configuration

### Ports, Paths & Environment

| Resource | Details | Purpose |
| --- | --- | --- |
| `8080/tcp` | Control plane HTTP API and `/health` endpoint | Main Headscale listener (place behind a TLS reverse proxy or enable native ACME/TLS) |
| `9090/tcp` | Prometheus metrics listener (`/metrics`) | Internal metrics endpoint; bind to localhost or a private network |
| `50443/tcp` | Remote gRPC admin listener | Remote CLI control plane (requires valid TLS certificates) |
| `/etc/headscale` | `VOLUME`, owner `headscale:headscale` (`10001:10001`) | Configuration directory (`config.yaml`, optional ACL/DERP files); safe to mount `:ro` |
| `/var/lib/headscale` | `WORKDIR` & `VOLUME`, owner `headscale:headscale` (`10001:10001`) | Persistent state (`db.sqlite`, `noise_private.key`, ACME cache) |
| `/var/run/headscale` | Owner `headscale:headscale` (`10001:10001`) | Runtime Unix socket (`headscale.sock`) for local CLI administration (mount as tmpfs with `--read-only`) |
| `TZ` | Default `Etc/UTC` | Container timezone |

---

## Healthcheck

```dockerfile
HEALTHCHECK --interval=30s --timeout=5s --start-period=10s --retries=3 \
    CMD ["/usr/local/bin/headscale", "health"]
```

`headscale health` queries the running server over `/var/run/headscale/headscale.sock` and verifies live database connectivity without requiring `curl` or external tooling inside the container.

---

## Supply-Chain Verification

Every published digest across Docker Hub, GHCR, and GitLab Container Registry is keyless-signed with **Sigstore Cosign** (GitHub OIDC), attested with **SPDX** and **CycloneDX** SBOMs, and backed by **SLSA Build L3** provenance (`actions/attest-build-provenance`).

```bash
cosign verify \
  --certificate-identity-regexp="^https://github\.com/dgcosenza/headscale-docker/\.github/workflows/daily\.yml@refs/heads/main$" \
  --certificate-oidc-issuer="https://token.actions.githubusercontent.com" \
  ghcr.io/dgcosenza/headscale:latest

gh attestation verify oci://ghcr.io/dgcosenza/headscale:latest --owner dgcosenza
```

---

## Security

- **Preflight gates:** Every push and PR runs **Hadolint** (warning+), **ShellCheck**, **Zizmor**, **Gitleaks**, and **public-content/attribution/license** checks.
- **Zero fixable CVEs:** Every architecture must pass **Trivy** (`--ignore-unfixed`, all severities) and **Grype** on the Syft SPDX SBOM (`--only-fixed --fail-on negligible`) with **0 fixable findings**, plus a strict **Dive** efficiency gate (`>= 95%`, `<= 5%` wasted).
- **Cryptographic parity:** Pushed GHCR manifest `rootfs.diff_ids` are verified against the exact locally scanned image before signing and tag promotion.
- See [`SECURITY.md`](https://github.com/dgcosenza/headscale-docker/blob/main/SECURITY.md) for vulnerability reporting.

---

## Build Locally

```bash
git clone https://github.com/dgcosenza/headscale-docker.git
cd headscale-docker

docker buildx build \
  --platform linux/amd64 \
  --load \
  --build-arg IMAGE_CREATED="$(date -u +%Y-%m-%dT%H:%M:%SZ)" \
  --build-arg IMAGE_REVISION="$(git rev-parse HEAD)" \
  -t dgcosenza/headscale:local \
  .

./tests/smoke.sh dgcosenza/headscale:local
```

---

## License

- **Packaging, Dockerfile, scripts, and CI workflows:** [MIT License](https://github.com/dgcosenza/headscale-docker/blob/main/LICENSE) - copyright **Daniel G. Cosenza from FNX Labs**.
- **Upstream application:** Headscale (`BSD-3-Clause`) - see [`THIRD-PARTY-NOTICES.md`](https://github.com/dgcosenza/headscale-docker/blob/main/THIRD-PARTY-NOTICES.md) and [Headscale upstream license](https://github.com/juanfont/headscale/blob/main/LICENSE).
