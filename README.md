# Team Project – Sistem Operasi 2026

## 1. Project Overview

## 1. Project Overview

This repository contains our team's end-to-end Linux infrastructure implementation for the Operating Systems Practicum (UK5 Team-Based Project, Milestones 2 and 3 through final handover). Rather than configuring servers by hand, everything is codified into idempotent Bash scripts (`deploy.sh` and numbered modules under `scripts/`) that can be executed repeatedly without leaving duplicate entries or configuration drift.

Across the stack, services are separated by tier and privilege boundary: Nginx acts as the front-facing gateway forwarding traffic to a dedicated non-login `webapp` backend managed by a sandboxed `systemd` unit, while database access stays isolated away from public exposure. The setup also incorporates automated security hardening, configuration file integrity checks, log rotation, health verification, and resilience against forced process kills and fault injection, culminating in zero-touch replication on a clean virtual machine.
### Team Members

| No. | Name | Role | Responsibilities / Files |
| :--- | :--- | :--- | :--- |
| 1 | Nama Anggota 1 | Integrator & Master Installer | `deploy.sh`, integration, Git branches and merges |
| 2 | Nama Anggota 2 | User & Dependency Provisioning | `scripts/01_setup_users.sh`, `scripts/02_install_deps.sh`, `env.example` |
| 3 | Nama Anggota 3 | Security & Network Hardening | `scripts/03_configure_sec.sh`, `configs/database.cnf`, firewall & integrity check |
| 4 | Nama Anggota 4 | Systemd & Gateway Service | `systemd/webapp.service`, `configs/nginx.conf`, `app/` |
| 5 | Nama Anggota 5 | QA, Testing & Documentation | `tests/health_check.sh`, `RUNBOOK.md`, peer audit & chaos testing |
