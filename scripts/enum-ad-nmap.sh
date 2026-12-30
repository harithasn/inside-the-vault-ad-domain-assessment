#!/usr/bin/env bash
set -euo pipefail

TARGET="${1:-192.168.75.144}"
OUT_DIR="artifacts/nmap"
mkdir -p "${OUT_DIR}"

echo "[*] Pinging ${TARGET}..."
ping -c 4 "${TARGET}"

echo "[*] TCP port scan..."
nmap "${TARGET}" -oN "${OUT_DIR}/tcp-ports.nmap"

echo "[*] Service/version scan..."
nmap -sV "${TARGET}" -oN "${OUT_DIR}/service-versions.nmap"

echo "[*] SMB protocol enumeration..."
nmap -p 445 --script smb-protocols "${TARGET}" -oN "${OUT_DIR}/smb-protocols.nmap"

echo "[*] SMB OS discovery..."
nmap -p 445 --script smb-os-discovery "${TARGET}" -oN "${OUT_DIR}/smb-os-discovery.nmap"

echo "[*] LDAP Root DSE query..."
nmap -p 389 --script ldap-rootdse "${TARGET}" -oN "${OUT_DIR}/ldap-rootdse.nmap"

echo "[*] Enumeration complete. Results saved to ${OUT_DIR}/"
