# Rayu Khmer — Regular (v2.300)

`RayuKhmer-Regular.ttf` / `RayuKhmer-Regular.woff` is the Khmer companion to
**Rayu Custom** (the RayuCode Latin typeface). The Khmer letterforms were
traced from the Rayu Khmer brand sheets and built on the Kantumruy Pro
Regular skeleton (GSUB/GPOS/GDEF preserved) so that Khmer shaping — coeng
subscripts, pre-base vowels, stacked signs and post forms — works in every
OpenType-aware app. Latin is copied from `RayuCustom-Regular.ttf` v1.200.

| Property | Value |
| --- | --- |
| Family / style | Rayu Khmer · Regular |
| PostScript name | RayuKhmer-Regular |
| Version | 2.300 |
| Units per em | 1000 (hhea asc/desc 980 / −420; usWin 985 / 468) |
| fsType | 0 (installable embedding) |
| Coverage | Khmer U+1780–U17FF (114 assigned codepoints, incl. ។ ៕ ៖ ៛ ៜ ៗ, divination numerals U+17F0–17F9), Latin A–Z a–z, digits, punctuation `.,:;!?` |
| cmap | format 4 + format 12 (Unicode BMP + full) |
| Layout | GSUB (55 lookups), GPOS (10 lookups), GDEF — scripts `khmr`, `latn`, `DFLT` |
| License | SIL Open Font License 1.1 — see `OFL.txt` |

## Install

### macOS
From this folder:

```bash
./install-fonts.sh
```

The script backs up an already-installed `~/Library/Fonts/RayuKhmer-Regular.ttf`
to `/Users/mac/.rayu/scratch/font-backup/RayuKhmer-Regular.ttf.bak` and copies
the new font into `~/Library/Fonts`. Manual alternative:

1. Double-click `RayuKhmer-Regular.ttf`.
2. In **Font Book** press **Install Font** (or drag it onto *User* in Font Book).

### Windows
1. Right-click `RayuKhmer-Regular.ttf` → **Install for all users** (or **Install**).
2. Or copy it to `C:\Windows\Fonts` (all users) / `%LOCALAPPDATA%\Microsoft\Windows\Fonts` (current user).

### Google Docs / Google Slides
1. In Google Docs choose **File → Settings → Add fonts**.
2. In **Upload** select `RayuKhmer-Regular.ttf`.
3. The font appears as **Rayu Khmer** in the font menu (if it doesn't, reload the document).

### Microsoft Word / PowerPoint
- After installing (Windows or macOS above), restart Word; **Rayu Khmer** appears in the font list for both Khmer and Latin text.
- On macOS Word can also use fonts from `~/Library/Fonts` immediately.

### Web
```css
@font-face {
  font-family: "Rayu Khmer";
  src: url("RayuKhmer-Regular.woff") format("woff"),
       url("RayuKhmer-Regular.ttf") format("truetype");
  font-weight: 400;
  font-style: normal;
}
```

## Files

| File | Description |
| --- | --- |
| `RayuKhmer-Regular.ttf` | installable TrueType font (543 glyphs) |
| `RayuKhmer-Regular.woff` | web font (same data, WOFF 1.0) |
| `install-fonts.sh` | macOS installer with backup |
| `OFL.txt` | SIL Open Font License 1.1 (Kantumruy Pro / Rayu modification) |
| `trace_khmer.py` | stage 1: trace `image*.png` brand sheets → `glyphs.json`, `glyph_bounds.json`, `trace_report.json`, contact sheets |
| `build_khmer.py` | stage 2: assemble the font on the Kantumruy skeleton, audit → `qa/audit_report.json`, `qa/build_info.json` |
| `glyphs.json` | traced outlines (`base` + `accent` SVG path data) per Khmer codepoint |
| `contact_sheet_*.png`, `preview_text.png` | tracer contact sheets |
| `qa/` | QA artifacts: `audit_report.json`, `build_info.json`, `shape_probe.py` + `shaping_report.{json,txt}`, `make_proofs.py` + `harfbuzz_proof_*.png`, `chrome_qa.html` + `chrome_qa.png` |

## Rebuild / verify

```bash
cd "…/text/khmer"
/usr/local/bin/python3.14 trace_khmer.py      # re-trace from the brand PNGs
/usr/local/bin/python3.14 build_khmer.py      # build TTF + WOFF + audit
/Users/mac/.rayu/scratch/khmer-font-venv/bin/python qa/shape_probe.py   # HarfBuzz parity vs Kantumruy
/Users/mac/.rayu/scratch/khmer-font-venv/bin/python qa/make_proofs.py   # reshaped proof sheets
# Chrome screenshot proof:
"/Applications/Google Chrome.app/Contents/MacOS/Google Chrome" \
  --headless=new --disable-gpu --hide-scrollbars --allow-file-access-from-files \
  --window-size=940,1500 --screenshot="$PWD/qa/chrome_qa.png" "file://$PWD/qa/chrome_qa.html"
```

Copy of this font also lives in `brand/RayuKhmer-Regular.ttf` / `.woff`.

## Credits & license

Derived from **Kantumruy Pro** (Copyright 2022 The Kantumruy Pro Project
Authors, https://github.com/googlefonts/kantumruy), © Sovichet Tep, under the
SIL Open Font License 1.1. Khmer outlines traced/generated and modified for
the RayuCode Khmer typeface (2026). Latin from **Rayu Custom** v1.200.
See `OFL.txt` for the full license; the name “Rayu Khmer” is used for this
modified version, not the reserved name “Kantumruy”.
