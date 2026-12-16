#' A screenshot of JupyterLab, in the site's light or dark mode
#'
#' Shows a screenshot of JupyterLab in an article or a README, framed as the
#' sites of r-jupyter frame them. Given a screenshot of each of JupyterLab's
#' themes, the site shows the one that matches its light switch.
#'
#' Take the screenshots at twice the pixel density, of the part of the
#' notebook that matters, such as a cell and its output, with no cell
#' active and the mouse away, so that no toolbar shows. Keep them next to
#' the article, such as in `vignettes/figures/`, or in `man/figures/` for
#' the README and the reference.
#'
#' @param light The path of the screenshot in JupyterLab's light theme,
#'   relative to the document.
#' @param dark The path of the same screenshot in JupyterLab's dark theme,
#'   or `NULL` to show the light one in both modes.
#' @param alt What the screenshot shows, for those who can't see it.
#' @param caption A caption under the screenshot, or `NULL` for none.
#' @param width The width at which to show it, such as `"600px"` or `"80%"`,
#'   or `NULL` for its natural width, up to the width of the page.
#'
#' @returns An object of class `jupyter_screenshot`, which shows as HTML in
#'   R Markdown, and whose [format()] is that HTML.
#' @export
#' @examples
#' jupyterlab_screenshot(
#'   "figures/startup-light.png",
#'   dark = "figures/startup-dark.png",
#'   alt = "library(jupyter) in JupyterLab: the features that work"
#' )
jupyterlab_screenshot <- function(
  light,
  dark = NULL,
  alt,
  caption = NULL,
  width = NULL
) {
  structure(
    list(
      light = light,
      dark = dark,
      alt = alt,
      caption = caption,
      width = width
    ),
    class = "jupyter_screenshot"
  )
}

#' @export
format.jupyter_screenshot <- function(x, ...) {
  img <- function(src, class) {
    sprintf(
      "<img src=\"%s\" alt=\"%s\" class=\"%s\"%s>",
      html_escape(src),
      html_escape(x$alt),
      class,
      if (is.null(x$width)) {
        ""
      } else {
        sprintf(" style=\"width: %s;\"", html_escape(x$width))
      }
    )
  }
  images <- if (is.null(x$dark)) {
    img(x$light, "rj-screenshot-both")
  } else {
    c(img(x$light, "rj-screenshot-light"), img(x$dark, "rj-screenshot-dark"))
  }
  paste(
    c(
      "<figure class=\"rj-screenshot\">",
      images,
      if (!is.null(x$caption)) {
        sprintf("<figcaption>%s</figcaption>", html_escape(x$caption))
      },
      "</figure>"
    ),
    collapse = "\n"
  )
}

#' @export
print.jupyter_screenshot <- function(x, ...) {
  writeLines(format(x, ...))
  invisible(x)
}

#' @exportS3Method knitr::knit_print
knit_print.jupyter_screenshot <- function(x, ...) {
  knitr::asis_output(paste0("\n", format(x), "\n"))
}

html_escape <- function(x) {
  x <- gsub("&", "&amp;", x, fixed = TRUE)
  x <- gsub("<", "&lt;", x, fixed = TRUE)
  x <- gsub(">", "&gt;", x, fixed = TRUE)
  gsub("\"", "&quot;", x, fixed = TRUE)
}
