# ⚡ NextOps Industrial — 3-Tier Azure VM Deployment & CI/CD

End-to-end **Azure VM deployment**, **Nginx configuration**, and **Azure DevOps YAML CI/CD pipeline** orchestration for the **NextOps Industrial** (660 MW Thermal Power Generation Digital Twin) 3-tier platform.

<div align="center">

<img src="./assets/nextops-dashboard.jpg" alt="NextOps Industrial Dashboard live on Azure VM" width="49%" />
<img src="./assets/nextops-pipeline.jpg" alt="Azure DevOps CI/CD Pipeline passing BUILD and DEPLOYMENT stages" width="49%" />

</div>

---

## 🔗 Upstream Source Repositories

| Tier | Repository | Tech Stack | Port |
|---|---|---|---|
| **Frontend UI** | [`devopsinsiders/nextops-dashboard`](https://github.com/devopsinsiders/nextops-dashboard) | React 19 · TypeScript · Vite 8 · Tailwind CSS · Nginx · Docker | `80` (HTTP) |
| **Backend API** | [`devopsinsiders/nextops-query-service`](https://github.com/devopsinsiders/nextops-query-service) | Python · FastAPI · Docker | `8000` (API) |
| **Database** | [`devopsinsiders/nextops-database`](https://github.com/devopsinsiders/nextops-database) | PostgreSQL (`pgcrypto`, `telemetry` & `alarms` schemas; VM IaaS or Azure Database for PostgreSQL – Flexible Server PaaS) | `5432` (DB) |

---

## 🧭 Architecture Overview

```mermaid
flowchart LR
    User([User / Browser]) -->|:80 HTTP| FE["Frontend Azure VM\nNginx + React/Vite Build"]
    FE -->|:8000 API| BE["Query Service Azure VM\nPython FastAPI"]
    BE -->|:5432 TCP| DB[("PostgreSQL\nIaaS VM or Azure Flexible Server")]
    ADO["Azure DevOps Pipelines\nBUILD → DEPLOYEMENT"] -.->|deploy dist artifact| FE
```

---

## 🔐 Azure NSG Port Matrix

| Port | Protocol | Tier | Purpose |
|---|---|---|---|
| `22` | TCP | All VMs | SSH administration (restrict to trusted IP/Bastion) |
| `80` | TCP | Frontend VM | Nginx serving the compiled React/Vite UI |
| `8000` | TCP | Backend VM | FastAPI Telemetry Query Service |
| `5432` | TCP | Database VM / PaaS | PostgreSQL connectivity (restrict to Backend subnet/IP) |

---

## 📂 Repository Structure

```text
next-ops/
├── assets/
│   ├── nextops-dashboard.jpg      # Live 660 MW Digital Twin screenshot
│   └── nextops-pipeline.jpg       # Azure DevOps CI/CD passing run (#20261223.3)
├── azure-pipelines.yml            # 2-stage Azure DevOps YAML pipeline (BUILD -> DEPLOYMENT)
├── nginx/
│   └── nextops.conf               # Production Nginx static hosting + SPA fallback
├── scripts/
│   ├── setup-frontend-vm.sh       # Ubuntu Node.js 20 LTS + Nginx bootstrap
│   ├── setup-backend-vm.sh        # Ubuntu Python venv + FastAPI bootstrap
│   └── setup-db-vm.sh             # Ubuntu PostgreSQL bootstrap notes
├── .env.example
├── .gitignore
└── README.md
```

---

## 🚀 Azure DevOps CI/CD Pipeline (`azure-pipelines.yml`)

- **Stage 1 — `BUILD` (37s):** Installs Node.js 20 LTS, runs `npm ci && npm run build`, publishes the compiled `dist/` folder as a pipeline artifact.
- **Stage 2 — `DEPLOYEMENT` (34s):** Downloads the build artifact and deploys static files to `/var/www/html` on the Azure Ubuntu VM, reloading Nginx cleanly.
- **Total run time:** `1m 33s` (Run `#20261223.3` on `main`).

---

## 👨‍💻 Deployed & Maintained By

**Yogesh Kumar** — Senior Cloud DevOps Engineer  
[GitHub](https://github.com/yogesdev99) · [LinkedIn](https://www.linkedin.com/in/yogesh-kumar)
