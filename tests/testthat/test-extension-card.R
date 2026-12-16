example <- function() {
  system.file("examples", "jupyter.example", package = "jupyter.pkgdown")
}

test_that("extension_card() reads the feature from a package's source", {
  card <- extension_card(example())
  expect_s3_class(card, "jupyter_extension_card")
  expect_identical(card$package, "jupyter.example")
  expect_identical(card$feature, "Example")
  expect_identical(card$capability, "r-jupyter.example")
  expect_identical(card$protocols, c(1L, 2L))
  expect_identical(card$extension, "jupyterlab-r-example")
  expect_identical(card$repository, "r-jupyter/jupyter.example")
})

test_that("extension_card() reads an installed package", {
  lib <- withr::local_tempdir()
  dir.create(file.path(lib, "jupyter.example"))
  file.copy(
    file.path(example(), "DESCRIPTION"),
    file.path(lib, "jupyter.example")
  )
  card <- extension_card("jupyter.example", lib.loc = lib)
  expect_identical(card$capability, "r-jupyter.example")
})

test_that("the card shows as text and as Markdown", {
  card <- extension_card(example())
  expect_snapshot(print(card))
  expect_snapshot(cat(card_markdown(card), sep = "\n"))
})

test_that("a package without a feature, or no package, is an error", {
  expect_snapshot(error = TRUE, {
    extension_card("stats")
    extension_card("not.a.package")
  })
})

test_that("pak installs from GitHub when the package says where it is", {
  expect_identical(
    github_repository(
      "https://r-jupyter.github.io/hera/, https://github.com/r-jupyter/hera"
    ),
    "r-jupyter/hera"
  )
  expect_identical(github_repository("https://example.org"), NA_character_)
  card <- extension_card(example())
  card$repository <- NA_character_
  expect_identical(pak_command(card), "pak::pak(\"jupyter.example\")")
})
