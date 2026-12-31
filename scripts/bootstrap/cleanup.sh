#!/bin/bash

source $(cd "$(dirname "${BASH_SOURCE[0]}")/../lib/" && pwd)/log4sh.sh

log::info "清理系统软件包..."
sudo apt autoremove -y --purge snapd cloud-init open-iscsi apport modemmanager unattended-upgrades rsyslog needrestart

disable_mask_systemd() {
	local unit

	for unit in "$@"; do
		if systemctl list-unit-files "$unit" --no-legend 2>/dev/null | grep -q .; then
			sudo systemctl disable --now "$unit" 2>/dev/null || true
			sudo systemctl mask "$unit"
		fi
	done
}
log::info "清理系统服务..."
disable_mask_systemd \
	multipathd.service \
	lvm2-monitor.service \
	lvm2-lvmpolld.socket \
	apport.service \
	ModemManager.service \
	systemd-networkd.service \
	systemd-networkd.socket \
	networkd-dispatcher.service \
	systemd-networkd-varlink.socket \
	systemd-networkd-resolve-hook.socket

sudo rm -rf /etc/cloud/ /var/lib/cloud/

sudo tee /etc/apt/preferences.d/nosnap.pref >/dev/null <<'EOF'
Package: snapd
Pin: release a=*
Pin-Priority: -10
EOF
