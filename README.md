# Mansuri Construction — Workers App

Mobile-first worker attendance app for Mansuri Construction (brickwork & plaster, Nashik).
White + blue Apple Liquid Glass theme.

## 4 Sections
1. **Workers** — daily attendance, P (present, then choose project) / A (absent), any date
2. **Projects** — add/delete projects
3. **Workers List** — add/edit/delete workers: name, mobile, daily amount, details, photo; call + WhatsApp links; backup download/import
4. **Weekly Report** — Thursday to Wednesday week, auto-built daily; tap a week for worker-wise present days, project, amount, project-wise summary and total balance; share report on WhatsApp

## Deploy on Vercel
Import this GitHub repo in Vercel (Add New → Project → Import). No build settings needed — static site, root directory.

## Data
v1 stores data in the phone browser (localStorage) with backup export/import in Workers List tab.
Cloud sync (same data on every phone) is the next step once a database is connected.
