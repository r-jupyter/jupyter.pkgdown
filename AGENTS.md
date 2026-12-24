# AGENTS.md

Instructions for coding agents and contributors.

## What this is

The pkgdown template of the r-jupyter R packages, an R package without
functions. Design: [r-jupyter/roadmap#17](https://github.com/r-jupyter/roadmap/issues/17).

- `inst/pkgdown/BS5/_pkgdown.yml`: the defaults of every package's site.
  A package's own `_pkgdown.yml` overrides them.
- `inst/pkgdown/BS5/extra.scss` and `inst/pkgdown/BS5/assets/`: the theme.
- `inst/pkgdown/BS5/assets/doc-popup.js`: what the documentation says of the
  function pointed at, in a popup, read from the pkgdown page that the link
  goes to. `inst/pkgdown/BS5/templates/in-header.html` loads it, and its
  styles are at the end of `extra.scss`. tada.pkgdown has the same script and
  styles: change both together. Pages come from other sites: copy their text
  with `copy()`, never insert their HTML.
- `dev/site/feathers.py`: draws `assets/feathers-*.svg`. Run it from the
  repository's root.
- `R/extension-card.R`: `extension_card()`, for the articles of feature
  packages, from their `Config/jupyter/*` fields. Those fields are the ones
  `jupyter::jupyter_sitrep()` reads: keep both readings the same.
- `R/screenshot.R`: `jupyterlab_screenshot()`, and its styles at the end of
  `extra.scss` (`.rj-screenshot`).
- `vignettes/figures/`: screenshots of the startup message of
  `library(jupyter)`, in JupyterLab's light and dark themes, for the
  article. Taken at twice the pixel density, 960 pixels wide, with no cell
  active.
- `inst/examples/jupyter.example/`: the source of an example feature
  package, for the examples and the tests.
- `vignettes/jupyter.pkgdown.Rmd`: what the template looks like, and how to
  use it. It is the site's *Get started*.

## Invariants

- **Everything every package shares goes here, and nothing that is one
  package's own:** a package's reference sections, articles and URL stay in
  its `_pkgdown.yml`.
- **The navigation bar and the footer look like the website's:** their
  styles follow `_theme/rules.scss` in r-jupyter/r-jupyter.github.io, and
  `assets/paon.svg` and `assets/footer-fan.svg` are copies of its
  `assets/logo.svg` and `assets/footer-fan.svg`. Change both together.
- **No asset is named `logo.svg`:** pkgdown copies a package's own logo to
  that name, over the template's.
- **The look comes from hera's peacock** (`dev/logo/` in r-jupyter/hera).
  Changes to the theme show on every site: build hera's site with them
  before merging.

## Checks

- `R CMD check`, with `NOT_CRAN=true` to run the snapshot tests.
- The Air format check: `air format .`.
- The pkgdown workflow, which builds this package's own site with the
  template.
