# GoalSync — Goal Setting & Tracking Portal

A fully functional, single-file web portal for in-house employee goal setting, approval, and quarterly tracking. Built for the AtomQuest Hackathon 1.0 problem statement.

---

## 🚀 Live Demo

Deploy on Railway or GitHub Pages and share the URL with evaluators.  
Default credentials are role-based — use the **Switch Role** button in the top bar to switch between:

| Role | Demo User | Access |
|------|-----------|--------|
| Employee | Priya Sharma | Create goals, log quarterly achievements |
| Manager (L1) | Rajan Mehta | Approve goals, conduct check-ins |
| Admin / HR | HR Admin | Cycle management, audit trail, unlock goals |

---

## ✅ Features Implemented

### Phase 1 — Goal Creation & Approval
- Employee goal sheet creation with Thrust Area, UoM, Target, and Weightage
- System-enforced validation: total weightage = 100%, min 10% per goal, max 8 goals
- Manager (L1) approval workflow with inline editing
- Goal locking on approval — no edits without Admin intervention
- Shared / departmental goal push by manager to multiple employees
- Recipients can adjust weightage only; title and target are read-only

### Phase 2 — Achievement Tracking & Quarterly Check-ins
- Quarterly achievement logging (Q1 and Q2) per goal
- Status selection: Not Started / On Track / Completed
- Manager check-in module with Planned vs Actual view and structured comment logging
- System-computed progress scores per UoM type (Min/Max Numeric, %, Timeline, Zero-based)
- Quarterly check-in schedule enforced: May → July → October → January → March/April

### Reporting & Governance
- Achievement Report export as CSV (all employees × all goals × actuals)
- Completion Dashboard: real-time Q1/Q2 check-in status per employee
- Audit Trail: logs all changes made after goal lock date

### Admin Controls
- Cycle configuration (dates for all five phases)
- Goal unlock with mandatory reason capture (logged to audit trail)
- User management table with role editing and Azure AD sync button

---

## 🏗️ Architecture

```
GoalSync
├── index.html        ← Entire application (HTML + CSS + JS, no build step)
├── README.md
├── Dockerfile        ← For Railway deployment
└── railway.toml      ← Railway configuration
```

**Technology choices:**
- **Frontend:** Vanilla HTML/CSS/JS — zero dependencies, zero build tools
- **Fonts:** Google Fonts (Syne + DM Sans) loaded via CDN
- **State:** In-memory JavaScript object (demo data pre-seeded)
- **Hosting:** Any static file server — GitHub Pages, Railway, Netlify, Vercel

> For production, replace the in-memory STATE with a backend API (Node/Express + PostgreSQL recommended).

---

## 🛠️ Local Development

No build step required. Just open the file:

```bash
# Option 1 — open directly
open index.html

# Option 2 — serve with Python
python3 -m http.server 8080
# visit http://localhost:8080

# Option 3 — serve with Node
npx serve .
# visit http://localhost:3000
```

---

## 🚢 Deploy on Railway

### One-click via GitHub

1. Push this repo to GitHub
2. Go to [railway.app](https://railway.app) → **New Project** → **Deploy from GitHub repo**
3. Select your repository
4. Railway auto-detects the `Dockerfile` and deploys

### Manual via Railway CLI

```bash
npm install -g @railway/cli
railway login
railway init
railway up
```

Your app will be live at `https://<project-name>.up.railway.app`

---

## 🌐 Deploy on GitHub Pages

```bash
# Push to GitHub, then enable Pages:
# Settings → Pages → Source: Deploy from branch → main → / (root)
```

Your app will be live at `https://<username>.github.io/<repo-name>/`

---

## 📊 Evaluation Coverage

| # | Parameter | Coverage |
|---|-----------|----------|
| 1 | Functionality | End-to-end: employee creates goals → manager approves → check-ins logged |
| 2 | Adherence to BRD | All Phase 1 & Phase 2 requirements, all validation rules enforced |
| 3 | User Friendliness | Role-based navigation, inline validation, progress meters, toast feedback |
| 4 | Presence of Bugs | Validation on all forms, min/max guards, edge-case handling |
| 5 | Good-to-Have | Azure AD sync button, shared goals, audit trail, CSV export |
| 6 | Cost Optimisation | Zero server cost on GitHub Pages; single HTML file, no framework |

---

## 🗂️ User Journeys (Demo)

**Employee Journey:**
1. Switch to Employee role → Dashboard shows active goals and check-in timeline
2. Click "My Goals" → add goals with title, thrust area, UoM, target, weightage
3. Submit for approval → weightage validation enforced
4. "Quarterly Updates" → log Q1/Q2 actuals, update status

**Manager Journey:**
1. Switch to Manager role → "Goal Approvals" shows pending queue
2. Click Review → edit targets/weightages inline → Approve or Return for rework
3. "Check-ins" → view Planned vs Actual → add structured check-in comment
4. "Push Shared Goal" → push departmental KPI to selected employees

**Admin Journey:**
1. Switch to Admin role → dashboard shows org-wide stats and completion rates
2. "Cycle Management" → configure all five check-in windows
3. "Audit Trail" → see all post-lock changes
4. "User Management" → edit roles, unlock goals (with reason capture)
5. Export Achievement Report as CSV

---

## 📄 License

Built for AtomQuest Hackathon 1.0. Demo use only.
