#!/bin/bash

source $(cd "$(dirname "${BASH_SOURCE[0]}")/scripts/lib/" && pwd)/log4sh.sh

log::info "AI: configure codex ..."

# codex支持软链接后, 可以移除
# wt config plugins codex install -y
npx -y github:JuliusBrussee/caveman -- --only codex

log::info "AI: configure codex done..."

log::info "AI: configure claude ..."

log::info "AI: configure claude done..."
