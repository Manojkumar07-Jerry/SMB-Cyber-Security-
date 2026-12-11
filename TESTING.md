# SMB CyberGuard — Testing & Verification Guide

## 1. Automated Backend Integration Test Suite

Run the pytest suite in `backend/`:

```powershell
cd backend
.\.venv\Scripts\python.exe -m pytest -v
```

### Covered Scenarios in `backend/tests/test_api.py`

1. **Health Check (`test_health`)**: Verifies `/api/health` returns `200 OK`.
2. **Demo Session & Dashboard Calculations (`test_demo_login_and_dashboard_calculations`)**:
   - Launches `/api/auth/demo` without registration.
   - Confirms `ABC Technologies Pvt. Ltd.` (`is_demo=True`).
   - Verifies exact calibrated metrics: Overall Score `68/100` (`Needs Improvement`), category scores (`80, 60, 70, 55, 65, 75`), `3` Critical Risks, `5` High Risks, `8` Medium Risks, `15` Registered Devices, `2` Monitored Websites, `20` Employees, `6` Pending Actions, `75%` Awareness.
3. **Login & Role-Based Access Control (`test_login_with_demo_credentials_and_rbac`)**:
   - Logs in as `admin@abc-demo.example` (`BUSINESS_ADMIN`) and `employee@abc-demo.example` (`EMPLOYEE`).
   - Confirms `EMPLOYEE` role receives `403 Forbidden` on administrative mutations (`POST /api/employees`).
4. **Registration, Tenant Isolation & Password Reset (`test_registration_isolation_and_password_reset`)**:
   - Registers a brand-new organization (`Vance Financial Group`) and confirms it has `0` demo records (strict multi-tenant isolation).
   - Executes `/api/auth/forgot-password` and `/api/auth/reset-password` and logs in with the new password.
5. **End-to-End Demo Modules & Reset (`test_all_demo_modules_and_reset`)**:
   - Authorized domain enforcement (`authorized=False` rejected with `400`; `authorized=True` produces scan + findings).
   - Employee CRUD (`POST`, `PATCH` recalculating MFA risk, `DELETE`).
   - Network unknown device simulation (`POST /api/network/simulate-event` increments devices and generates investigation alert).
   - Vulnerability status resolution & Risk score calculation (`0.35*100 + 0.30*80 + 0.20*90 + 0.15*100 = 92`).
   - Phishing Awareness 10-question quiz retrieval and submission (`POST /api/training/courses/{id}/submit`).
   - CyberGuard AI database-grounded response (`POST /api/ai/chat`).
   - Official PDF generation (`POST /api/reports/generate` + `GET /api/reports/{id}/pdf` returning `%PDF` payload).
   - Demo Reset (`POST /api/demo/reset`) restoring `ABC Technologies Pvt. Ltd.` back to `68/100`, `20` employees, `15` devices, and `2` websites.

## 2. Frontend Build Verification

```powershell
cd frontend
npm run build
```

Verifies strict TypeScript compilation (`tsc -b`) and Vite production bundling.
