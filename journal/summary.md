# Summary

A running record of the work on `tex.beamer`, newest first.

## 2026-12-18 — Move the palette to Tokyo Night Day

The black slide was not wanted. Day is computed rather than written down: `day.lua` inverts the Night palette through HSLuv, so every text colour and accent changes and the four-surface swap that reached Storm and Night does not reach Day. The values were read out of the installed plugin at commit `cdc07ac`.

Day's foreground on its background reaches 4.52:1, against 14:1 and more for the dark styles, so six roles had to be re-derived. The post-it and white blocks were a real break, not a weak ratio: both set `coltext=tnbg` to hold dark text on light paper, and `tnbg` is now light. The deck now carries two blues, `tnfg` for every filled band at 4.52:1 and `tnblue` for marks and rules at 3.11:1, under the rule that `tnblue` never carries a line of text. Four roles cannot reach 4.5:1 in Day at all, and each names its number and its escape hatch in place. See [2026-12-18.md](2026-12-18.md).

## 2026-12-18 — Center the title on its capitals, not on its line box

`\strut` is 0.7 and 0.3 of `\baselineskip`, which is not where the ink sits, so centering the line box left the text high by 1.47pt. `\ftstrut` centers the capital-to-baseline block instead and keeps the same total height, so the band stays at 7.4999%. The gaps are now 4.12181pt above the capitals and 4.12182pt below the baseline.

The cap height is measured from the live font at use time, so the band follows a change of size or typeface, and a check warns if the depth ever falls under the descender depth. See [2026-12-18.md](2026-12-18.md).

## 2026-12-18 — Cut the frame title band to 7.5% of the text area

The band was 26.535pt, which is 10.8% of `\textheight`. It is now 18.38pt, which is 7.4999%. Content rose from 218.54pt to 226.69pt.

The band is a strut of 18.0pt plus twice `sep`. The padding alone held 8.536pt, which is more than the 8.155pt the target needed, so the whole cut fitted inside `sep` and the frame title type did not move. `leftskip` rose by the same amount, because the two must sum to the 0.3cm left indent. See [2026-12-18.md](2026-12-18.md).

## 2026-12-18 — Put the navigation bar on the body typeface

The top bar now uses Helvetica, by asking for `family=\sffamily` rather than naming a font, so it follows whatever `\setsansfont` resolved. The footer and the footnotes stay on Jost\*.

The tracking had to move with it. `\allcaps` tracks at 15 units, which suited Jost\*, and Helvetica's wider capitals overflowed the bar by 2.88pt on every frame. The bar now uses `\navcaps` at 10 units, so `\allcaps` keeps its value everywhere else. See [2026-12-18.md](2026-12-18.md).

## 2026-12-18 — Switch the surfaces to Tokyo Night Black

There is no official black style. The styles in `folke/tokyonight.nvim` resolve from the file names in `lua/tokyonight/colors/`, which holds only `day`, `moon`, `night` and `storm`. The community OLED variants (Blackout, Void, `tokyonight-oled`) all agree: keep the palette, force the main surface to pure black, and keep the sidebar at the Night `bg_dark` of `#16161E`. This template follows that.

It cost three values, because the first pass was built on tokens. Every contrast ratio improved. See [2026-12-18.md](2026-12-18.md).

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
