# Rayu Khmer — Regular (v2.320)

`RayuKhmer-Regular.ttf` / `RayuKhmer-Regular.woff` is the Khmer companion to
**Rayu Custom** (the RayuCode Latin typeface). The Khmer base consonants
and numerals were traced from the Rayu Khmer brand sheets and are set on the
Kantumruy Pro Regular skeleton (GSUB/GPOS/GDEF preserved), so Khmer shaping —
coeng subscripts, pre-base vowels, stacked signs and post forms — works in
OpenType-aware desktop apps and browsers that support Khmer shaping.
Dependent vowels, diacritics, coeng subscripts,
punctuation/symbols, independent vowels and the archaic letters use genuine
OFL **Kantumruy Pro Bold** component outlines (weight-matched to the Rayu
bold consonants) because the v2.310 traces of those components were
incomplete/unreliable. Latin is copied from `RayuCustom-Regular.ttf` v1.200.

| Property | Value |
| --- | --- |
| Family / style | Rayu Khmer · Regular |
| PostScript name | RayuKhmer-Regular |
| Version | 2.320 |
| Units per em | 1000 (hhea asc/desc 980 / −420; usWin 1000 / 468) |
| fsType | 0 (installable embedding) |
| Coverage | Khmer U+1780–U+17FF (114 assigned codepoints, incl. ។ ៕ ៖ ៛ ៜ ៗ, divination numerals U+17F0–17F9), Latin A–Z a–z, digits, punctuation `.,:;!?` |
| cmap | format 4 + format 12 (Unicode BMP + full) |
| Layout | GSUB (55 lookups), GPOS (10 lookups), GDEF — scripts `khmr`, `latn`, `DFLT` |
| License | SIL Open Font License 1.1 — see `OFL.txt` |

## Changes in 2.320 (readability fix)

v2.310's landing-page render exposed serious legibility defects: pre-base
vowels (េ ែ ៃ ោ ៅ) and split-vowel pieces had been traced as fragments,
bantoc/robat/etc. were specks, coeng RO appeared as a tiny detached glyph
below-left instead of wrapping the base, and every base letter carried 92u
of extra side bearings. v2.320 fixes those at the source in the builder:

- **Traced Rayu base consonants** U+1780–U+17A2 (except archaic
  U+179D/179E) and **numerals** U+17E0–U+17E9 keep their Rayu brand outlines;
  U+17A3/17A4 (no Kantumruy source) keep their traces too.
- **Dependent vowels, diacritics, symbols, independent vowels U+17A5–17B3**
  and archaic **U+179D/179E** now use genuine Kantumruy Pro Bold outlines
  (matched to Rayu stroke weight) instead of broken traces.
- **Coeng subscripts** (including full-height wrapping forms such as coeng RO
  U+17D2179A, `.full.below`, `.below2`, `.pre2`, `.narrow`) are Kantumruy
  Pro Bold glyphs, so ក្រ wraps left/below ក correctly and subscripts sit at
  the right size and position.
- **Post forms** `.post_` / `.post2_` are rebuilt as the donor's
  wrapping subscript + AA/C5 (`sub` + vowel shifted by sub advance); the
  v2.310 extra squeezed base was removed. Base+AA/C5 and `.less` forms are
  rebuilt from the Rayu base + Bold vowel.
- **Fixed U+178917B6** (NYO + AA) to use the descender NYO outline;
  `uni178917B6.less` uses the descender-less NYO.
- **Advances**: traced consonants are centred in Kantumruy advances instead
  of `width + 184`; a 30u minimum side bearing extends only ក គ រ វ
  (e.g. ក 794→670, គ 661→635, រ 350→322, វ 352→326).
- **GPOS**: every anchor is remapped from the glyph's Kantumruy Regular ink
  box to the final glyph's ink box across all MarkBasePos / MarkMarkPos
  lookups (1,182 of 1,258 coordinates moved; no lookup/class/coverage edits).
