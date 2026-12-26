# Third-Party Notices

This repository's packaging, build scripts, and CI workflows are licensed under the **MIT License** by **Daniel G. Cosenza from FNX Labs** (see [`LICENSE`](LICENSE)).

The built OCI container image bundles and distributes the following third-party open-source software under their respective upstream licenses:

## Upstream Application

- **Headscale** (`juanfont/headscale`)
  - Project URL: https://github.com/juanfont/headscale
  - License: `BSD-3-Clause` (https://github.com/juanfont/headscale/blob/main/LICENSE)
  - Bundled in image: `/usr/share/doc/headscale-notices/HEADSCALE-LICENSE`

## Base Operating System & Runtime Dependencies

- **Debian 13 (`trixie-slim`)** base packages (`ca-certificates`, `tzdata`, and minimal Debian base utilities): Various open-source licenses (GPL, LGPL, MIT, BSD, Apache-2.0, MPL); full package inventory and license metadata are included in the published SPDX and CycloneDX SBOMs attached to every GitHub Release and OCI registry attestation.
