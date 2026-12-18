#!/bin/bash
set -euo pipefail

TAG="v1.2.6"

cd "$(dirname "$0")"
git clone --depth 1 --branch ${TAG} --single-branch git://git.musl-libc.org/musl
cd musl
make ARCH=aarch64 prefix=.. install-headers
