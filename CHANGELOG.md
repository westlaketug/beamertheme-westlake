## [beamertheme-westlake-v0.2C](https://github.com/westlaketug/beamertheme-westlake/releases/tag/2026-12-22)

- Keep the space between the poster blocks at its `\linespread{1.0}` value: a larger leading inflated the `\baselineskip` that separates two blocks, while the tightening before each block stayed fixed.
- Take the theme color as the six hexadecimal digits of the HTML notation: the `themeHTML` option replaces `themeRGB` and defaults to the Exploration Blue `00498F` of the university, and the new `accentHTML` option defines its Knowledge Orange `F18B1C` as `westlakeaccent` for the document's own highlighting.
- Point the repository links at the westlaketug organisation, which maintains the package; the `maintainid` of the CTAN upload is unchanged.
- Unify the accent tints and block surfaces on the five documented tint levels, so every block uses the same opacity-free palette.
- Indent the itemize levels by one em and keep the framed badge inside its slot on the poster.
- Keep the poster footline title white when it is a hyperlink.

## [beamertheme-westlake-v0.2B](https://github.com/westlaketug/beamertheme-westlake/releases/tag/2026-12-10)

- Refresh the university and Westlake logo and badge images.
- Stop the page progress bar at `\appendix`: it fills to the end of the main matter, and the footer shows the main-matter page count.
- Provide the `poster` option: a title page with two optional logos, the `\institute` slot, a three-box footline, the `tcolorbox` inner theme and coloured links.
- Load the theme before `beamerposter`: the outer theme sets the text margins of a presentation, and the other order keeps the margins of a slide.
- Stop shipping the artwork: the five images are distributed by the `westlakethesis` bundle, and the sources live in its `resources/` directory.
- Document the RGB range of `themeRGB` and the value type of the `*.op` keys, and add a generic poster demo.

## [beamertheme-westlake-v0.2A](https://github.com/westlaketug/beamertheme-westlake/releases/tag/2026-03-06)

- Use vector images for the logo and the badges, so they scale without loss.
- Rename the `themergb` option to `themeRGB` and give the default colour as an RGB triple, so the theme colour is the university colour; compress the background images.

## [beamertheme-westlake-v0.1B](https://github.com/westlaketug/beamertheme-westlake/releases/tag/2026-03-04)

- Provide the `logobg`, `mainbg` and `basebg` options with their `*.op` opacity, and the `lbadge` and `rbadge` options; a badge is drawn only when it is given.

## [beamertheme-westlake-v0.1A](https://github.com/westlaketug/beamertheme-westlake/releases/tag/2026-03-02)

- Provide the first version of the `Westlake` Beamer Theme, with the demo and the CI.
