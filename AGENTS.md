# beamertheme-westlake

The `westlake` Beamer theme: one `beamer` theme, `beamerthemewestlake.sty`, built from
`beamertheme-westlake.dtx` and shipped to CTAN.  It carries **no image**: the logo, the two badges and
the two background slices are taken from the installed `westlakethesis` bundle, which owns them, and
the sources live in that repository's untracked `resources/` directory.  The theme's two colours are
the two colours of the university visual identity, so a Westlake deck needs no colour option at all.

## Shared rules

Repository etiquette, LaTeX writing style, `expl3` source style, manuals and DocStrip, the git/PR
workflow and tooling upkeep are **machine-global**: see the `repo-rules` skill at
`~/.config/opencode/skills/repo-rules/SKILL.md`.  Do not copy them here; the bullets below are this
repository's own exceptions and traps.

## Environment

- TeX Live 2026 at `/usr/local/texlive/2026`; `l3build` from it.  Every command runs in the
  repository root.
- `pdflatex` typesets the manual and both demos (`typesetexe` is `l3build`'s default); no other engine
  is needed.
- Building the demos locally needs the artwork of `westlakethesis` **in the TeX tree**: `kpsewhich
  westlake-logo.pdf` must find it.  A local build therefore shows the colour of the *installed*
  bundle, not of the working copy next door — see the first pitfall.

## Project layout

| path | what it is |
|---|---|
| `beamertheme-westlake.dtx` | the whole theme: readme block, documentation and implementation |
| `beamertheme-westlake.ins` | DocStrip driver; also writes `README.md` from the dtx `<readme>` block |
| `build.lua` | `l3build` configuration: version, date, `changelog_tags`, demos, CTAN upload |
| `beamertheme-westlake-demo.tex` | the presentation demo, attached to the manual |
| `beamertheme-westlake-poster-demo.tex` | the `poster` layout demo |
| `scripts/get-extract-changes.sh` | fetches `scripts/docext-extract-changes.lua` (downloaded, ignored) |
| `CHANGELOG.md` | generated from the `\changes` entries by `l3build changelog` |
| `.github/` | `tl_packages`, three workflows, dependabot and funding |

Generated and ignored: `build/`, `*.pdf`, `*.zip` at the root, the LaTeX auxiliary files and the
downloaded changelog extractor.

## Conventions and pitfalls

- **`README.md` is generated.**  `beamertheme-westlake.ins` writes it from the dtx `<readme>` block, so
  edit the dtx and run `l3build unpack`, then copy `build/unpacked/README.md` over the tracked one;
  editing `README.md` alone loses the change at the next unpack.
- **The colour pair, and what draws.**  `themeHTML` (default `00498F`, Exploration Blue) defines
  `westlake`, and `\usecolortheme[named = westlake]{structure}` is the one place the two names meet:
  every drawing in the theme is expressed with `structure` (or its tint scale), not with `westlake`.
  `accentHTML` (default `F18B1C`, Knowledge Orange) only defines `westlakeaccent` for the author's
  own highlighting.  The five tint keys (`tint.body = 10`, `tint.title = 20`,
  `tint.light = 30`, `tint.medium = 60`, `tint.strong = 90`) produce five opaque
  mixes of the accent with white paper: `westlake@body`, `@title`, `@light`,
  `@medium` and `@strong`.  Block bodies use `body` and block titles `title`;
  title text keeps its native `structure`, `alerted text.fg` or `example text.fg`
  foreground.  The section rule runs `title` to `strong`, the progress bar is
  `medium` with a white label, and the footline is `light` (black), `medium`
  (white) and `strong` (white).  The `*.op` values 0.1, 0.2 and 0.4 belong to the
  background artwork and are not tints.
- **All tint percentages come from one group: 10, 20, 30, 60, 90.**  Do not
  reintroduce 40, 50, 80, 0.5 or block-fill opacity 0.8: no block has a second transparency factor.
  Percentages are mixed toward white only; do not mix black into a tint or a block title foreground
  (native `structure`, `alerted text.fg` and `example text.fg` are used for title text).
- **The tints must be defined from `westlake`, not from `structure`.**  At package load
  `\colorlet{...}{structure!20!white}` still sees Beamer's default blue because the `structure`
  alias is synced later; `structure.fg` is not an xcolor colour there either.  Use `westlake` in the
  `\colorlet` lines, and `westlake@…` in the blocks, palette, rules, bar and background shapes.
- **The poster footline title is a hyperlink.**  `\insertshorttitle` goes through beamer's
  `\hyperlinkpresentationend`, and the poster's `colorlinks, allcolors = structure` would paint it
  `structure` blue on the `westlake@strong` title box.  The footline locally disables that internal
  hyperlink so `title in head/foot`'s white foreground survives; keep the override if the footline
  is changed.
- **The repository is not the CTAN identity.**  The package lives at
  `westlaketug/beamertheme-westlake`, which is also `build.lua`'s `repository` and the readme block's
  badge and issue links, while `maintainid = "myhsia"` is the account the CTAN upload authenticates
  as.  They are not interchangeable: deriving the repository from `maintainid` is how the links
  pointed at the wrong place until v0.2D.
- **The artwork comes from another repository.**  A local build resolves the five images through
  `kpsewhich`, so it renders the artwork of the *installed* `westlakethesis`; to see an unreleased
  artwork change, point `TEXMFHOME` at a tree holding the working copy's `media/` (a build against the
  old bundle looks perfectly green and shows the old colours).
