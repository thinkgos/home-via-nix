#!/bin/bash

source $(cd "$(dirname "${BASH_SOURCE[0]}")/../lib/" && pwd)/log4sh.sh

# moonlight/sunshine的键盘/鼠标才能工作
log::info "配置 sunshine udev 规则(注意: 重启后生效)..."

sudo tee /etc/udev/rules.d/85-sunshine.rules >/dev/null <<EOF
KERNEL=="uinput", GROUP="input", MODE="0660", OPTIONS+="static_node=uinput"
EOF

# chromium 沙箱问题
# codex打包了bubblewrap, 需要nix中bubblewrap的apparmor规则
log::info "配置 bubblewrap apparmor/google chrome/vscode/chatgpt 规则..."
sudo tee /etc/apparmor.d/nix-apps >/dev/null <<'EOF'
abi <abi/4.0>,
include <tunables/global>

profile nix-vscode /nix/store/{*-bubblewrap-*/bin/bwrap,*-google-chrome-*/share/google/chrome/chrome,*-vscode-*/lib/vscode/code,*-chatgpt-*/bin/chatgpt} flags=(unconfined) {
  userns,
}
EOF
sudo apparmor_parser -r /etc/apparmor.d/nix-apps
