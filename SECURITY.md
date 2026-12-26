# Security policy

Maintainer: Daniel G. Cosenza from FNX Labs.

## Supported versions

Only the `latest` and newest `<version>` tags are supported. The image is rebuilt daily from `debian:trixie-slim` with a full `apt-get upgrade` and the latest verified official Go toolchain and upstream Headscale release.

## Reporting a vulnerability

Open a private security advisory at
<https://github.com/dgcosenza/headscale-docker/security/advisories/new>. Please do not open a public issue for an undisclosed vulnerability.

## What this repository covers

This repository owns the packaging layer: the Dockerfile, healthcheck, smoke tests, CI workflow, and published tags. Vulnerabilities in Headscale itself should also be reported upstream via <https://github.com/juanfont/headscale/security>.

## Scanning and gates

* **Trivy:** the build fails on any fixable vulnerability of **any severity** across OS packages and libraries. Full reports are attached as 90-day artifacts and SARIF results are uploaded to GitHub code scanning.
* **Grype:** runs as a blocking gate (`--only-fixed --fail-on negligible`, all severities) against the Syft SPDX SBOM, with reports archived for 90 days.
* **SBOM & Provenance:** SPDX and CycloneDX SBOMs are generated with Syft, attested with keyless Cosign OIDC, and backed by SLSA Build Level 3 provenance.
* **Least-privilege runtime:** runs as `headscale` (`10001:10001`), verified with `--read-only`, `--network none`, `--cap-drop ALL`, and `no-new-privileges:true`.

## Hardening recommendations

* Pin production deployments by `@sha256:<digest>`.
* Run with `--read-only`, `--cap-drop ALL`, `--security-opt no-new-privileges:true`, `/etc/headscale` mounted `:ro`, and `/var/run/headscale` on tmpfs.
* Terminate TLS with a reverse proxy or Headscale's built-in ACME support, keep `metrics_listen_addr` (`9090`) internal, and keep `grpc_allow_insecure: false`.
