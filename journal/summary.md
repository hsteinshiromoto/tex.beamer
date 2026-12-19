# Summary

A running record of the work on `tex.beamer`, newest first.

## 2026-12-19 — Themes become files, and the template paints with roles

One file per theme in `src/conf/themes/`, picked with `make THEME=`. A palette swap would not have been a theme: a dark slide changes which colour can sit on which ground, so each file carries the role assignments as well as the values, and the rest of the template names roles only.

Three roles could not be mirrored from the default. `thonband` is the surface colour in Day and the slide colour in the dark styles. The rails cannot come from the palette, because Night's own band surface sits 1.05:1 from its slide, so every theme keeps black rails and one grey ramp. `thpaperink` stays dark everywhere, because the post-it and white blocks carry their own paper.

The dark themes then found two broken figures that the light one could never show: where `thband` and `thaccent` are one colour, the nested market-sizing rings and the first bars of two charts merged. 25 of the 33 pages of the default build are byte-identical to the render taken before the refactor, and the 8 that differ are those figures. See [2026-12-19.md](2026-12-19.md).

## 2026-12-19 — Markdown callouts

`\begin{callout}{warning}`, with the eleven Obsidian kinds and fourteen aliases. The kind is the mandatory argument because that is what `[!warning]` is: data, not a command name. A pgfkeys style takes the kind as its own `#1`, which writes the four colour keys once instead of eleven times and keeps every macro out of expansion trouble. No icons: Obsidian draws Lucide glyphs and this template ships no font that has them.

The contrast comment was wrong twice and the arithmetic caught both. Ink on the wash is 14.24:1 to 14.91:1, not "within a hair" of 16.23:1. Worse, the title ratios first quoted were measured against the bare slide rather than the wash the titles sit on: on the wash **none** reaches 4.5:1 and five of nine are under 4:1. Quoting a colour against the wrong ground is the same mistake as reading a TeX warning against the wrong frame. See [2026-12-19.md](2026-12-19.md).

## 2026-12-19 — The content goes to ink, and colour means emphasis

Running text was `tnfg` at 4.52:1, which is the whole contrast Day has for body text. Every word was spending it, so nothing was left to make one word matter. Running text is now `inkblack` at 16.23:1, and colour on a slide means emphasis and nothing else.

The reading of two numbers inverted without the numbers changing. `\alert` at 4.13:1 and `example text` at 4.04:1 were recorded as failures for sitting under the body's 4.52:1. Against black body text they are below it on purpose: they read as a change of voice, not a louder one, and the eye finds them because they are the only colour in the paragraph. The split everywhere else is content against label: content took the ink, labels kept their colour. See [2026-12-19.md](2026-12-19.md).

## 2026-12-18 — Align the header bar with the frame title band

The header applied the deck's 0.3cm side margin twice. `\insertnavigation` pads itself, with `\hskip.3cm` at both ends of its hbox (`beamerbasenavigation.sty`, lines 317 and 324), and the template added `\hspace*{1.5em}` on top and handed over `\paperwidth-3em`. Handing it the full `\paperwidth` and adding nothing leaves its own 0.3cm, which matches the band to within 0.005pt.

The first guess was that `1.5em` was being taken at body size, around 16.5pt. A probe said `em=5.80518pt`, so `1.5em` is `8.70776pt` and the difference from the band would have been 0.17pt, far too small to see. That mismatch between the arithmetic and the symptom is what pointed at a second source of indent. The guess, at 16.5pt, was close enough to the true 17.24pt to have passed for a confirmation. See [2026-12-18.md](2026-12-18.md).

## 2026-12-18 — A subtitle on every frame that has something to say

Thirteen frames carry a `\framesubtitle` now, up from one. Each gives the source, the sample or the scope behind a title that is a claim, so the band carries evidence rather than decoration. The table of contents is the deliberate exception: the contents list fills that frame exactly, and it overflowed by 11.80838pt, which is the 12.0pt the band takes.

The evidence frame overflowed by 2.59980pt and was fixed by cutting redundancy, not content: its footnote and its opening clause both stated the sample that the subtitle now states. The empty case needed no work, and was checked rather than assumed. See [2026-12-18.md](2026-12-18.md).

## 2026-12-18 — The chrome goes neutral grey

Tokyo Night has no grey. Everything it calls dim is blue, and against the black rails that showed, so the chrome was competing with the content for the deck's accent. The header and footer now take the Material `ggrey` ramp that has been sitting in the file since before this work, so no new colour was defined and every ratio held: `ggrey600` lands at 4.56:1 against the 4.54:1 it replaced.

The slide number was the exception. It is the one accent in the chrome and hue was carrying that job, so matching its old ratio would have made it another grey in a row of greys. It went to the top of the ramp instead, and the gap against the band does the work. See [2026-12-18.md](2026-12-18.md).

## 2026-12-18 — Black chrome rails, and the header stops shouting

The header and footer were filled with Day's own band surface, which sits 1.13:1 from the slide and left the whole chrome under 4.5:1. They are now black, 16.23:1 from the slide. Three of the four roles the previous pass had to write off are fixed, and only the enumerate marker digit is left at 3.11:1.

Black flips which half of the palette the chrome can use: Day's accents are built for a light ground and mostly fail on black, while its dim-text and surface colours thrive. `tncomment`, rejected on the old band at 2.24:1, is the dim state again at 6.40:1. `\navcaps` also became `\navlabel`: no more forced uppercase, tracking down from 10 to 5, and the bar gains width because mixed case is narrower. See [2026-12-18.md](2026-12-18.md).

## 2026-12-18 — Replace the demo content with a business deck

`\blindtext` and "The first frame" became a fictional go-to-market plan, four sections and an appendix. Every frame now carries a Beamer feature the theme has to survive, which is the point: coverage, not prose.

That coverage found two template bugs the old content could never have shown. The title page subtitle node sat where the author node sits, so the two printed on top of each other, and no deck had ever set `\subtitle` to reveal it. A frame with a subtitle also overflows by about 12pt, because the band grows by a line and `\textheight` does not shrink to pay for it. Only `booktabs` was added, and `pgfplots` was avoided because the CI image does not carry it. See [2026-12-18.md](2026-12-18.md).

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
