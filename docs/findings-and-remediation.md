# Findings and Remediation Guide

| Area | Observation | Priority | Defensive Recommendation |
|---|---|---|---|
| Domain Password Policy | Minimum length `7` with complexity enabled | High | Raise minimum password length (e.g., 14+ characters) and enforce fine-grained policies for privileged accounts |
| SMB Share Permissions | `C:\shared` exposed on DC | Medium–High | Restrict share and NTFS ACLs to least privilege; avoid hosting general file shares on Domain Controllers |
| Administrative Hygiene | Interactive `DOMAIN\Administrator` + browser usage on DC | High | Use PAWs/jump hosts; disable routine web browsing on Domain Controllers |
| Endpoint Telemetry & Auditing | Unexplained `payload` process (`PID 5228`), PowerShell/cmd shells | High | Enable Process Creation (4688 with command line), PowerShell Script Block Logging (4104), and EDR blocking |
| Snapshot Consistency | PsInfo vs. Idle elapsed time variance | Low | Capture telemetry from centralized SIEM/EDR agents with synchronized NTP timestamps |
