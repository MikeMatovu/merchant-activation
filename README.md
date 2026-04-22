# Merchant Activation Tracker

A lightweight Rails 8 prototype that helps newly onboarded merchants complete their activation checklist, and gives internal teams visibility into where merchants are getting stuck.

## What it does

**Merchants** access a personal checklist via a unique token URL (`/merchants/:token`). They can:
- See their activation progress with a visual progress bar
- Mark steps complete
- Flag when they're stuck with an optional note

**Internal teams** visit `/dashboard` to see:
- Summary stats (total, activated, stuck, in progress)
- A table of all merchants with progress, status badges, days since onboarding, and which step they're stuck on
- One-click links to each merchant's checklist

## Setup

```bash
# Install dependencies
bundle install

# Set up the database and seed it with sample data
bin/rails db:setup

# Start the server (also compiles Tailwind CSS)
bin/dev
```

Visit `http://localhost:3000` — it redirects to the dashboard.

To view a specific merchant's checklist, grab their token from the dashboard link or run:

```bash
bin/rails runner "Merchant.all.each { |m| puts \"#{m.name}: /merchants/#{m.token}\" }"
```

## Tech stack

- **Rails 8.1** with SQLite
- **Tailwind CSS v4** via `tailwindcss-rails` (compiled via `bin/dev`)
- **Hotwire/Turbo** for form submissions (no page-reload JS framework needed)
- No authentication — merchants are identified by a URL-safe random token

## Trade-offs and what's next

**Decisions made for simplicity:**
- Token-in-URL auth is fine for a prototype but would need a real auth layer (magic link email, OAuth) in production
- No pagination — a production dashboard would need it past ~100 merchants
- Steps are global (same list for all merchants). A real system would likely want per-merchant or per-plan step sets
- `fully_activated?` counts all required steps regardless of order. A more guided flow might enforce sequential completion
- The "stuck" state is a boolean flag. In production you'd want a dedicated support workflow — e.g., routing stuck notes to a helpdesk queue or triggering a proactive outreach sequence

**What I'd build next with more time:**
1. **Email notifications** — alert internal teams when a merchant flags stuck; send nudges after N days of inactivity
2. **Activation metrics** — funnel drop-off analytics per step, average time-to-activate, cohort comparisons
3. **Admin actions** — let internal team mark steps on behalf of a merchant, add notes, or reassign stuck states
4. **Audit trail** — timestamp every status change for support and compliance
5. **Authentication** — magic-link email for merchants, SSO for internal team


## Screenshots

### Dashboard view

![alt text](image.png)


### Merchant details view

![alt text](image-1.png)