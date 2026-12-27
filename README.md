# Rayu Type — Fonts & Type Specimen

The official **Rayu** typefaces by RayuCode: the Rayu Custom type specimen page plus downloadable font files — a single, self-contained static site for previewing, testing, and downloading the fonts.

## Fonts

- **Rayu Custom v1.200** — the RayuCode brand display typeface. Monochrome TrueType with installable embedding (fsType 0), full Latin + Khmer sign coverage (។ U+17D4, ៖ U+17D6), baseline-aligned punctuation.
  - `RayuCustom-Regular.ttf` — TrueType font for desktop use
  - `RayuCustom-Regular.woff` — WOFF font for the web
- **Rayu Custom Color v1.200** — optional web colour companion (COLR v0 + CPAL v1, cyan accent #35c9e6). The monochrome Regular remains the primary, fully editable font.
  - `RayuCustom-Color.ttf` — COLR/CPAL TrueType for supported browsers & design tools
  - `RayuCustom-Color.woff` — WOFF font for the web
- **Rayu Khmer v2.320** — the Khmer companion to Rayu Custom (543 glyphs, Khmer U+1780–U17FF, SIL OFL 1.1). Rayu-traced base consonants and numerals sit on the Kantumruy Pro Regular skeleton (GSUB/GPOS/GDEF preserved), while dependent vowels, diacritics, coeng subscripts, symbols and other components use genuine Kantumruy Pro Bold outlines. The preserved layout data drives Khmer shaping (coeng subscripts, pre-base vowels, stacked signs) in OpenType-aware apps and browsers that support Khmer shaping. Latin is copied from Rayu Custom v1.200.
  - `khmer/RayuKhmer-Regular.ttf` — installable TrueType font
  - `khmer/RayuKhmer-Regular.woff` — WOFF font for the web
  - `khmer/install-fonts.sh` — macOS installer (with backup)
  - `khmer/OFL.txt`, `khmer/README.md` — license + install notes (macOS, Windows, Word, web; Google Docs on the web cannot load local font files)

### Install (desktop)

1. Download `RayuCustom-Regular.ttf` (and optionally `RayuCustom-Color.ttf`).
2. macOS: double-click the file and choose **Install Font**.
3. Windows: right-click the file → **Install for all users**.
4. Linux: copy to `~/.local/share/fonts/` and run `fc-cache -f`.

## What's inside

- `index.html` — the type specimen page (fully self-contained, zero build step)
- `RayuCustom-Regular.ttf` — Rayu Custom Regular, TrueType font for desktop use
- `RayuCustom-Regular.woff` — Rayu Custom Regular, WOFF font for the web
- `RayuCustom-Color.ttf` — Rayu Custom Color, COLR v0 + CPAL v1 colour font (optional web companion)
- `RayuCustom-Color.woff` — Rayu Custom Color, WOFF font for the web
- `khmer/` — Rayu Khmer v2.320: `RayuKhmer-Regular.ttf` / `.woff`, `install-fonts.sh`, `OFL.txt`, `README.md`
- `vercel.json` — static hosting configuration for Vercel

## Features

- Rayu Custom type specimen with live tester and glyph/specimen sections
- Display vs. UI pairing: headings and specimens use Rayu Custom (Latin) and Rayu Khmer v2.320 (Khmer) as display faces, while UI and reading text uses the system sans for English and embedded Kantumruy Pro (OFL) for Khmer
- Bilingual UI (English / ខ្មែរ) with an instant language toggle
- One-click font downloads: Rayu Custom, Rayu Custom Color, and Rayu Khmer v2.320 (TTF / WOFF)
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
