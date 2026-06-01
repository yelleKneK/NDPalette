test_that("show_palette() draws and returns its input invisibly", {
  f <- tempfile(fileext = ".pdf")
  grDevices::pdf(f)
  on.exit({grDevices::dev.off(); unlink(f)}, add = TRUE)
  res <- show_palette(nd_palette(4))
  expect_identical(res, nd_palette(4))
})

test_that("show_palette() defaults to the full Notre Dame palette", {
  f <- tempfile(fileext = ".pdf")
  grDevices::pdf(f)
  on.exit({grDevices::dev.off(); unlink(f)}, add = TRUE)
  expect_length(show_palette(), 13L)
  expect_identical(show_palette(), nd_palettes$nd)
})

test_that("show_palette() works without labels and without a border", {
  f <- tempfile(fileext = ".pdf")
  grDevices::pdf(f)
  on.exit({grDevices::dev.off(); unlink(f)}, add = TRUE)
  expect_silent(show_palette(nd_palette(6), labels = FALSE, border = NA))
})

test_that("show_palette() accepts a character vector of custom labels", {
  f <- tempfile(fileext = ".pdf")
  grDevices::pdf(f)
  on.exit({grDevices::dev.off(); unlink(f)}, add = TRUE)
  expect_silent(show_palette(nd_palette(6), labels = nd_colors$name[1:6]))
  res <- show_palette(nd_palette(3), labels = c("a", "b", "c"))
  expect_identical(res, nd_palette(3))
})

test_that("show_palette() validates its arguments", {
  f <- tempfile(fileext = ".pdf")
  grDevices::pdf(f)
  on.exit({grDevices::dev.off(); unlink(f)}, add = TRUE)
  expect_error(show_palette(character(0)), "at least one color")
  expect_error(show_palette(nd_palette(3), labels = NA), "labels")
  # A character vector whose length does not match the palette is an error.
  expect_error(show_palette(nd_palette(3), labels = c("a", "b")),
               "one label per color")
  # A non-logical, non-character labels argument is an error.
  expect_error(show_palette(nd_palette(3), labels = 1:3),
               "TRUE, FALSE, or a character vector")
})
