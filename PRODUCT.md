# Merchant Activation Tracker — Product & Delivery Document

## Problem

Newly onboarded merchants often stall silently after setup. Without a structured checklist, merchants miss key steps and internal teams have no visibility into where drop-off is happening or who needs help.

## Solution

A lightweight activation tracker with two surfaces:

- **Merchant view** — a personal checklist the merchant works through at their own pace, with the ability to flag when they are stuck and leave a note explaining the blocker.
- **Internal dashboard** — a single-page view of all merchants showing progress, status, and stuck signals so the support team can intervene proactively.

---

## Users

| User | How they access it | What they can do |
|---|---|---|
| Merchant | `/merchants/:token` — unique URL sent on onboarding | View checklist, mark steps complete, flag stuck with a note |
| Internal team | `/dashboard` | See all merchants, progress, status, and stuck reasons |

There is no login. Merchants are identified by a URL-safe random token (`SecureRandom.urlsafe_base64`) embedded in their link.

---

## Activation Steps

Steps are global and ordered. Steps 1–4 are required; step 5 is optional. A merchant is considered **Activated** once all required steps are complete.

| # | Step | Required |
|---|---|---|
| 1 | Complete your business profile | Yes |
| 2 | Add your first product or service | Yes |
| 3 | Connect a payment method (MTN / Airtel Mobile Money) | Yes |
| 4 | Process a test transaction | Yes |
| 5 | Invite a team member | No |

---

## Data Model

```
Merchant
  name, email, business_name
  token (unique, URL-safe random, set on create)
  onboarded_at

ActivationStep
  title, description
  position (display order)
  required (boolean)

MerchantStep  [join table]
  merchant_id, activation_step_id
  status      enum: pending | completed  (default: pending)
  stuck       boolean  (default: false)
  stuck_note  string   (optional)
  completed_at datetime
```

---

## Routes

| Verb | Path | Description |
|---|---|---|
| `GET` | `/` | Redirects to `/dashboard` |
| `GET` | `/dashboard` | Internal team overview |
| `GET` | `/merchants/:token` | Merchant's checklist |
| `POST` | `/merchants/:token/steps/:id/complete` | Mark a step complete |
| `POST` | `/merchants/:token/steps/:id/stuck` | Flag a step as stuck |

---

## Merchant Statuses

| Status | Condition |
|---|---|
| **Activated** | All required steps completed |
| **Stuck** | Not activated and at least one step flagged stuck |
| **In Progress** | Not activated, not stuck, at least one step completed |
| **Not Started** | No steps completed |

---

## Stack & Delivery

| Concern | Choice |
|---|---|
| Framework | Rails 8.1, SQLite |
| Styling | Tailwind CSS v4 via `tailwindcss-rails` |
| JS | Hotwire / Turbo (no SPA framework) |
| Auth | Token-in-URL (no login required) |
| Background jobs | None |
| External services | None |

### Setup

```bash
bundle install
bin/rails db:setup   # creates DB, runs migrations, seeds sample data
bin/dev              # starts Rails + Tailwind watcher
```

Visit `http://localhost:3000` → redirects to the dashboard.

### Seed data (6 sample merchants)

| Merchant | Business | Status |
|---|---|---|
| Nakato Fatuma | Kabaka Garments | Activated |
| Ssekandi Robert | Rolex Masters | Stuck (step 2) |
| Nakirya Proscovia | Green Leaf Produce | Stuck (step 3) |
| Kiggundu Ivan | Kampala Electronics | In Progress (3/5) |
| Nabirye Doreen | Nile Crafts & Gifts | In Progress (2/5) |
| Wasswa Daniel | Boda Connect Uganda | Not Started |

---

## Trade-offs

**Kept simple intentionally:**
- Token-in-URL is sufficient for a prototype but is not secure enough for production — a magic-link email flow or OAuth would replace it.
- Steps are global (one list for all merchants). A production system would likely support per-plan or per-category step sets.
- The dashboard reruns model queries per merchant on each page load. With more merchants, a single aggregation query or a materialized status column would be needed.
- No sequential step enforcement — merchants can complete step 4 before step 2. Enforcing order is a UX decision deferred to product.

---

## What's Next

1. **Email notifications** — alert the support team when a merchant flags stuck; send nudge emails after N days of inactivity on a required step.
2. **Admin actions** — let internal staff complete a step on a merchant's behalf, reassign stuck states, or add internal notes.
3. **Activation funnel analytics** — track drop-off rate per step, median time-to-activate, cohort comparisons by onboarding date.
4. **Audit trail** — log every status change with a timestamp and actor for support and compliance.
5. **Authentication** — magic-link email for merchants, SSO (Google Workspace) for internal team.
6. **Pagination + search** — necessary once merchant count grows past ~50.
