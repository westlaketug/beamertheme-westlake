[![CTAN Version](https://img.shields.io/ctan/v/beamertheme-westlake)](https://ctan.org/pkg/beamertheme-westlake)
[![GitHub Release](https://img.shields.io/github/v/release/westlaketug/beamertheme-westlake)](https://github.com/westlaketug/beamertheme-westlake/releases/latest)
[![GitHub Last Commit](https://img.shields.io/github/last-commit/westlaketug/beamertheme-westlake)](https://github.com/westlaketug/beamertheme-westlake/commits)
[![Actions Status](https://github.com/westlaketug/beamertheme-westlake/actions/workflows/main.yaml/badge.svg?branch=main)](https://github.com/westlaketug/beamertheme-westlake/actions)
[![GitHub Repo stars](https://img.shields.io/github/stars/westlaketug/beamertheme-westlake)](https://github.com/westlaketug/beamertheme-westlake)

The `westlake` Beamer Theme
===========================

The `westlake` Beamer theme is inspired by West Lake, a famous freshwater lake
in Hangzhou, China, and also inspired by Westlake University.

Overview
--------

To load this theme under the `beamer` class, write the lines

    \usetheme[themeHTML = 00498F,
              tint.title = 20, tint.body   = 10,
              tint.light = 30, tint.medium = 60, tint.strong = 90,
              logobg = <file>, logobg.op = <fp>, lbadge = <file>,
              mainbg = <file>, mainbg.op = <fp>, rbadge = <file>,
              basebg = <file>, basebg.op = <fp>]{westlake}

to set the theme color and graphics, and add the `poster` key

    \usetheme[poster, themeHTML = 00498F,
              leftlogo = <file>, rightlogo = <file>]{westlake}

on top of `beamerposter` to get the poster layout, with the two logos of its
title page.  A logo that is not given gives its space to the title.  The color
is written as the six hexadecimal digits of the HTML notation, and the default
is the Exploration Blue of the university visual identity, so the theme draws
everything with `structure`.  The five `tint.*` keys set the levels of that
colour (10, 20, 30, 60 and 90 percent); block bodies, block titles, the
footline, rules and bars use them.  The `accentHTML` key defines the Knowledge Orange
as `westlakeaccent` for the document's own highlighting; the theme itself does
not use it.

See `beamertheme-westlake.pdf` for more. Happy TeXing!

Issues
------

The issue tracker for `beamertheme-westlake` is currently located
[on GitHub](https://github.com/westlaketug/beamertheme-westlake/issues).

Build status
------------

This project uses [GitHub Actions](https://github.com/features/actions)
as a hosted continuous integration service. For each commit, the build status
is tested using the current release of TeX Live.

_Current build status:_ ![build status](https://github.com/westlaketug/beamertheme-westlake/actions/workflows/main.yaml/badge.svg?branch=main)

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
