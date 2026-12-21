---
name: beamertheme-westlake
description: Use when working on this repository — the design of the Westlake Beamer theme, its two colour options, its poster layout, and how its demos borrow the artwork of another bundle.
license: MIT
compatibility: opencode
metadata:
  audience: maintainers
  scope: project
---

# Westlake Beamer Theme

A presentation and poster theme for Westlake University, driven by two colour options that default to
the two colours of the university visual identity.  What this skill adds over reading the dtx is which
beamercolor is wired to which element, why the accent is a full-strength orange with a black label, and
why the theme carries no artwork of its own.

## Repository rules

Repository etiquette, LaTeX writing style, `expl3` source style, manuals and DocStrip, the git/PR
workflow and tooling upkeep are **machine-global**: see the `repo-rules` skill.  This skill carries
only the project's design.

## Background

The theme is a `beamer` colour theme plus an outer theme: `\usecolortheme[named = westlake]{structure}`
makes the whole deck inherit one colour, and the outer theme draws the background, the progress bar,
the title page and — with the `poster` option — the poster title page and footline.  The inner theme
is `rounded`, with `tcolorbox` added on a poster.

The artwork is deliberately absent: the five images belong to `westlakethesis`, which ships them to
CTAN.  The theme therefore renders with whatever version of that bundle is installed, and the demos
name the files as `westlakethesis` names them.

## Current work

| element | beamercolor or colour | value |
|---|---|---|
| text, titles, links | `structure` (from `westlake`) | `themeHTML`, default `00498F` |
| five accent levels | `westlake@body`, `@title`, `@light`, `@medium`, `@strong` | `tint.body`–`tint.strong`; defaults 10, 20, 30, 60, 90, all mixed with white |
| block title / block body | `westlake@title` with native title fg / `westlake@body` with black text | title text is native `structure`, `alerted text.fg` or `example text.fg`; no black mix |
| footline palette | primary light + black, secondary medium + white, tertiary strong + white | opaque |
| headline progress bar, section-page rule | medium with a white percentage label / title-to-strong | keeps the 60 % bar distinct from the 90 % header/footline |
| poster footline title | `title in head/foot` foreground, with its `\insertshorttitle` hyperlink disabled | white on `westlake@medium` |
| `\alert` and alerted blocks | `alerted text` | Beamer's red, native in alerted title text |
| `westlakeaccent` | defined only | `accentHTML`, default `F18B1C`, for the document's own use |

Every drawing is expressed with `structure` (or the `westlake@…` tints derived from `westlake`), never
with `westlake` directly in a shape.  The accent is deliberately *not* drawn with — an orange progress
bar was tried and rejected because the percentage label lost its contrast against it.  The tints are
opaque and all percentages belong to one group (`10, 20, 30, 60, 90`): block bodies stay at 10,
block titles stay pale at 20, and title text stays native `structure`, alerted or example colour
rather than turning white or being mixed with black.  Background artwork retains its own `*.op`
opacity keys (0.1, 0.2, 0.4); those are not tint levels.

## Conventions

- **Two options, HTML values.**  `themeHTML` (the structure colour) and `accentHTML` (a colour the
  document may use) take the six hexadecimal digits of the HTML notation, exactly as they appear in
  the logo (`00498F`, `F18B1C`).  There is no `themeRGB` anymore, and an HTML value has no comma, so
  the old "brace immediately after the `=`" rule is gone.
- **The class is the only caller of `themeHTML`.**  `westlakethesis` passes the Exploration Blue in
  its `beamer` and `poster` modes; a standalone document relies on the default.
- **No image, no path.**  The demos and the manual name `westlake-logo.pdf`, `westlake-badge-en.pdf`
  and the two `westlake-paint-*.png` files and resolve them from the TeX tree; never add them to this
  repository, and never assume the working copy next door is what gets used.
- **`README.md` comes from the dtx.**  The `<readme>` block is the source; `l3build unpack` writes the
  file and the tracked copy is synced from `build/unpacked/`.
- **The poster footline title stays in its box foreground.**  Beamer wraps
  `\insertshorttitle` in `\hyperlinkpresentationend`; the poster's coloured links would paint it
  `structure` blue on the tinted title box, so the footline disables that internal hyperlink
  locally.
- **Tint definitions use `westlake`, not `structure`.**  At package load `structure` is still
  Beamer's default blue (the alias is synced later), and `structure.fg` is not an xcolor colour
  there.  The `\colorlet{westlake@…}` lines therefore mix `westlake`; the rest of the theme uses the
  `westlake@…` names.
- **One numeric group, no second opacity.**  Percentages are 10/20/30/60/90 throughout and are
  mixed with white only; never mix black into a tint or block-title foreground.  Block fills
  carry no additional `\pgfsetfillopacity`, and the progress bar is 60 with a white label so it does
  not merge with the 80 header/footline dark.
- **Changelog tags.**  `changelog_tags` in `build.lua` maps each version to its date tag, because the
  release workflow tags by date while a changelog heading names a version.

## Workflows and validation

```bash
TEXMFHOME=<tree> l3build ctan   # the honest local build: choose which artwork is rendered
l3build ctan                    # manual, both demos, CTAN tree
l3build changelog               # regenerate CHANGELOG.md
```

The pass criterion is three `Output written` lines, no `^! ` error and no `libxpdf` message, then the
colour check performed on the produced PDFs: `00498F` for the structure and its five opaque levels
(`0.9 0.92862 0.95609`, `0.8 0.85725 0.91216`, `0.7 0.78587 0.86824`, `0.4 0.57176 0.73647`,
`0.1 0.35764 0.60469`), native alerted/example title text (`1 0 0`, `0 0.5 0`) and their block
colours, no block-fill transparency, and no `F18B1C` at all — the accent is defined, not drawn.