- **Divination numerals** U+17F0–U+17F9 remain parametric; U+17D2 (coeng)
  stays an invisible zero-advance glyph. No dotted-circle hiding hacks.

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
Google Docs on the web does **not** accept local font uploads: its font menu
only offers the Google Fonts catalog (plus custom fonts provisioned by a
Google Workspace administrator). For writing in Google Docs / Slides on the
web, use a Google Fonts Khmer family such as Kantumruy Pro or Noto Sans Khmer.
Rayu Khmer can be used in desktop apps that read installed fonts (see above)
and on web pages via `@font-face` (see Web below).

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
| `build_khmer.py` | stage 2: assemble the font on the Kantumruy skeleton + Bold components, remap GPOS anchors, audit → `qa/audit_report.json`, `qa/build_info.json` |
| `glyphs.json` | traced outlines (`base` + `accent` SVG path data) per Khmer codepoint |
| `contact_sheet_*.png`, `preview_text.png` | tracer contact sheets |
| `qa/readability_phrase_88_18.png` | PIL/HarfBuzz before-vs-after proof: `RAYUCODE CUSTOM / អាក្រក់ណាស់` at 88px and 18px (with 3× zoom) |
| `qa/readability_words_before_after.png` | PIL/HarfBuzz before-vs-after proof: all required words + a paragraph |
| `qa/chrome_readability_2320.html` / `.png` | Google Chrome @font-face before-vs-after proof (v2.310 vs v2.320 vs KP Bold), 88px/18px phrase, words, paragraph |
| `qa/RayuKhmer-Regular-v2310.ttf` / `.woff` | archived v2.310 reference used by the before/after proofs |
| `qa/audit_report.json`, `qa/build_info.json` | build/coverage/name/layout audit |
| `qa/polish_audit.py` + `qa/polish_audit.json` | numeric side-bearing/mark-anchor audit |
| `qa/shape_probe.py` + `qa/shaping_report.{json,txt}` | HarfBuzz structural parity vs Kantumruy |
| `qa/make_proofs.py` + `qa/harfbuzz_proof_{words,marks}.png` | reshaped proof sheets |
| `qa/make_readability_proofs.py` | generates the two PIL before/after readability PNGs |
| `qa/chrome_qa.html` + `qa/chrome_qa.png` | general browser QA sheet |

## Rebuild / verify

```bash
cd "…/text/khmer"
/Users/mac/.rayu/scratch/khmer-font-venv/bin/python build_khmer.py
/Users/mac/.rayu/scratch/khmer-font-venv/bin/python qa/shape_probe.py
/Users/mac/.rayu/scratch/khmer-font-venv/bin/python qa/polish_audit.py
/Users/mac/.rayu/scratch/khmer-font-venv/bin/python qa/make_proofs.py
/Users/mac/.rayu/scratch/khmer-font-venv/bin/python qa/make_readability_proofs.py
# Chrome screenshot proofs:
"/Applications/Google Chrome.app/Contents/MacOS/Google Chrome" \
  --headless=new --disable-gpu --hide-scrollbars --allow-file-access-from-files \
  --window-size=940,1150 --screenshot="$PWD/qa/chrome_qa.png" "file://$PWD/qa/chrome_qa.html"
"/Applications/Google Chrome.app/Contents/MacOS/Google Chrome" \
  --headless=new --disable-gpu --hide-scrollbars --allow-file-access-from-files \
  --force-device-scale-factor=1 --window-size=1040,1800 \
  --screenshot="$PWD/qa/chrome_readability_2320.png" "file://$PWD/qa/chrome_readability_2320.html"
```

The build only writes `RayuKhmer-Regular.ttf/.woff` and `qa/` in this folder.
If another published copy (e.g. under `../brand/`) is used by the site,
re-copy the new TTF/WOFF there when releasing.

## Credits & license

Derived from **Kantumruy Pro** (Copyright 2022 The Kantumruy Pro Project
Authors, https://github.com/googlefonts/kantumruy), © Sovichet Tep, under the
SIL Open Font License 1.1: Regular is the metrics/layout skeleton (GSUB/GPOS/
GDEF); Bold supplies the dependent vowel, diacritic, symbol, independent
vowel and coeng/subscript component outlines. Khmer base consonant and
numeral outlines were traced/generated from the Rayu brand sheets, and the
font was modified for the RayuCode Khmer typeface (2026). Latin from
**Rayu Custom** v1.200. See `OFL.txt` for the full license; the name “Rayu
Khmer” is used for this modified version, not the reserved name
“Kantumruy”.
