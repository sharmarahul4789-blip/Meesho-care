# Meesho Care — Deployment Guide

A Material 3 Flutter prototype of an internal employee support platform.
Everything runs on dummy in-memory data (see `GOOGLE_SHEETS_BACKEND.md` for
the optional Google Sheets backend).

**Demo logins** (Employee ID · Mobile):
- `MEE10482` · `9876543210` (Rahul)
- `MEE10963` · `9812345678` (Priya)
- `MEE11207` · `9900112233` (Arjun)
- `MEE11550` · `9765432109` (Sneha)

---

## Option A — Instant, zero install (share a link in 2 minutes)

1. Open **https://zapp.run** (or https://dartpad.dev).
2. Paste the entire contents of `lib/main.dart`.
3. Zapp gives you a shareable URL of the running app — send that link to anyone.

Best for demos/reviews. No account, no build tools.

## Option B — Free hosted website via GitHub Pages (recommended)

This repo already contains the auto-deploy workflow
(`.github/workflows/deploy.yml`). You only push; GitHub builds and hosts it.

1. Create a new repository on GitHub (e.g. `meesho-care`).
2. From this folder, run:
   ```bash
   git init
   git add .
   git commit -m "Meesho Care prototype"
   git branch -M main
   git remote add origin https://github.com/<your-username>/meesho-care.git
   git push -u origin main
   ```
3. Wait for the **Actions** tab job to finish (~3–4 min). It creates a
   `gh-pages` branch with the built site.
4. In the repo: **Settings → Pages → Source: Deploy from a branch →
   Branch: `gh-pages` / root → Save**.
5. Your app is live at:
   `https://<your-username>.github.io/meesho-care/`

Every future push to `main` redeploys automatically.

## Option C — Firebase Hosting (nicer URL, needs Flutter installed locally)

```bash
flutter create . --platforms web   # one time, adds web/ folder
flutter build web --release
npm install -g firebase-tools
firebase login
firebase init hosting              # public directory: build/web, SPA: yes
firebase deploy
```

## Option D — Android APK to share on WhatsApp/phones

```bash
flutter create . --platforms android   # one time
flutter build apk --release
# APK at: build/app/outputs/flutter-apk/app-release.apk
```

---

## Notes

- Data is **in-memory**: complaints reset when the page reloads. Wire the
  Google Sheets backend (see `GOOGLE_SHEETS_BACKEND.md`) for persistence and
  for HR status updates via a sheet dropdown.
- This prototype contains demo employee data hardcoded in
  `lib/main.dart` (`employeeDirectory`). Replace with your real list — or the
  Sheets `Employees` tab — before sharing broadly.
- Complaints are sensitive data. For anything beyond a demo, add real
  authentication and a proper backend before collecting actual reports.
