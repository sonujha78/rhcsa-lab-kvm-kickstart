#!/usr/bin/env bash
# Installs the KVM/libvirt stack on an Ubuntu host for the RHCSA lab.
set -euo pipefail

echo "[1/4] Installing packages..."
sudo apt update
sudo apt install -y qemu-system-x86 libvirt-daemon-system libvirt-clients \
    virtinst bridge-utils libosinfo-bin cpu-checker shellcheck

echo "[2/4] Enabling libvirt..."
sudo systemctl enable --now libvirtd 2>/dev/null || sudo systemctl enable --now libvirtd.socket

echo "[3/4] Adding ${USER} to libvirt and kvm groups..."
sudo usermod -aG libvirt,kvm "${USER}"

echo "[4/4] Done. Log out and log in again (or run: newgrp libvirt) for group changes."
