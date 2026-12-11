# Clarisse Umutoni — SQL & Power BI Revenue Cycle Projects

Healthcare billing and revenue cycle professional with experience in credit
balance resolution, accounts receivable, EOB review, denials, and refunds.
Currently Credit Account Coordinator at Children's Healthcare of Atlanta (CHOA).

**Skills:** T-SQL (SQL Server) · Power BI Desktop · Epic · Ace · Emdeon ·
ImageNow · Advanced Excel · HIPAA-compliant payer communication
**Certification:** Certified Patient Financial Services Specialist (CPFS)
**Education:** BS in Health Care Administration, Herzing University

> All data in this repo is synthetic practice data. No real patient data.

---

## Project 1 — Credit Balance Aging

**Question:** Where is the credit balance sitting, and how old is it?

| Payer | Accounts | Total credit balance |
|---|---:|---:|
| Medicare | 17 | $12,405.45 |
| UnitedHealthcare | 14 | $8,601.42 |
| Humana | 12 | $5,838.49 |
| Cigna | 6 | $4,514.53 |
| Blue Cross Blue Shield | 6 | $3,493.25 |
| Aetna | 3 | $1,856.66 |
| **Total** | **58** | **$36,709.80** |

**Finding:** All 58 accounts — 100% of the $36,709.80 — are 91+ days old.

**SQL:** `project1-credit-balance-aging.sql`
SUM / GROUP BY, CASE age buckets, TOP 10

---

## Project 2 — Denial Analysis

**Question:** Which payers and reasons are driving denials?

| Payer | Denials | Total denied |
|---|---:|---:|
| UnitedHealthcare | 25 | $57,811.26 |
| Blue Cross Blue Shield | 26 | $57,730.36 |
| Medicare | 19 | $51,105.88 |
| Aetna | 20 | $49,860.37 |
| Humana | 17 | $48,284.50 |
| Cigna | 13 | $34,403.42 |
| **Total** | **120** | **$299,195.79** |

- Top reason by dollars: **Timely filing — $55,470.20 / 22 denials**
- Top reason by count: Service not covered — 23 denials
- Costliest code: **CO-29 — $68,302.65 / 24 denials**
- Appealed: 56 / 120 (46.7%)

**SQL:** `project2-denial-analysis.sql`
GROUP BY, JOIN to billing accounts, appeals analysis

---

## Project 3 — Denial Recovery Priority List

**Question:** Which unappealed denials should be worked first?

52 unappealed denials of $1,000+, totaling **$150,636.01**.

| Priority | Denials | Total |
|---|---:|---:|
| High (≥ $3,000) | 22 | $84,652.97 |
| Medium ($1,500–$2,999) | 26 | $60,933.28 |
| Low ($1,000–$1,499) | 4 | $5,049.76 |

Top item to work first: **Blue Cross Blue Shield — $4,468.53**

**SQL:** `project3-denial-recovery-priority.sql`
CASE priority tiers, ROW_NUMBER() ranked by payer

---

## Power BI — Credit Balance Dashboard

Power BI Desktop dashboard built from the same data:

1. Credit balance by payer — bar chart
2. Denials by reason — bar chart
3. Denial Recovery Priority List — table, unappealed $1,000+, sorted by amount

---

## Files

| File | What it is |
|---|---|
| `project1-credit-balance-aging.sql` | Project 1 queries |
| `project2-denial-analysis.sql` | Project 2 queries |
| `project3-denial-recovery-priority.sql` | Project 3 queries |
| `billing_accounts.csv` | Synthetic billing data (200 accounts) |
| `denials.csv` | Synthetic denial data (120 denials) |

## Contact

Clarisse Umutoni — cumutoni@gmail.com — Austell, GA
