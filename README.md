[![CTAN Version](https://img.shields.io/ctan/v/beamertheme-westlake)](https://ctan.org/pkg/beamertheme-westlake)
[![GitHub Release](https://img.shields.io/github/v/release/myhsia/beamertheme-westlake)](https://github.com/myhsia/beamertheme-westlake/releases/latest)
[![GitHub Last Commit](https://img.shields.io/github/last-commit/myhsia/beamertheme-westlake)](https://github.com/myhsia/beamertheme-westlake/commits)
[![Actions Status](https://github.com/myhsia/beamertheme-westlake/actions/workflows/main.yaml/badge.svg?branch=main)](https://github.com/myhsia/beamertheme-westlake/actions)
[![GitHub Repo stars](https://img.shields.io/github/stars/myhsia/beamertheme-westlake)](https://github.com/myhsia/beamertheme-westlake)

The `westlake` Beamer Theme
===========================

The `westlake` Beamer theme is inspired by West Lake, a famous freshwater lake
in Hangzhou, China, and also inspired by Westlake University.

Overview
--------

To load this theme under the `beamer` class, write the lines

    \usetheme[themeRGB={0, 70, 134},
              logobg = <file>, logobg.op = <fp>, lbadge = <file>,
              mainbg = <file>, mainbg.op = <fp>, rbadge = <file>,
              basebg = <file>, basebg.op = <fp>]{westlake}

to set the theme color and graphics, and add the `poster` key

    \usetheme[poster, themeRGB={0, 70, 134},
              leftlogo = <file>, rightlogo = <file>]{westlake}

on top of `beamerposter` to get the poster layout, with the two logos of its
title page.  A logo that is not given gives its space to the title.  Write the
`themeRGB` triple with the brace immediately after the `=`, without a space:
a space there lets the option list be split at the commas of the triple, while
a space before the `=` is harmless and keeps the values aligned.

See `beamertheme-westlake.pdf` for more. Happy TeXing!

Issues
------

The issue tracker for `beamertheme-westlake` is currently located
[on GitHub](https://github.com/myhsia/beamertheme-westlake/issues).

Build status
------------

This project uses [GitHub Actions](https://github.com/features/actions)
as a hosted continuous integration service. For each commit, the build status
is tested using the current release of TeX Live.

_Current build status:_ ![build status](https://github.com/myhsia/beamertheme-westlake/actions/workflows/main.yaml/badge.svg?branch=main)

Copyright and License
---------------------

Copyright (C) 2026 by Mingyu Xia \<myhsia@outlook.com\>

This work may be distributed and/or modified under the conditions
of the LaTeX Project Public License (LPPL), either version 1.3c of
this license or (at your option) any later version.
The latest version of this license is in

    http://www.latex-project.org/lppl.txt

and version 1.3c or later is part of all distributions of LaTeX
version 2008 or later.

This work has the LPPL maintenance status `maintained`.

The Current Maintainer of this work is **Mingyu Xia**.
