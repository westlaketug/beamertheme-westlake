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
| text, titles, links, blocks, palette | `structure` (from `westlake`) | `themeHTML`, default `00498F` |
| headline progress bar, section-page rule | `structure!60` / `structure!20` | tints of the structure colour |
| percentage on the bar / beside it | `white` / `structure` | on the tint and on paper |
| poster footline title | `title in head/foot` foreground, with its `\insertshorttitle` hyperlink disabled | `white` on `structure!60` |
| `\alert` and alerted blocks | `alerted text` | Beamer's red |
| `westlakeaccent` | defined only | `accentHTML`, default `F18B1C`, for the document's own use |

Every drawing is expressed with `structure`, never with `westlake`: the `themeHTML` value becomes
`westlake`, and `\usecolortheme[named = westlake]{structure}` is the single bridge between the two
names.  The accent is deliberately *not* drawn with — an orange progress bar was tried and rejected
because the percentage label lost its contrast against it.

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
- **Changelog tags.**  `changelog_tags` in `build.lua` maps each version to its date tag, because the
  release workflow tags by date while a changelog heading names a version.

## Workflows and validation

```bash
TEXMFHOME=<tree> l3build ctan   # the honest local build: choose which artwork is rendered
l3build ctan                    # manual, both demos, CTAN tree
l3build changelog               # regenerate CHANGELOG.md
```

The pass criterion is three `Output written` lines, no `^! ` error and no `libxpdf` message, then the
colour check performed on the produced PDFs: `00498F` for the structure and `#6692BC` (= `00498F!60`)
for the bar, with no `F18B1C` at all — the accent is defined, not drawn.
