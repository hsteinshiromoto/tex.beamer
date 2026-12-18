# Summary

A running record of the work on `tex.beamer`, newest first.

## 2026-12-18 — Move the palette to Tokyo Night (Storm)

The deck is now dark. The palette comes verbatim from `folke/tokyonight.nvim`, file `storm.lua`, and lives in `src/conf/settings.tex` with a `tn` prefix on each name. The Material colors stay defined, so an older deck still compiles.

Tokyo Night accents are pastels for text on a dark ground. White on `tnblue` reaches 2.52:1, so the frame title band, the title page, the section page and the enumerate markers all carry dark text on the accent instead, at 5.78:1.

A probe deck was needed, because the demo deck exercises no `\alert` and no `block` environment. It found beamer still holding its stock `example text` of `green!50!black`, which reaches 2.84:1 on the new background. See [2026-12-18.md](2026-12-18.md).

## 2026-09-23 — Center the frame title in its band

The stock `frametitle` template only cancels its bottom padding when the caller passes no
optional argument. This template passes one, so the title sat low in the blue band. A custom
template with symmetric padding centers it. See [2026-09-23.md](2026-09-23.md).

## 2026-09-22 — Modernize the header, the footer, and the typefaces

The body moved to Helvetica, with TeX Gyre Heros as the fallback. The header, the footer, and
the footnotes moved to Jost\*, vendored in `src/fonts/` under the OFL.

The original request named Futura. Futura is not in TeX Live, is macOS only and proprietary,
and its regular weight sets the Restricted License embedding bit. Jost\* is a Futura revival
that the repository can carry and the PDF can embed. See [2026-09-22.md](2026-09-22.md).

The header keeps the section names and the mini frames but drops the `smoothbars` gradient for
a flat bar. The footer drops the black band for a hairline rule and gains a progress bar on the
bottom edge.
