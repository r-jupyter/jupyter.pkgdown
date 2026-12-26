#' The card of a feature: its R package and its JupyterLab extension
#'
#' A feature of r-jupyter is an R package, where the kernel runs, and a
#' JupyterLab extension, where JupyterLab runs, that speak a protocol.
#' `extension_card()` shows both sides of a feature, from the fields the
#' package declares in its `DESCRIPTION`, which `jupyter::jupyter_sitrep()`
#' reads too:
#'
#' ```
#' Config/jupyter/feature: Status bar
#' Config/jupyter/capability: r-jupyter.statusbar
#' Config/jupyter/protocols: 1
#' Config/jupyter/extension: jupyterlab-r-statusbar
#' ```
#'
#' Use it in the article of a package's site that explains how the package
#' relates to its extension. In an R Markdown chunk, the card shows as a
#' table and the commands that install both sides.
#'
#' @param package The name of an installed package, or the path to the
#'   source of a package: a directory with a `DESCRIPTION` file.
#' @param lib.loc Where to look for an installed package, as in
#'   [utils::packageDescription()].
#'
#' @returns An object of class `jupyter_extension_card`: a list with
#'   `package`, `version`, `feature`, `capability`, `protocols` (integers),
#'   `extension` and `repository`. It prints as text, and shows as Markdown
#'   in R Markdown.
#' @export
#' @examples
#' # The source of an example package, shipped with jupyter.pkgdown
#' example <- system.file("examples", "jupyter.example", package = "jupyter.pkgdown")
#' extension_card(example)
extension_card <- function(package, lib.loc = NULL) {
  desc <- read_description(package, lib.loc)
  missing <- setdiff(feature_fields, names(desc))
  if (length(missing)) {
    stop(
      sprintf(
        "%s doesn't declare a feature: its DESCRIPTION has no %s.",
        desc$Package,
        paste0("Config/jupyter/", missing, collapse = ", ")
      ),
      call. = FALSE
    )
  }
  structure(
    list(
      package = desc$Package,
      version = desc$Version,
      feature = desc$feature,
      capability = desc$capability,
      protocols = parse_protocols(desc$protocols),
      extension = desc$extension,
      repository = github_repository(c(desc$URL, desc$BugReports))
    ),
    class = "jupyter_extension_card"
  )
}

feature_fields <- c("feature", "capability", "protocols", "extension")

# The fields of a package's DESCRIPTION, from its source or its
# installation, with Config/jupyter/ dropped from the names of the
# feature's fields.
read_description <- function(package, lib.loc = NULL) {
  path <- file.path(package, "DESCRIPTION")
  desc <- if (file.exists(path)) {
    as.list(read.dcf(path)[1, ])
  } else {
    found <- suppressWarnings(
      utils::packageDescription(package, lib.loc = lib.loc)
    )
    if (!inherits(found, "packageDescription")) {
      stop(
        sprintf(
          "%s is neither an installed package nor the source of one.",
          package
        ),
        call. = FALSE
      )
    }
    unclass(found)
  }
  names(desc) <- sub("^Config/jupyter/", "", names(desc))
  desc
}

# The versions of a protocol, from a string such as "1, 2", as
# jupyter::jupyter_sitrep() reads them.
parse_protocols <- function(protocols) {
  parts <- trimws(strsplit(protocols, ",", fixed = TRUE)[[1]])
  versions <- suppressWarnings(as.integer(parts))
  versions[!is.na(versions) & versions > 0L & parts == versions]
}

# "owner/repo" of the first GitHub URL among the package's URL and
# BugReports, for pak.
github_repository <- function(urls) {
  urls <- unlist(strsplit(urls, "[,[:space:]]+"))
  found <- regmatches(
    urls,
    regexpr("(?<=github\\.com/)[^/]+/[^/#?]+", urls, perl = TRUE)
  )
  if (length(found)) sub("\\.git$", "", found[[1]]) else NA_character_
}

#' @export
format.jupyter_extension_card <- function(x, ...) {
  c(
    sprintf("Feature:              %s", x$feature),
    sprintf("R package:            %s %s", x$package, x$version),
    sprintf("JupyterLab extension: %s", x$extension),
    sprintf("Capability:           %s", x$capability),
    sprintf("Protocols:            %s", protocols_text(x$protocols)),
    "",
    "Where JupyterLab runs, then reload the page:",
    paste0("  ", pixi_command(x)),
    paste0("  ", conda_command(x)),
    "Where the kernel runs, in R:",
    paste0("  ", pak_command(x))
  )
}

#' @export
print.jupyter_extension_card <- function(x, ...) {
  writeLines(format(x, ...))
  invisible(x)
}

#' @exportS3Method knitr::knit_print
knit_print.jupyter_extension_card <- function(x, ...) {
  knitr::asis_output(paste(card_markdown(x), collapse = "\n"))
}

card_markdown <- function(x) {
  c(
    "",
    sprintf("| Feature | %s |", x$feature),
    "| --- | --- |",
    sprintf("| R package | `%s` %s |", x$package, x$version),
    sprintf("| JupyterLab extension | `%s` |", x$extension),
    sprintf("| Capability | `%s` |", x$capability),
    sprintf("| Protocols | %s |", protocols_text(x$protocols)),
    "",
    "Where JupyterLab runs, with [Pixi](https://pixi.sh), in a project that",
    "uses conda-forge:",
    "",
    "```sh",
    pixi_command(x),
    "```",
    "",
    "or with conda or mamba:",
    "",
    "```sh",
    conda_command(x),
    "```",
    "",
    "Then reload the page.",
    "",
    "Where the kernel runs, in R:",
    "",
    "```r",
    pak_command(x),
    "```",
    ""
  )
}

protocols_text <- function(protocols) {
  if (length(protocols)) paste(protocols, collapse = ", ") else "none"
}

# The extensions are on conda-forge, and not on PyPI.
pixi_command <- function(x) {
  paste("pixi add", x$extension)
}

conda_command <- function(x) {
  paste("conda install -c conda-forge", x$extension)
}

pak_command <- function(x) {
  source <- if (is.na(x$repository)) x$package else x$repository
  sprintf("pak::pak(\"%s\")", source)
}
