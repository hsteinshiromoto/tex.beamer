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
- [7. Colors](#7-colors)

# 3. Repository Structure

```
.
├── CITATION.cff
├── CITATION.cff-e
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
│   │   ├── environments.tex    <- Environments settings
│   │   └── settings.tex
│   ├── fonts                   <- Vendored Jost*, see section 5
│   │   ├── Jost-400-Book.otf
│   │   ├── Jost-400-BookItalic.otf
│   │   ├── Jost-700-Bold.otf
│   │   ├── Jost-700-BoldItalic.otf
│   │   ├── AUTHORS.txt
│   │   └── OFL.txt
│   ├── imgs
│   │   └── logo.eps
│   └── main.tex
└── tex.beamer.code-workspace
```

# 4. How to Run

## 4.1. Compiling your deck
```bash
$ make
```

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

The bar sets its section names in letterspaced capitals. It uses `\navcaps`, which tracks at 10 units, and not the `\allcaps` the rest of a deck uses, which tracks at 15. Helvetica sets wider capitals than Jost\* at the same size, and at 15 units the three section names of the demo deck overflowed the bar by 2.88pt on every frame. Raise the tracking back toward 15 if you put the bar on a narrower typeface, and lower it if you add more sections.

# 6. Slide Layout

## 6.1. Header

A dark bar runs across the top of every slide. It shows the name of each section. The current
section is light and the other sections are dim.

Under each section name sits one bullet per slide of that section. The bullet of the current
slide is filled. The bullets together show the position of the slide in the whole deck.

## 6.2. Footer

A dark band runs across the bottom of every slide except the title slide. It shows three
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

The `headline` and `footline` templates sit under the `% Headline` and `% Footline` banners in `src/conf/settings.tex`. The colors use the Tokyo Night palette, which the same file defines. `tnbgdark` paints both bars. `tnblue` fills the progress bar and `tnfggutter` paints its track.

The header bar centers its contents with the `ht` and `dp` keys of its `beamercolorbox`. Their
sum sets the height of the bar. Change one and change the other by the same amount, or the
title page and the section pages move too. Those pages draw a blue band down to `\headheight`.

The `frametitle` template sits under the `% Frametitle` banner in the same file. Its `sep` key
sets the padding on all four sides at once. It therefore sets the height of the blue band and
the indent of the title together. `leftskip` adds to the left side alone, so use it to set the
indent without a change to the height.

`sep` and `leftskip` must always sum to 0.3cm, which is 8.5358pt. That is the left indent the stock beamer template uses, and the two keys share the job of producing it.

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

A frame subtitle adds a second strutted line of 12.0pt, which takes the band to 30.38pt and 12.4% of `\textheight`. No frame in the demo deck uses one.

# 7. Colors

The deck uses the Tokyo Night palette on a pure black background. `src/conf/settings.tex` defines every color under the `% Tokyo Night (Black) palette` banner, with a `tn` prefix on each name.

The accents and the text colors come verbatim from `lua/tokyonight/colors/storm.lua` in [folke/tokyonight.nvim](https://github.com/folke/tokyonight.nvim). That one file holds the shared palette, and every official style reuses it: `day.lua`, `moon.lua`, `night.lua` and `storm.lua` differ only in their surface colors. The styles resolve from the file names in that directory, so those four are the complete set, and **there is no official black style**.

The black surfaces follow the community OLED variants instead, which agree with each other: [Tokyo Night Blackout](https://vscodethemes.com/e/EdmundYong.tokyo-night-blackout/tokyo-night-blackout), [Tokyo Night Void](https://socket.dev/vscode/package/satorucode.tokyo-night-void) and [tokyonight-oled](https://github.com/yungzyx/tokyonight-oled) all keep the palette and force the main surface to pure black. Blackout keeps its sidebar at the Night `bg_dark` of `#16161E`, and the header and footer bands here do the same.

Three commands set the surface, and every other color reads against them:

```tex
\setbeamercolor{background canvas}{bg=tnbg}
\setbeamercolor{normal text}{fg=tnfg,bg=tnbg}
\setbeamercolor{structure}{fg=tnblue}
```

| Role | Color | Value |
| --- | --- | --- |
| Slide background | `tnbg` | `#000000` |
| Header and footer bands | `tnbgdark` | `#16161E` |
| Box background | `tnbghighlight` | `#292E42` |
| Body text | `tnfg` | `#C0CAF5` |
| Secondary text | `tnfgdark` | `#A9B1D6` |
| Accent, frame title band, bullets | `tnblue` | `#7AA2F7` |
| Dim text in the header | `tndarkfive` | `#737AA2` |
| Current slide number | `tncyan` | `#7DCFFF` |
| Progress bar track | `tnfggutter` | `#3B4261` |
| `\alert` and alert blocks | `tnred` | `#F7768E` |
| Example blocks | `tngreen` | `#9ECE6A` |

The accents are pastels. They are built to carry text on a dark ground, not to carry white text on themselves. White on `tnblue` reaches 2.52:1, which fails WCAG AA. The frame title band, the section title page and the enumerate markers therefore put `tnbg` on `tnblue`, which reaches 8.34:1. Keep that rule when you add a colored band of your own.

Beamer picks its own colors for `\alert` and for the `alertblock` and `exampleblock` environments, and both were chosen for a white slide. The stock `example text` is `green!50!black`, which reads as a muddy olive on black. `src/conf/settings.tex` therefore repoints both:

```tex
\setbeamercolor{alerted text}{fg=tnred}
\setbeamercolor{example text}{fg=tngreen}
```

`block title alerted` and `block title example` inherit from those two, so the block titles follow. No block title in this template carries a filled background, so an alert title can never land on the blue band.

The four surface colors are the whole difference between the variants. Change them and leave everything else alone:

```tex
% Night
\definecolor{tnbg}{HTML}{1A1B26}
\definecolor{tnbgdark}{HTML}{16161E}
\definecolor{tnbgdarkone}{HTML}{0C0E14}
\definecolor{tnbghighlight}{HTML}{292E42}

% Storm
\definecolor{tnbg}{HTML}{24283B}
\definecolor{tnbgdark}{HTML}{1F2335}
\definecolor{tnbgdarkone}{HTML}{1B1E2D}
\definecolor{tnbghighlight}{HTML}{292E42}
```

The bands sit 1.168:1 against the pure black slide. That reads as a clear edge, and it is more separation than the Storm pairing gives at 1.068:1.

The Material colors that earlier versions of this template used stay defined above the Tokyo Night block, so a deck that names `gblue700` or `gred500` still compiles.

Two things do not follow the palette, because they are content and not theme:

- `src/imgs/logo.eps` is black line art. It is near invisible on the dark slide. Replace it with a light version of your own logo.
- The post-it block and the white block keep their light backgrounds on purpose. Both set `coltext=tnbg` in `src/conf/environments.tex` so their text stays readable.
