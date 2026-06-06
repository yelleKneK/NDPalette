test_that("scale_color_nd() returns a ggplot2 Scale", {
  skip_if_not_installed("ggplot2")
  expect_s3_class(scale_color_nd(), "Scale")
})

test_that("scale_fill_nd() returns a ggplot2 Scale", {
  skip_if_not_installed("ggplot2")
  expect_s3_class(scale_fill_nd(), "Scale")
})

test_that("scale_colour_nd() is an alias of scale_color_nd()", {
  skip_if_not_installed("ggplot2")
  expect_identical(scale_colour_nd, scale_color_nd)
})

test_that("the scales take a palette argument (e.g. the colorblind palette)", {
  skip_if_not_installed("ggplot2")
  expect_s3_class(scale_color_nd(palette = "nd_cvd"), "Scale")
  expect_s3_class(scale_fill_nd(palette = "nd_cvd"), "Scale")
  set.seed(113)
  df <- data.frame(x = rnorm(30), y = rnorm(30),
                   g = factor(rep(c("A", "B", "C"), each = 10)))
  p <- ggplot2::ggplot(df, ggplot2::aes(x, y, color = g)) +
    ggplot2::geom_point() +
    scale_color_nd(palette = "nd_cvd")
  built <- ggplot2::ggplot_build(p)
  expect_setequal(unique(built$data[[1]]$colour), nd_palette(3, "nd_cvd"))
  # An unknown palette is rejected at scale-construction time.
  expect_error(scale_color_nd(palette = "bogus"), "Unknown 'palette'")
})

test_that("the nd color scale paints groups with ND colors", {
  skip_if_not_installed("ggplot2")
  set.seed(113)
  df <- data.frame(x = rnorm(30), y = rnorm(30),
                   g = factor(rep(c("A", "B", "C"), each = 10)))
  p <- ggplot2::ggplot(df, ggplot2::aes(x, y, color = g)) +
    ggplot2::geom_point() +
    scale_color_nd()
  built <- ggplot2::ggplot_build(p)
  expect_setequal(unique(built$data[[1]]$colour), nd_palette(3))
})

test_that("the nd fill scale paints groups with ND colors", {
  skip_if_not_installed("ggplot2")
  set.seed(113)
  df <- data.frame(x = factor(c("A", "B", "C")), y = c(1, 2, 3))
  p <- ggplot2::ggplot(df, ggplot2::aes(x, y, fill = x)) +
    ggplot2::geom_col() +
    scale_fill_nd()
  built <- ggplot2::ggplot_build(p)
  expect_setequal(unique(built$data[[1]]$fill), nd_palette(3))
})

test_that("scale reverse flips the color assignment", {
  skip_if_not_installed("ggplot2")
  set.seed(113)
  df <- data.frame(x = rnorm(30), y = rnorm(30),
                   g = factor(rep(c("A", "B", "C"), each = 10)))
  p <- ggplot2::ggplot(df, ggplot2::aes(x, y, color = g)) +
    ggplot2::geom_point() +
    scale_color_nd(reverse = TRUE)
  built <- ggplot2::ggplot_build(p)
  # The first level (A) should receive the last of the three ND colors.
  a_color <- built$data[[1]]$colour[df$g == "A"][1]
  expect_equal(a_color, nd_palette(3)[3])
})
