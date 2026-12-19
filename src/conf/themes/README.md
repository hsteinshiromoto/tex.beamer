# Themes

A theme file is the only place a colour is chosen. `conf/settings.tex`, `conf/environments.tex` and a deck's own body all paint with roles, never with palette names, so a theme can be swapped without touching anything else.

## Picking one

```sh
make                             # default
make THEME=tokyonight            # Tokyo Night (Night)
make THEME=tokyonight-storm
make THEME=tokyonight-moon
```

Or set it in the deck, above the `\input` of `conf/settings.tex`:

```tex
\def\decktheme{tokyonight}
```

`THEME` on the command line wins, because the Makefile passes it with `-usepretex` and `settings.tex` only falls back with `\providecommand`.

## What ships

| File | Style | Slide | Body text |
| --- | --- | --- | --- |
| `default.tex` | Tokyo Night Day | light `#E1E2E7` | black, 16.23:1 |
| `tokyonight.tex` | Tokyo Night (Night) | dark `#1A1B26` | `#C0CAF5`, 10.59:1 |
| `tokyonight-storm.tex` | Tokyo Night (Storm) | dark `#24283B` | `#C0CAF5`, 9.02:1 |
| `tokyonight-moon.tex` | Tokyo Night (Moon) | dark `#222436` | `#C8D3F5`, 10.26:1 |

`default` is Tokyo Night Day. It is called `default` because it is what a deck gets when it asks for nothing, and the name is the one thing in this folder that is about the template rather than about a palette.

## The roles

A theme must define all 26. A missing one is an undefined colour at the first use, not a fallback.

| Role | What paints with it |
| --- | --- |
| `thcanvas` | the slide surface |
| `think` | body text, table text, box text, figure values |
| `thmuted` | second-level text: axis labels, the `quote` callout |
| `thhighlight` | a surface a shade off the slide |
| `thband` | the frame title band, the title page, the section page |
| `thonband` | any text that sits on a filled accent: the band, a bar in a chart, the digit in an enumerate marker |
| `thaccent` | item markers, rules, the progress bar |
| `thtrack` | the unfilled part of the progress bar, chart axes |
| `thlabel` | block titles, caption names, the abstract title, the `note` callout |
| `thrail` | the header bar and the footer band |
| `thrailbright` | the current section, the current slide number |
| `thrailmid` | the mini frames |
| `thraildim` | the section names that are not current |
| `thrailtext` | the author and the title in the footer |
| `thalert` | `\alert`, the `failure`, `danger` and `bug` callouts |
| `thexample` | `exampleblock`, the `success` callout |
| `thinfo` | the `abstract` callout |
| `thtip` | the `tip` callout |
| `thcaution` | the `question` callout, the post-it frame |
| `thwarn` | the `warning` callout, `\boxed` |
| `thnotice` | the `example` callout |
| `thpaper` | the post-it block's paper |
| `thpaperink` | the text on `thpaper` and `thsheet`; stays dark in every theme, because those two blocks carry their own paper and do not follow the slide |
| `thpaperframe` | the post-it block's frame |
| `thsheet` | the white block's paper |
| `thsheetframe` | the white block's frame |

## Adding one

Copy the nearest file, change the palette, then re-derive the roles. Do not map role to role by name: `thonband` is the surface colour in Day and the slide colour in the dark styles, and a theme that copies the wrong one puts text on its own ground.

Every ratio in a theme file was computed, never estimated. The script that prints the whole table for a role set, including the callout washes, is in the journal entry for 2026-12-19. Three floors apply: 4.5:1 for text, 3:1 for a mark or a frame, and nothing for a pair of surfaces, where the number is still written down so a difference stays visible.
