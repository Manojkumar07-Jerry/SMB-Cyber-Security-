# SMB CyberGuard — Next-Generation Cybersecurity Command Center

> **"See Your Risks. Understand Your Security. Protect Your Business."**

SMB CyberGuard is a full-stack cybersecurity monitoring, risk assessment, and governance SaaS platform built specifically for Small and Medium-sized Businesses.

---

## Architecture & Tech Stack

- **Frontend**: React 19 + TypeScript + Vite + Tailwind CSS + Recharts + Lucide React (`frontend/`)
- **Backend**: Python FastAPI + SQLAlchemy 2.x + Alembic Migrations + ReportLab PDF Engine (`backend/`)
- **Database**: PostgreSQL 16 (Docker / Production) with seamless SQLite local development support
- **Security**: `bcrypt` password hashing, JWT Bearer authentication, Role-Based Access Control (`SUPER_ADMIN`, `BUSINESS_ADMIN`, `EMPLOYEE`), multi-tenant organization isolation, input validation (Pydantic v2), security headers, sliding-window rate limiting, and audit logging.

---

## Key Features & Modules

1. **Public SaaS Landing Page & Instant Demo**:
   - Hero, platform overview, 6 security pillars, workflow, industry solutions, monitoring & AI previews, pricing tiers, FAQ, and **"Explore Live Demo"** without requiring registration.
2. **Authentication & Onboarding**:
   - JWT Login, Organization Registration, Forgot/Reset Password, Organization Onboarding, and User Profile management.
3. **Executive Overview Dashboard**:
   - Animated Security Health Score (`68/100` in demo baseline), 6 weighted category scores, 6 live KPI cards, 6 interactive Recharts visualizations, recent security alerts with detail modal & resolution, and ranked recommended actions.
4. **Website Security Assessment**:
   - Authorized-domain assessment for HTTPS, SSL/TLS validity & expiration, HSTS, Content-Security-Policy, X-Content-Type-Options, and X-Frame-Options with animated scan stages and PDF export.
5. **Employee Security Governance**:
   - Searchable employee directory, department & MFA filters, add/edit/delete employees, per-employee detail page, and zero-credential posture tracking (passwords are never collected).
6. **Network Monitoring & Topology**:
   - Device inventory (15 seeded devices), interactive SVG topology around core gateway, unknown device alerts, and toggleable simulated monitoring feed.
7. **Vulnerability Management Center**:
   - Search/filter/sort findings, assign remediation owners, update statuses, and resolve CVEs.
8. **Interactive Risk Prioritization**:
   - Transparent 0–100 priority formula (`35% Severity + 30% Business Impact + 20% Exposure + 15% Asset Importance`), 4×4 Risk Matrix visualization, and remediation notes.
9. **Backup & Disaster Recovery**:
   - Track backup runs, record failures, schedule recovery tests, and record measured RTO outcomes.
10. **Employee Awareness Portal**:
    - 7 training categories, interactive 10-question Phishing Awareness quiz with instant grading & explanations, and department analytics.
11. **CyberGuard AI Security Assistant**:
    - Floating widget + dedicated chat page grounded strictly in organization database findings (with optional `OPENAI_API_KEY` LLM synthesis).
12. **Report Center (PDF)**:
    - Preview and download official PDF reports across all 7 security categories.

---

## Demo Credentials (Local Demonstration Only)

- **Organization**: `ABC Technologies Pvt. Ltd.` (`IT Services`)
- **Email**: `admin@abc-demo.example`
- **Password**: `CyberDemo@2026`
- **Employee RBAC Test Account**: `employee@abc-demo.example` / `CyberDemo@2026`

> Or simply click **"Explore Live Demo"** on the landing page or **"Explore Demo"** on the login page without registering.

---

## Local Installation & Running

### 1. Backend Setup (FastAPI + Alembic)

```powershell
cd backend
python -m venv .venv
.\.venv\Scripts\activate
pip install -r requirements.txt
alembic upgrade head
python seed_db.py
uvicorn app.main:app --reload --port 8000
```

Swagger API documentation is available at `http://localhost:8000/docs`.

### 2. Frontend Setup (React + Vite)

```powershell
cd frontend
npm install
npm run dev
```

Open `http://localhost:5173` in your browser.

### 3. Docker Compose (PostgreSQL + Backend + Frontend)

```powershell
docker compose up --build
```

- Web UI: `http://localhost:3000`
- Backend API & Swagger: `http://localhost:8000/docs`
- PostgreSQL: `localhost:5432`
