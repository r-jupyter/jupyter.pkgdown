# jupyter.pkgdown

The [pkgdown](https://pkgdown.r-lib.org) template of the
[r-jupyter](https://github.com/r-jupyter) packages: the look of their
websites, in the colours of [hera](https://paon.science/hera/)'s
peacock, with feathers down the side of the pages, and the same navigation
bar and footer.

It is an R package, as pkgdown expects of templates, without functions:
pkgdown reads its files under `inst/pkgdown/BS5/` when it builds another
package's site. Its own site shows what it looks like:
<https://paon.science/jupyter.pkgdown/>.

## Use it

In the package's `_pkgdown.yml`:

```yaml
url: https://paon.science/<package>/

template:
  package: jupyter.pkgdown
  bootstrap: 5
```

`bootstrap: 5` must be in the package's own file: pkgdown reads it there to
choose the template's `BS5/` folder. Then, in the package's `DESCRIPTION`:

```
Config/Needs/website: r-jupyter/jupyter.pkgdown
```

The GitHub workflow of r-lib/actions, `setup-r-dependencies` with
`needs: website`, then installs the template to build the site. Users who
install the package don't get it.

## For articles

`extension_card()` shows both sides of a feature, the R package and its
JupyterLab extension, from the `Config/jupyter/*` fields of the package's
`DESCRIPTION`: the capability, the protocols, and how to install both. Use
it in the article that explains how a package relates to its extension:

```r
jupyter.pkgdown::extension_card("jupyter.statusbar")
```

Most of what r-jupyter packages do shows in JupyterLab:
`jupyterlab_screenshot()` frames a screenshot, and shows the one of
JupyterLab's light or dark theme that matches the site's light switch:

```r
jupyter.pkgdown::jupyterlab_screenshot(
  "figures/startup-light.png",
  dark = "figures/startup-dark.png",
  alt = "library(jupyter) in JupyterLab"
)
```

## What it holds

- `inst/pkgdown/BS5/_pkgdown.yml`: Bootstrap 5, the light switch, the
  colours, the navigation bar, with the logo of
  [paon.science](https://paon.science/), which links to it, and the footer.
- `inst/pkgdown/BS5/extra.scss`: the colours of the light and dark modes, the
  feathers, the eye before section titles, code blocks.
- `inst/pkgdown/BS5/assets/`: the feathers, the eye, the logo of
  paon.science (`paon.svg`) and the peacock's tail of the footer.
- `dev/site/feathers.py`: draws the feathers.

The design, and the website of the organisation that will share it, are in
[r-jupyter/roadmap#17](https://github.com/r-jupyter/roadmap/issues/17).

## License

MIT, see [LICENSE.md](LICENSE.md).
