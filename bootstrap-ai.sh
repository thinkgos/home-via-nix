#!/bin/bash

source $(cd "$(dirname "${BASH_SOURCE[0]}")/scripts/lib/" && pwd)/log4sh.sh

log::info "AI: configure codex ..."

rtk init -g --codex

log::info "AI: configure codex done..."

log::info "AI: configure claude ..."

printf "n\n" | rtk init -g --agent claude

log::info "AI: configure claude done..."
