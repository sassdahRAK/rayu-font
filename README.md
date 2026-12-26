# Rayu Custom — Type Specimen

The official **Rayu Custom** typeface specimen page: a single, self-contained static site for previewing, testing, and downloading the Rayu Custom font.

## What's inside

- `index.html` — the type specimen page (fully self-contained, zero build step)
- `RayuCustom-Regular.ttf` — Rayu Custom Regular, TrueType font for desktop use
- `RayuCustom-Regular.woff` — Rayu Custom Regular, WOFF font for the web
- `vercel.json` — static hosting configuration for Vercel

## Features

- Rayu Custom type specimen with live tester and glyph/specimen sections
- Khmer + English pairing: the page embeds Kantumruy Pro (OFL) for Khmer text alongside Rayu Custom for Latin
- Bilingual UI (English / ខ្មែរ) with an instant language toggle
- One-click font downloads: `RayuCustom-Regular.ttf` and `RayuCustom-Regular.woff`
- Works offline: fonts, logo, and all page assets are embedded or locally hosted — no external requests

## Deploy on Vercel

This is a **zero-build static site** — `index.html` sits at the repository root and is served as-is.

### Dashboard (recommended)

1. Go to [vercel.com/new](https://vercel.com/new) → **Add New → Project**
2. **Import** this GitHub repository
3. Framework Preset: **Other**
4. Leave **Build Command** and **Output Directory** empty (Root Directory: `./`)
5. Click **Deploy**

### CLI (optional)

```bash
npx vercel
```

Run from the repository root and follow the prompts.
