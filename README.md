[![DOI](https://zenodo.org/badge/249904685.svg)](https://zenodo.org/badge/latestdoi/249904685) [![Build_and_test_code](https://github.com/hsteinshiromoto/tex.beamer/actions/workflows/ci.yml/badge.svg)](https://github.com/hsteinshiromoto/tex.beamer/actions/workflows/ci.yml) ![Python Version](https://img.shields.io/badge/python-3-blue?style=flat) ![GitHub tag (latest SemVer)](https://img.shields.io/github/v/tag/hsteinshiromoto/tex.beamer?style=flat)

<!-- [![GitHub Workflow Status (branch)](https://img.shields.io/github/workflow/status/hsteinshiromoto/tex.beamer/Docker/master?style=for-the-badge)](https://img.shields.io/github/workflow/status/hsteinshiromoto/tex.beamer/CI?style=for-the-badge) -->

# 1. TeX.Beamer
A Presentation Template for XeLaTeX

# 2. Contents

- [1. TeX.Beamer](#1-texbeamer)
- [2. Contents](#2-contents)
- [3. Repository Structure](#3-repository-structure)
- [4. How to Run](#4-how-to-run)
  - [4.1. Compiling your deck](#41-compiling-your-deck)
  - [4.2. Cleaning up auxiliary files](#42-cleaning-up-auxiliary-files)
- [5. Fonts](#5-fonts)
- [6. Slide Layout](#6-slide-layout)
  - [6.1. Header](#61-header)
  - [6.2. Footer](#62-footer)
  - [6.3. Changing the layout](#63-changing-the-layout)
  - [6.4. The vertical budget](#64-the-vertical-budget)
- [7. Themes](#7-themes)
- [8. Colors](#8-colors)
- [9. Callouts](#9-callouts)
- [10. The demo deck](#10-the-demo-deck)

# 3. Repository Structure

```
.
├── .github
│   └── workflows
│       └── ci.yml
├── CITATION.cff
├── Dockerfile
├── Dockerfile.base
├── LICENSE
├── Makefile
├── README.md
├── bin
│   └── post-checkout
├── journal                     <- Record of changes, one file per day
├── poetry.lock
├── pyproject.toml
├── src
│   ├── conf                    <- Config files
│   │   ├── commands.tex
│   │   ├── environments.tex    <- Blocks and callouts
│   │   ├── settings.tex
│   │   └── themes              <- One file per color theme, see section 7
│   │       ├── README.md
│   │       ├── default.tex     <- Tokyo Night Day, the one a deck gets by default
│   │       ├── tokyonight.tex
│   │       ├── tokyonight-moon.tex
│   │       └── tokyonight-storm.tex
│   ├── fonts                   <- Vendored Jost*, see section 5
│   │   ├── Jost-400-Book.otf
│   │   ├── Jost-400-BookItalic.otf
│   │   ├── Jost-700-Bold.otf
│   │   ├── Jost-700-BoldItalic.otf
│   │   ├── AUTHORS.txt
│   │   └── OFL.txt
│   ├── imgs
│   │   └── logo.eps
│   ├── .theme                  <- Generated: the theme of the last build, see section 4.1
│   ├── main.pdf                <- The demo deck, built with the default theme
│   └── main.tex
└── tex.beamer.code-workspace
```

# 4. How to Run

## 4.1. Compiling your deck
```bash
$ make                          # the default theme
$ make THEME=tokyonight         # any file in src/conf/themes/, without the extension
```

`THEME` reaches the compiler through `-usepretex`, which `latexmk` does not fingerprint: it would compare source files, find none changed, and report the PDF up to date while the colors differ. The Makefile writes the name to `src/.theme` and forces a full run when it changes, so switching themes needs no `make -B`. See [7. Themes](#7-themes).

## 4.2. Cleaning up auxiliary files
```bash
$ latexmk -c
```

# 5. Fonts

The template uses two typefaces. The slide body and the navigation bar at the top use Helvetica. The footer and the footnotes use Jost\*.

Jost\* is a geometric sans serif in the Futura tradition, by
[indestructible type\*](https://github.com/indestructible-type/Jost). Four weights live in
`src/fonts/`, so the deck builds the same way on every machine. No font install is needed.
Jost\* carries the SIL Open Font License 1.1. The license text and the author credit stay
next to the font files, in `src/fonts/OFL.txt` and `src/fonts/AUTHORS.txt`.

Helvetica is not in the repository. XeLaTeX loads it from the operating system when it is
there. If it is absent, the template falls back to TeX Gyre Heros, which ships with TeX Live.
TeX Gyre Heros is URW Nimbus Sans, and it matches the metrics of Helvetica. A machine without
Helvetica therefore produces the same line breaks and the same page count.

To change either typeface, edit the font block near the top of `src/conf/settings.tex`.

The navigation bar asks for `family=\sffamily` rather than naming a font of its own, so it follows whichever of Helvetica or TeX Gyre Heros `\setsansfont` resolved to. To put the bar back on the chrome typeface, change that one line under the `% Headline` banner:

```tex
\setbeamerfont{section in head/foot}{family=\headerfont,size=\tiny}
```

The bar prints each section's short name exactly as you wrote it. It uses `\navlabel`, which letterspaces at 5 units and changes no letter's case. Set the case you want in `\section[short]{long}`; the demo deck uses title case.

The bar used to force uppercase with `\MakeTextUppercase` and track at 10 units to open the capitals up. Letterspacing is there to stop a run of capitals from closing up, and mixed case does not have that problem, so the tracking came down with the capitals. Mixed case is also narrower, which bought back the width: at 15 units in capitals the demo deck's section names overflowed the bar by 2.88pt on every frame. `\allcaps`, which the rest of a deck uses, still tracks at 15 and is untouched.

The demo deck runs four sections plus an appendix. Keep the short names short if you add more.

# 6. Slide Layout

## 6.1. Header

A black bar runs across the top of every slide. It shows the name of each section. The
current section is light and the other sections are dim.

Under each section name sits one bullet per slide of that section. The bullet of the current
slide is filled. The bullets together show the position of the slide in the whole deck.

## 6.2. Footer

A black band runs across the bottom of every slide except the title slide. It shows three
items. The short author goes on the left. The short title goes in the center. The slide
number and the total go on the right.

A progress bar forms the top edge of the band. The filled part of the bar shows how much of
the deck is done.

The short author and the short title come from the optional arguments of `\author` and
`\title` in `src/main.tex`:

```tex
\title[XeLaTeX Template]{My XeLaTeX Template}
\author[h.stein.shiromoto@gmail.com]{Humberto \sc Stein Shiromoto}
```

The text in square brackets is the short form. The footer uses it. Keep it short, because the
band gives each item one third of the slide width.

## 6.3. Changing the layout

The `headline` and `footline` templates sit under the `% Headline` and `% Footline` banners in `src/conf/settings.tex`. They name roles, not palette colors: `thrail` paints both bars, `thaccent` fills the progress bar and `thtrack` paints its track. The bar sits on the slide, above the black band, so it is the one part of the chrome that reads against `thcanvas`. The default theme maps those to `chromeblack`, `tnblue`, `tnfggutter` and `tnbg`.

The header bar centers its contents with the `ht` and `dp` keys of its `beamercolorbox`. Their
sum sets the height of the bar. Change one and change the other by the same amount, or the
title page and the section pages move too. Those pages draw a `thband` band down to `\headheight`.

The `frametitle` template sits under the `% Frametitle` banner in the same file. Its `sep` key
sets the padding on all four sides at once. It therefore sets the height of the blue band and
the indent of the title together. `leftskip` adds to the left side alone, so use it to set the
indent without a change to the height.

`sep` and `leftskip` must always sum to 0.3cm, which is 8.5358pt. That is the left indent the stock beamer template uses, and the two keys share the job of producing it.

### The side margin, and why the header gets none of its own

0.3cm is the side margin of the whole deck. The frame title band builds it from `sep` plus `leftskip`, and the header gets it for free: `\insertnavigation` opens its hbox with `\hskip.3cm` and closes it with another, inside whatever width it is handed. See `beamerbasenavigation.sty`, lines 317 and 324.

So the `headline` template hands it the full `\paperwidth` and adds nothing:

```tex
\setbeamertemplate{headline}{%
  \begin{beamercolorbox}[wd=\paperwidth,ht=2.3ex,dp=2.7ex]{section in head/foot}%
    \insertnavigation{\paperwidth}%
  \end{beamercolorbox}%
}
```

It used to add `\hspace*{1.5em}` and hand over `\paperwidth-3em`. That stacked on top of beamer's own padding, so the bar carried 1.5em plus 0.3cm a side. At the header's size 1.5em is 8.70776pt, which put the section names 17.24pt from the paper edge against the frame title's 8.54pt, almost exactly double, and the bar read as narrower than the band under it.

If you give `\insertnavigation` anything less than `\paperwidth`, the difference lands as extra margin and the bar stops matching the band. The footer is unaffected: its three `beamercolorbox`es indent with `\hspace*{1.5em}`, which is 8.70776pt and within 0.17pt of the 0.3cm margin, so it already lines up.

## 6.4. The vertical budget

A slide is 96mm tall, which is 273.14662pt. It divides as follows, and the first and last rows are fixed by the header and footer templates:

| Zone | pt | % of slide |
| --- | --- | --- |
| Navigation bar, `\headheight` | 15.179 | 5.56% |
| Frame title band | 18.380 | 6.73% |
| Content | 226.695 | 82.99% |
| Footer and progress bar, `\footheight` | 12.893 | 4.72% |

The frame title band and the content together are `\textheight`, 245.07466pt. The band takes 7.5% of that and the content takes 92.5%.

The band height is the strut plus twice `sep`. The strut is 18.0pt, which is the leading at the 14.4pt frame title size, and `sep` is 0.19pt. To resize the band, change `sep` and move `leftskip` by the same amount in the opposite direction, so that the pair still sums to 0.3cm.

`sep` of 0.19pt reads as no padding, but the strut is not tight on the glyphs. The leading is the real padding, and `\ftstrut` decides how it is shared.

### How the title is centered

A plain `\strut` splits the leading 70/30 about the baseline. That is not where the ink sits, so it centers the line box and leaves the text looking high. What a reader sees as the text is the block from the top of the capitals down to the baseline, with descenders hanging below it.

`\ftstrut` centers that block instead. It keeps the same total height as `\strut`, so the band height does not move:

```
height = (leading + capheight) / 2        depth = leading - height
```

The cap height is measured from the live font at use time, not written down, so the band follows a change of frame title size or typeface. At Helvetica 14.4pt on 18.0pt leading the cap height is 10.13637pt, which gives a strut of 14.06818pt and 3.93182pt against the 12.6pt and 5.4pt of `\strut`. The baseline drops 1.397pt and the band reads level:

| | `\strut` | `\ftstrut` |
| --- | --- | --- |
| Above the capitals | 2.65pt | 4.12181pt |
| Below the baseline | 5.59pt | 4.12182pt |

Descenders live inside the depth. Helvetica drops 3.08171pt at this size, which fits inside 3.93182pt with 0.85pt to spare. If a change of font or size ever breaks that, the template says so on the terminal rather than letting a descender paint outside the band:

```
! frametitle: strut depth ... is under the descender depth ...
```

A frame subtitle keeps the plain `\strut`, so a band carrying one is not centered by this rule.

Below about 18.0pt the padding runs out and the type itself has to shrink. Set the frame title size for that:

```tex
\setbeamerfont{frametitle}{size=\fontsize{12}{15}\selectfont}
```

A frame subtitle adds a second strutted line of 12.0pt, which takes the band to 30.38pt and 12.4% of `\textheight`. Every content frame in the demo deck carries one, so the taller band is exercised on every build.

The band sits inside the frame, and `\textheight` is fixed, so that 12.0pt comes out of the body. A frame with a subtitle has about one line less room for its content than the same frame without one. That is the whole cost, and it only bites on a frame that was already near full. The table of contents is the one frame in the demo deck that hit it: the contents list fills that frame exactly, so it has no subtitle.

A frame with no `\framesubtitle` prints nothing extra. The template guards the second line with `\ifx\insertframesubtitle\@empty`, so an unset subtitle leaves no line, no strut and no gap, and the band stays at its one-line 18.38pt.

# 7. Themes

Every color decision lives in `src/conf/themes/`. One file is one theme, and the rest of the template never names a palette color: it paints with roles, so a theme can be swapped without touching `settings.tex`, `environments.tex` or a deck.

| File | Style | Slide | Body text |
| --- | --- | --- | --- |
| `default.tex` | Tokyo Night Day | light `#E1E2E7` | black, 16.23:1 |
| `tokyonight.tex` | Tokyo Night (Night) | dark `#1A1B26` | `#C0CAF5`, 10.59:1 |
| `tokyonight-storm.tex` | Tokyo Night (Storm) | dark `#24283B` | `#C0CAF5`, 9.02:1 |
| `tokyonight-moon.tex` | Tokyo Night (Moon) | dark `#222436` | `#C8D3F5`, 10.26:1 |

`default` **is** Tokyo Night Day. It carries that name because it is what a deck gets when it asks for nothing.

Pick one on the command line, or in the deck above its `\input` of `conf/settings.tex`:

```sh
make THEME=tokyonight
```

```tex
\def\decktheme{tokyonight}
```

`settings.tex` declares `\decktheme` with `\providecommand`, so either wins over the default and neither needs an `\ifdefined`.

## 7.1. The roles

A theme defines 26 of them. `src/conf/themes/README.md` lists every one and what paints with it; the ones that shape a theme are:

| Role | What it is |
| --- | --- |
| `thcanvas`, `think` | the slide and the text on it |
| `thband`, `thonband` | a filled accent, and any text that sits on one |
| `thaccent`, `thtrack`, `thlabel` | marks and rules, the progress bar track, block titles |
| `thrail` and four grey steps | the header bar and the footer band |
| `thalert`, `thexample`, `thinfo`, `thtip`, `thcaution`, `thwarn`, `thnotice` | `\alert`, example blocks and the callout kinds |
| `thpaper`, `thpaperink`, `thsheet`, and two frames | the post-it and white blocks, which carry their own paper |

A role a theme forgets is an undefined color at its first use, not a quiet fallback to the wrong one.

## 7.2. A dark theme is not two swapped values

Three roles had to be derived rather than mirrored when the dark styles were added, and each is a trap worth naming:

- **`thonband` is not `thcanvas`.** The default theme fills a band with its deepest blue and puts the surface color on top. Night's blue is a light blue built for a dark ground, so its band is filled with the accent and the *slide* color goes on top: 6.79:1, against 4.14:1 for the obvious mirror of the default.
- **The rails cannot come from the palette.** Night's own `bg_dark` sits 1.05:1 from its slide, so a rail filled with it is not a rail. Every theme keeps black rails and one neutral grey ramp, which also means the chrome of a deck does not change when its slide does.
- **`thpaperink` stays dark everywhere.** The post-it and the white block carry their own paper. Map their text to `think` and a dark theme puts light text on yellow paper.

Two things still do not follow a theme, because they are content:

- **A title graphic carries its own colors.** `src/imgs/logo.eps` is black line art. It reads on the default theme's light slide and nearly disappears on the dark ones. `\usebeamercolor[fg]{titlegraphic}` sets the color of text around a graphic and cannot reach inside one.
- **A figure that needs three tones of one hue** must build them, not name them. In the dark themes `thband` and `thaccent` are one color, so the demo's nested market-sizing rings and its two bar charts derive their steps from `thaccent!15!thcanvas` upward or use separate hues. See [10. The demo deck](#10-the-demo-deck).

## 7.3. Adding a theme

Copy the nearest file, change the palette, then re-derive every role and compute every ratio. Do not map role to role by name. Three floors apply: 4.5:1 for text, 3:1 for a mark or a frame, and none for a pair of surfaces, where the number is still written down so a difference stays visible.

# 8. Colors

The rest of this section is about the **default** theme, Tokyo Night Day, a light palette. `src/conf/themes/default.tex` holds its `\definecolor` block, with a `tn` prefix on each name, and maps it onto the roles below it. The reasoning is kept here in full because it is the theme a deck gets without asking, and because the arguments transfer: each one is a worked example of deriving a role rather than copying a value.

Day is one of the four official styles of [folke/tokyonight.nvim](https://github.com/folke/tokyonight.nvim). The styles resolve from the file names in `lua/tokyonight/colors/`, which holds `day`, `moon`, `night` and `storm`.

Every value in this template was read out of an installed copy of the plugin, at commit `cdc07ac` of 2026-03-24, and not copied from a page about the theme. The palette is the table that `lua/tokyonight/colors/day.lua` returns. To read it again, or to read it from a newer plugin:

```sh
cat > /tmp/day.lua <<'EOF'
vim.opt.rtp:prepend(os.getenv("HOME") .. "/.local/share/nvim/lazy/tokyonight.nvim")
local day = require("tokyonight.colors.day")({})
local keys = {}
for k, v in pairs(day) do if type(v) == "string" then keys[#keys+1] = k end end
table.sort(keys)
for _, k in ipairs(keys) do print(k .. "\t" .. day[k]) end
EOF
nvim -l /tmp/day.lua
```

**Day is not a surface swap.** `day.lua` takes the Night palette and sends every entry through `Util.invert`, which flips the HSLuv lightness of each color and then lifts anything still under 40 by `day_brightness`. It then recomputes `bg_dark` and `bg_dark1` as blends of the result. So the text colors and the accents all differ from Storm and from Night. That is why each style gets its own file in `src/conf/themes/` with its whole `\definecolor` block, rather than one file with four surfaces swapped. Storm is the one exception, and it earns it: diffing the two tables shows Storm and Night apart on eleven keys and every one is a surface, so `tokyonight-storm.tex` loads Night and overrides those.

Three commands set the surface, and every other color reads against them. They name roles, so they are the same three lines in every theme:

```tex
\setbeamercolor{background canvas}{bg=thcanvas}
\setbeamercolor{normal text}{fg=think,bg=thcanvas}
\setbeamercolor{structure}{fg=thaccent}
```

The table below reads role, then the palette color the default theme maps it to:

| Role | Default theme | Value | On its ground |
| --- | --- | --- | --- |
| `thcanvas` Slide background | `tnbg` | `#E1E2E7` | — |
| `thrail` Header and footer bands | `chromeblack` | `#000000` | 16.23:1 from the slide |
| `think` Body, table, box and list text | `inkblack` | `#000000` | 16.23:1 |
| `thmuted` Figure axis labels | `ggrey700` | `#616161` | 4.79:1 |
| `thlabel` Block titles, captions, box frames | `tnfg` | `#3760BF` | 4.52:1 |
| `thband` Filled bands: frame title, title page, section page | `tnfg` | `#3760BF` | 4.52:1 for `tnbg` on it |
| `thaccent` Bullets, rules, progress bar | `tnblue` | `#2E7DE9` | 3.11:1 |
| `thrailbright` Current section in the header | `ggrey300` | `#E0E0E0` | 15.91:1 on the rails |
| `thrailmid` Mini frames | `ggrey400` | `#BDBDBD` | 11.18:1 on the rails |
| `thraildim` Dim section in the header | `ggrey500` | `#9E9E9E` | 7.84:1 on the rails |
| `thrailbright` Current slide number | `ggrey300` | `#E0E0E0` | 15.91:1 on the rails |
| `thrailtext` Footer text | `ggrey600` | `#757575` | 4.56:1 on the rails |
| `thtrack` Progress bar track | `tnfggutter` | `#A8AECB` | 1.69:1 on the slide |
| `thalert` `\alert` and alert blocks | `tnmagentatwo` | `#D20065` | 4.13:1 |
| `thexample` Example blocks | `tngreen` | `#587539` | 4.04:1 |

## The black rails

`chromeblack` is not a Tokyo Night color, and it is deliberately not given the `tn` prefix, so that nothing in the file claims it came from the palette.

Day's own band surface, `tnbgdark`, sat only 1.13:1 from the slide. That cost every color about a tenth of its ratio when it moved onto a bar, and it left the whole of the chrome under 4.5:1. Black sits 16.23:1 from the slide, so the two rails now have more contrast to spend than anything else in the deck.

It inverts which half of the palette the chrome can use. Day's accents are built for a light ground, so on black most of them fail: `tncyan` falls to 3.81:1, `tnfg` to 3.59:1, `tnbluefive` to 3.39:1. What works on black is Day's own light end, the colors it uses for dim text and for surfaces. The chrome now reads from the top of that list and the slide reads from the bottom, so the two no longer compete for the same colors.

Three roles that could not reach 4.5:1 on the old band now clear it comfortably:

| Role | On `tnbgdark` | On `chromeblack` |
| --- | --- | --- |
| Current section name | `tnfg`, 3.99:1 | `ggrey300`, 15.91:1 |
| Dim section name | `tndarkfive`, 3.27:1 | `ggrey500`, 7.84:1 |
| Footer text | `tnfgdark`, 3.15:1 | `ggrey600`, 4.56:1 |
| Current slide number | `tncyan`, 3.76:1 | `ggrey300`, 15.91:1 |

## The chrome is grey, and only the slide is blue

Tokyo Night has no grey. Everything it calls dim is blue: `tnfgdark` is `#6172B0`, `tncomment` is `#848CB5`, `tnfggutter` is `#A8AECB`. On their own they look grey. Against a black rail they read as blue, and the chrome ends up competing with the content for the deck's accent.

So the header and the footer are painted from the Material `ggrey` ramp near the top of `src/conf/settings.tex`, which holds the only truly neutral colors in the file. That ramp is a close match for the ratios it replaces, so the rails lost their hue without losing any contrast:

| Role | Blue | Neutral |
| --- | --- | --- |
| Current section | `tnbg`, 16.23:1 | `ggrey300`, 15.91:1 |
| Mini frames | `tnfggutter`, 9.58:1 | `ggrey400`, 11.18:1 |
| Dim section | `tncomment`, 6.40:1 | `ggrey500`, 7.84:1 |
| Current slide number | `tnbluezero`, 6.83:1 | `ggrey300`, 15.91:1 |
| Footer text | `tnfgdark`, 4.54:1 | `ggrey600`, 4.56:1 |

The slide number is the one accent left in the chrome. With the hue gone it has to make itself heard on brightness alone, so it goes to the top of the ramp rather than the middle, against the `ggrey600` of the band around it. The total after the slash stays in the footline color, so only the current number stands up.

The `ggrey` ramp is therefore not legacy, although the rest of the Material colors beside it are. Blue now appears in exactly one place: the slide.

## Two blues, and why

Day is a low-contrast palette. Its foreground on its background reaches 4.52:1, where the black surfaces this replaced reached 13.01:1. That one number is the ceiling for every Day color on the slide.

**The content does not spend it.** Running text is `inkblack` at 16.23:1. It was `tnfg`, and a slide where every word is blue has nothing left to make one word matter: color on the slide now means emphasis and nothing else. `\alert`, an `exampleblock`, a block title, a box frame and a figure's fills are the only colored things left in the content.

The deck still carries two blues, but both are labels rather than text. `tnfg` is Day's deep foreground blue; it fills every band and marks out every box, because the surface color on it reaches 4.52:1. `tnblue` is Day's mid accent and paints the item markers, the rules and the progress bar, where it reaches 3.11:1 against the slide. That clears the 3:1 a mark or a rule needs, but not the 4.5:1 text needs, so **`tnblue` never carries a line of text**. Keep that rule when you add a band of your own.

`beamercolorthemedefault.sty` hands `structure` down to four colors that do set text: `block title`, `caption name`, `titlelike` and `abstract title`. `frametitle` takes its own color from `titlelike`, so `src/conf/settings.tex` gives the other three `thlabel`, which every theme holds at 4.5:1 or better and which the default theme maps to `tnfg` at 4.52:1. The table of contents entries are not left on the accent either: they are read rather than labelled, so they take `think`. No line of text in a deck is left running at 3.11:1.

One place in the default theme cannot reach 4.5:1. `src/conf/settings.tex` names the number and the escape hatch there, rather than hiding it:

| Place | Ratio | Why it stays |
| --- | --- | --- |
| Digit in an enumerate marker | 3.11:1 | The `[square]` marker fills its box with `item projected`, so the digit takes `thonband` on a box of `thaccent`. It stays on the accent so that every marker in a deck is one color. Move both `bg` keys to `thband` to lift it to 4.52:1, at the cost of an enumerate marker that no longer matches the itemize one. The dark themes do not need it: the digit reaches 5.78:1 or better there. |

The other three places that used to sit here were all in the chrome, and the black rails fixed them. See [The black rails](#the-black-rails).

Beamer picks its own colors for `\alert` and for the `alertblock` and `exampleblock` environments, and both were chosen for a white slide. `src/conf/settings.tex` repoints both:

```tex
\setbeamercolor{alerted text}{fg=thalert}
\setbeamercolor{example text}{fg=thexample}
```

In the default theme those two roles are `tnmagentatwo` and `tngreen`.

`tnmagentatwo` is the strongest Day color in the red family at 4.13:1, and no Day red reaches 4.5:1. Day's own `tnred` reaches only 3.01:1. An example block is not meant to shout, so it keeps the palette's own green at 4.04:1.

Note what these two numbers now mean. Against black running text at 16.23:1 they are both *lower* contrast than the body, which is the right way round: they read as a change of voice rather than as a louder one, and the eye finds them because they are the only color in the paragraph. When the body was `tnfg` at 4.52:1 an `\alert` had to beat it on contrast alone, which neither could do.

`block title alerted` and `block title example` inherit from those two, so the block titles follow. No block title in this template carries a filled background, so an alert title can never land on a band.

The Material colors that earlier versions of this template used stay defined in `src/conf/settings.tex`, above the theme loader and outside every theme, so a deck that names `gblue700` or `gred500` still compiles. The `ggrey` ramp among them is the exception: it is live, because every theme paints its chrome from it. See [The chrome is grey](#the-chrome-is-grey-and-only-the-slide-is-blue).

Two things do not follow the palette, because they are content and not theme. [7.2](#72-a-dark-theme-is-not-two-swapped-values) covers what they mean for a dark theme:

- `src/imgs/logo.eps` is black line art, which suits the light slide. A light logo of your own would be the one that disappears here.
- The post-it block and the white block carry their own paper color, not the slide's, so they take `thpaperink` rather than `think`. In the default theme the two are the same black, and it reaches 18.21:1 on the post-it yellow and 21.0:1 on white. Their frames moved too. On the black slide a white box was its own edge at 21.0:1, and `ggrey300` reached 15.91:1. Against `tnbg` those fall to 1.29:1 and 1.02:1, so both boxes lost their outline. `thpaperframe` and `thsheetframe` are `tnyellow` at 3.75:1 and `tnfgdark` at 3.57:1 here, and every theme holds them above the 3:1 an edge needs.

# 9. Callouts

The callout kinds of Markdown, as Obsidian writes them, are available as an environment. A note can move between a vault and a slide without being restyled.

```tex
\begin{callout}{warning}
  Both partners must sign in Q2.
\end{callout}

\begin{callout}[The one that is not hedged]{danger}
  Sign-off trust has no fallback.
\end{callout}
```

The kind is the mandatory argument, because that is what `[!warning]` is: data, not a command name. The optional argument replaces the default title.

| Kind | Aliases | Color | Default title |
| --- | --- | --- | --- |
| `note` | `info`, `todo` | `thlabel` | Note |
| `abstract` | `summary`, `tldr` | `thinfo` | Abstract |
| `tip` | `hint`, `important` | `thtip` | Tip |
| `success` | `check`, `done` | `thexample` | Success |
| `question` | `help`, `faq` | `thcaution` | Question |
| `warning` | `caution`, `attention` | `thwarn` | Warning |
| `failure` | `fail`, `missing` | `thalert` | Failure |
| `danger` | `error` | `thalert` | Danger |
| `bug` | — | `thalert` | Bug |
| `example` | — | `thnotice` | Example |
| `quote` | `cite` | `thmuted` | Quote |

`info` and `todo` share `note`'s blue, and `bug` shares the magenta of `danger`, which is how Obsidian groups them too.

An alias inherits both the color **and** the title of the kind it points at. `\begin{callout}{caution}` compiles, but it prints "Warning", not "Caution". Pass your own title when that is not what you want:

```tex
\begin{callout}[Caution]{caution} ... \end{callout}
```

## What a callout looks like, and what it costs

A callout is a thick colored left rule, a bold colored title, and body text in the slide's own ink on a wash of the kind color. There is no icon: Obsidian draws a Lucide glyph, and reaching those from XeLaTeX needs a font this template does not ship. A missing glyph in a deck is worse than no glyph, and the title already names the kind.

The wash is 8% of the kind color mixed into `thcanvas`, so it follows the theme rather than being written down once. In the default theme the ink on it lands between 14.24:1 and 14.91:1, against 16.23:1 on the bare slide. The wash costs about a point and a half, which is worth naming. What matters is that it stays far from the floor: a box filled with `thhighlight` takes its text to 3.52:1 and is harder to read than the slide around it. The dark themes run 8.4:1 to 9.5:1 on the wash against 9:1 to 10.6:1 bare, so the cost there is about half a point.

The titles are the weak point, and how weak depends on the theme. In the default theme **none of them reaches 4.5:1 on its own wash**: they run from 3.35:1 for `warning` and 3.44:1 for `question` up to 4.35:1 for `quote`. They are bold, they are labels of two or three words rather than prose, and Day has no orange or yellow that climbs higher. The dark themes clear 4.5:1 on every kind but one, the `quote` title in Moon at 4.13:1.

If a room needs more, set `colbacktitle=thcanvas` in the `callout/.style` block in `src/conf/environments.tex`: each title then sits on the bare slide and recovers its full on-slide ratio, which in the default theme runs from 3.69:1 to 4.79:1, at the cost of a box in two tones instead of one.

## Adding a kind

Two lines in `src/conf/environments.tex`:

```tex
\calloutkind{decision}{thtip}{Decision}   % key, color, default title
\calloutalias{call}{decision}              % an alias shares both
```

`\calloutkind` stores the color and its wash under names the `callout/.style` block reaches by key alone, which is what keeps that style free of expansion tricks. Check the new color against the wash before you ship it; every ratio above was computed with the WCAG formula, not estimated.

# 10. The demo deck

Everything below `\begin{document}` in `src/main.tex` is a demo, not part of the template. Delete it and write your own deck.

It is a fictional go-to-market plan for a product called Meridian Flow. The point of the content is that it gives every Beamer feature something real to carry, so a feature that breaks under the theme breaks visibly on a build rather than the first time you use it.

| Frame | What it exercises |
| --- | --- |
| Title | `\subtitle`, which sits under the title inside the band |
| What we will cover | `\tableofcontents`, and the only content frame with no `\framesubtitle` |
| Finance teams close the books by hand | `\framesubtitle`, `[<+->]` on `itemize`, `\uncover`, `block` and `alertblock` side by side |
| The reachable market | TikZ drawn from the roles, `description`, `\pause`, `exampleblock` |
| Three segments | `booktabs` table with `\toprule`, `\midrule` and `\bottomrule`, `\alert` inside a block |
| Meridian Flow closes the books | `[<+->]` on `enumerate`, `\only` swapping one block for another |
| What we have that they do not | A wider `booktabs` table at `\small` |
| Three tiers | Three `tcolorbox`es in `columns`, one of them `\whiteblock`, one `\postitblock`, plus `\tboxed` |
| What the beta showed | `\footnote` inside a `tcolorbox`, `\hyperlink` with `\beamergotobutton` |
| Four quarters to a launch | A TikZ timeline with a `\foreach` axis |
| Where the customers come from | A TikZ bar chart, per-item overlay specifications |
| What would make this plan wrong | A three-column table, `alertblock` |
| Three decisions | `[<+->]` on `enumerate`, `\tboxed` for a figure in running text |
| Assumptions | `\appendix`, so `appendixnumberbeamer` stops the frame counting, and `\beamerreturnbutton` |
| Callouts, the Markdown kinds | Ten of the eleven callout kinds side by side, so a new color can be checked against the rest |

Two constraints the demo keeps, and you should too:

- **Four sections plus an appendix, with short names.** The header bar fits the section names on one line. `\section[short]{long}` puts the short form in the bar and the long form on the section page.
- **A frame with a subtitle gets about one line less.** The band grows by 12.0pt, `\textheight` is fixed, so the body pays for it. Every content frame carries a subtitle except the table of contents, which the contents list already fills.
- **A subtitle should say what backs the title.** The titles in the demo deck are claims, and each subtitle gives the source, the sample or the scope behind the claim: `11 accounts, July to October 2026`, `List price, before any discount`, `Plan for FY27, not actuals`. A subtitle that only restates the title is worth 12.0pt less than the space it takes.

- **A figure cannot name three roles and expect three tones.** `thband` and `thaccent` are one color in the dark themes. The nested market-sizing rings build their ladder from `thaccent!15!thcanvas` and `thaccent!35!thcanvas` up to `thband`, whose labels clear 4.5:1 in every theme, from 4.70:1 in Storm to 13.87:1 in the default. The timeline and the bar chart use separate hues instead, and no label sits inside a bar in the bar chart.

The demo uses `booktabs` and nothing else beyond what the template already loads. `booktabs` is in `texlive-latex-recommended`, which the `texlive` package in `Dockerfile.base` pulls in. `pgfplots` and `siunitx` are deliberately not used, because they are not in that set: the two charts are drawn with plain TikZ instead.