- **A damaged image does not fail the build.**  `pdflatex`'s `libxpdf` prints `libxpdf: Syntax Error:
  Couldn't read xref table` / `PDF file is damaged - attempting to reconstruct xref table` and carries
  on with a repaired copy; measured on 2026-12-12 with a PDF whose cross-reference table had shifted.
  Grep the log for `libxpdf` before believing a demo that "built fine".
- **A release needs three edits.**  `build.lua` (`version`, `date`), the `\westlake@date` and
  `\westlake@version` definitions in the dtx, and a `changelog_tags` line mapping the new version to
  the **date tag** the release will carry; without that line the changelog link points at
  `beamertheme-westlake-vX.Y` and 404s.
- **The manual tolerates overfull code lines.**  macrocode lines that exceed the measure are reported
  and accepted up to ~63 pt; a paragraph in the documentation prose is not, so rewrap it.

## Workflows

```bash
l3build ctan                 # manual + both demos + the CTAN tree; the routine check (~2 min)
l3build doc                  # the three documents only
l3build unpack               # .sty and README.md into build/unpacked
l3build changelog            # regenerate CHANGELOG.md; needs the extractor once
bash scripts/get-extract-changes.sh   # fetch the changelog extractor (network, once per clone)
TEXMFHOME=<tree> l3build ctan         # build against artwork of one's choosing
```

## Validation

`l3build ctan` must end with `Output written` for `beamertheme-westlake-demo.pdf`,
`beamertheme-westlake-poster-demo.pdf` and `beamertheme-westlake.pdf`, with no `^! ` line and no
`libxpdf` message in the output.  The colour criterion is measured on the built PDFs, not assumed:
decode their content streams and expect `00498F` for the structure and the five opaque levels:
`0.9 0.92862 0.95609` (10 body), `0.8 0.85725 0.91216` (20 title),
`0.7 0.78587 0.86824` (30 light), `0.4 0.57176 0.73647` (60 medium) and
`0.1 0.35764 0.60469` (90 strong); native `1 0 0` alerted and `0 0.5 0` example title text with
their `1 0.8 0.8` / `0.8 0.9 0.8` title bands and `1 0.9 0.9` / `0.9 0.95 0.9` bodies; no `0.8`
block-fill opacity; and no `F18B1C` at all — the accent is defined, never drawn.

## CI

| workflow | trigger | what it does |
|---|---|---|
| `main.yaml` | every push and pull request | matrix over ubuntu/macos/windows: changelog gate, then `l3build ctan -q -H` |
| `release.yaml` | a `20*` tag or manual dispatch | changelog gate, `l3build tag`, `l3build ctan`, `l3build upload`, then a release under a **date** tag |
| `cache.yaml` | daily 09:41 UTC | keeps the TeX Live cache warm for the other two |

CI installs `westlakethesis` from CTAN, so it tests against the released artwork — the same caveat as
the local build above, and the reason a new colour must be released in the bundle before a theme demo
can show it.

## Git style

See the global `repo-rules` skill for `type(scope): summary`, the commit gate and the PR workflow.
Repository scopes: `theme`, `media`, `build`, `ci`.
