# Tests for the Notre Dame R Markdown stylesheet helpers.

test_that("nd_css() returns a single CSS string with the canonical colors", {
  css <- nd_css()
  expect_type(css, "character")
  expect_length(css, 1L)
  expect_true(grepl("#0c2340", css))   # ND Blue
  expect_true(grepl("#d39f10", css))   # Bright Gold
  expect_false(grepl("{{", css, fixed = TRUE))  # no unfilled placeholders
})

test_that("nd_css() colors come from nd_colors() (single source of truth)", {
  css <- nd_css()
  # Every color in the stylesheet is a package color, so it agrees with
  # the plotting scales and cannot drift.
  expect_true(grepl(nd_color("navy"),          css, fixed = TRUE))
  expect_true(grepl(nd_color("bright_gold"),   css, fixed = TRUE))
  expect_true(grepl(nd_color("metallic_gold"), css, fixed = TRUE))
  expect_true(grepl(nd_color("green"),         css, fixed = TRUE))
  expect_true(grepl(nd_color("bright_blue"),   css, fixed = TRUE))
  expect_true(grepl(nd_tints[["light_warm_white"]], css, fixed = TRUE))
})

test_that("nd_css() uses Warm White as the soft non-white page background", {
  css <- nd_css()
  expect_true(grepl(paste0("--nd-background:       ", nd_tints[["warm_white"]]),
                    css, fixed = TRUE))
})

test_that("nd_css() never emits the stale, pre-correction colors", {
  css <- nd_css()
  for (stale in c("#011344", "#a7931d", "#c29800", "#e2e260", "#1e1913")) {
    expect_false(grepl(stale, css, fixed = TRUE),
                 info = paste("stale color leaked:", stale))
  }
})

test_that("nd_css() is offline by default and adds no web fonts", {
  css <- nd_css()
  expect_false(grepl("googleapis", css, fixed = TRUE))
  expect_false(grepl("@import", css, fixed = TRUE))
  expect_true(grepl("Helvetica Neue", css, fixed = TRUE))   # system font stack
})

test_that("nd_css(web_fonts = TRUE) adds the open-source Google Fonts", {
  css <- nd_css(web_fonts = TRUE)
  expect_true(grepl("fonts.googleapis.com", css, fixed = TRUE))
  expect_true(grepl("Montserrat", css, fixed = TRUE))   # body sans
  expect_true(grepl("Zilla Slab", css, fixed = TRUE))   # heading slab serif
  expect_false(grepl("{{", css, fixed = TRUE))          # all placeholders filled
})

test_that("nd_css() validates web_fonts", {
  expect_error(nd_css(web_fonts = NA), "web_fonts")
  expect_error(nd_css(web_fonts = "yes"), "web_fonts")
  expect_error(nd_css(web_fonts = c(TRUE, FALSE)), "web_fonts")
})

test_that("nd_css(path) writes the stylesheet and returns the path", {
  f <- tempfile(fileext = ".css")
  res <- nd_css(f)
  expect_identical(res, f)
  expect_true(file.exists(f))
  expect_true(any(grepl("#0c2340", readLines(f, warn = FALSE))))
})

test_that("the shipped nd.css matches nd_css() output (no drift on disk)", {
  shipped <- nd_css_path()
  expect_true(file.exists(shipped))
  f <- tempfile(fileext = ".css")
  nd_css(f)
  # Both files are produced by nd_css(), so they must agree line for line;
  # a mismatch means the shipped copy is stale and should be regenerated.
  expect_identical(readLines(shipped, warn = FALSE),
                   readLines(f, warn = FALSE))
})

test_that("nd_css_path() points at an installed file", {
  p <- nd_css_path()
  expect_type(p, "character")
  expect_true(file.exists(p))
  expect_match(p, "nd\\.css$")
})

test_that("html_nd_document() builds an rmarkdown output format", {
  skip_if_not_installed("rmarkdown")
  fmt <- html_nd_document(toc = TRUE)
  expect_s3_class(fmt, "rmarkdown_output_format")
})
