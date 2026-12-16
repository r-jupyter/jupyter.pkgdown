test_that("a screenshot shows the one of the site's mode", {
  shot <- jupyterlab_screenshot(
    "figures/startup-light.png",
    dark = "figures/startup-dark.png",
    alt = "library(jupyter) in JupyterLab",
    caption = "The startup message"
  )
  expect_snapshot(print(shot))
})

test_that("without a dark screenshot, the light one shows in both modes", {
  shot <- jupyterlab_screenshot("a.png", alt = "A", width = "600px")
  expect_snapshot(print(shot))
})

test_that("text in attributes is escaped", {
  shot <- jupyterlab_screenshot("a.png", alt = "x < y & \"z\"")
  expect_match(
    format(shot),
    "alt=\"x &lt; y &amp; &quot;z&quot;\"",
    fixed = TRUE
  )
})
