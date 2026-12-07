# Team Project – Sistem Operasi kELOMPOK 3

## 1. Project Overview

This project implements an automated, multi-tier web application deployment system for the Operating Systems Practicum (Milestone 2 & 3 – UK5). The deployment is orchestrated through a single Bash script, `deploy.sh`, which provisions system users, installs dependencies, configures database isolation and firewall rules, applies security hardening, deploys a Python backend as a `systemd` service, and configures Nginx as a reverse proxy.

The system is designed to support Ubuntu/Debian and Rocky/AlmaLinux/RHEL environments, with an emphasis on security, automation, error handling, and idempotency. Running the deployment script multiple times should produce the same final configuration without unnecessary changes or errors.

### Team Members

| No. | Name | Role | Responsibilities / Files |
| :--- | :--- | :--- | :--- |
| 1 | Azka | Integrator & Master Installer | `deploy.sh`, integration, Git branches and merges |
| 2 | Aqlany | User & Dependency Provisioning | `scripts/01_setup_users.sh`, `scripts/02_install_deps.sh`, `env.example` |
| 3 | Celin | Security & Network Hardening | `scripts/03_configure_sec.sh`, `configs/database.cnf`, firewall & integrity check |
| 4 | Nysa | Systemd & Gateway Service | `systemd/webapp.service`, `configs/nginx.conf`, `app/` |
| 5 | Alya | QA, Testing & Documentation | `tests/health_check.sh`, `RUNBOOK.md`, peer audit & chaos testing |
