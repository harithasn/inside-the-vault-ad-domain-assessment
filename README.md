# Inside the Vault: Cracking the Code of Corporate Domain Secrets

Course-end cybersecurity capstone project by **Haritha S Nair** (`harithasarachandran@gmail.com`), simulating an authorized Active Directory domain assessment and defensive investigation workflow for **NetSysCorp** (`domain.com`) using **Windows Server 2022**, **Kali Linux**, **Nmap**, **RPC (`rpcclient`)**, **Metasploit Framework (`v6.4.135-dev`)**, **Sysinternals AD Explorer**, **PsTools**, AI-assisted log correlation, and **VirusTotal**.

> **Authorized Lab Scope:** For educational, lab-simulation, and defensive security analysis in isolated environments only. No binary payloads or credentials are included in this repository.

## Repository Structure

```text
inside-the-vault-ad-domain-assessment/
├── README.md
├── LICENSE
├── .gitignore
├── docs/
│   ├── lab-walkthrough.md
│   ├── findings-and-remediation.md
│   └── ai-triage-prompt.md
└── scripts/
    ├── enum-ad-nmap.sh
    └── collect-pstools.ps1
```

## Environment Snapshot

| Component | Role / Details |
|---|---|
| Domain Controller | `WIN-5AH7UHI1GAB.domain.com` (`192.168.75.144`, Base DN `DC=domain,DC=com`) |
| Kali Linux Attacker VM | `192.168.75.135` |
| Controlled Insider Account | `DOMAIN\johnson` (low-privilege baseline user) |
| SMB Dialects Observed | `2.0.2`, `2.1`, `3.0`, `3.0.2`, `3.1.1` |
| Password Policy (`getdompwinfo`) | Minimum length `7`, `DOMAIN_PASSWORD_COMPLEX` |
| Payload Sample (`payload.exe`) | SHA-256 `c6350e1a6903fd0199c2e9ff138f0ac294090026fd5aeb9f3a032f677bd9f` (45/71 VT detections) |

## Quick Start

```bash
chmod +x scripts/enum-ad-nmap.sh
./scripts/enum-ad-nmap.sh 192.168.75.144
```
