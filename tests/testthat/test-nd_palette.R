test_that("nd_palette() returns Notre Dame colors for n <= 6", {
  expect_equal(nd_palette(1), "#0c2340")
  expect_equal(nd_palette(2), c("#0c2340", "#d39f10"))
  expect_equal(nd_palette(4),
               c("#0c2340", "#d39f10", "#0a843d", "#1c4f8f"))
  expect_equal(nd_palette(6),
               c("#0c2340", "#d39f10", "#0a843d", "#1c4f8f",
                 "#ae9142", "#c1cddd"))
})

test_that("nd_palette() pivots to Tableau for n >= 7", {
  p7 <- nd_palette(7)
  expect_length(p7, 7L)
  expect_equal(p7[1], "#4E79A7")                 # first Tableau color
  expect_false(any(p7 %in% nd_palette(6)))       # no ND colors leak in
  expect_length(nd_palette(10), 10L)
})

test_that("nd_palette() interpolates beyond the Tableau anchors", {
  expect_length(nd_palette(14), 14L)             # more than 10 anchors
  expect_true(all(grepl("^#[0-9A-Fa-f]{6}$", nd_palette(14))))
})

test_that("nd_palette() with NULL returns the canonical anchor set", {
  expect_equal(nd_palette(), nd_palette(6))            # six ND colors
  expect_equal(nd_palette(), nd_palettes$nd)
  expect_length(nd_palette(palette = "tableau"), 10L)
  expect_length(nd_palette(palette = "okabe_ito"), 8L)
})

test_that("nd_palette() never emits excluded brand colors", {
  # Warm White, Light Warm White, Medium Sky Blue, Light Sky Blue must
  # never appear as data colors on a white background.
  excluded <- c("#efe9d9", "#f8f4ec", "#e1e8f2", "#edf2f9")
  emitted <- unlist(lapply(1:40, function(k)
    c(nd_palette(k),
      nd_palette(k, "tableau"),
      nd_palette(k, "okabe_ito"))))
  expect_false(any(tolower(emitted) %in% excluded))
})

test_that("nd_palette() admits Dark Sky Blue as the sixth color", {
  # The one sky blue that is admissible appears, and only at position 6.
  expect_equal(nd_palette(6)[6], "#c1cddd")
  expect_false("#c1cddd" %in% nd_palette(5))
})

test_that("nd_palette() honors reverse", {
  expect_equal(nd_palette(2, reverse = TRUE), c("#d39f10", "#0c2340"))
  expect_equal(nd_palette(6, reverse = TRUE), rev(nd_palette(6)))
  expect_equal(nd_palette(reverse = TRUE), rev(nd_palette()))
})

test_that("nd_palette() accepts the ND / notre_dame aliases", {
  expect_identical(nd_palette(3, "ND"), nd_palette(3, "nd"))
  expect_identical(nd_palette(3, "notre_dame"), nd_palette(3, "nd"))
})

test_that("nd_palette() selects alternative palettes", {
  expect_equal(nd_palette(2, "tableau"), c("#4E79A7", "#E15759"))
  expect_equal(nd_palette(3, "okabe_ito"),
               c("#0072B2", "#D55E00", "#009E73"))
})

test_that("nd_palette() validates its arguments", {
  expect_error(nd_palette(0), "positive integer")
  expect_error(nd_palette(2.5), "positive integer")
  expect_error(nd_palette(-1), "positive integer")
  expect_error(nd_palette(c(1, 2)), "positive integer")
  expect_error(nd_palette(NA), "positive integer")
  expect_error(nd_palette(2, "bogus"), "Unknown 'palette'")
  expect_error(nd_palette(2, reverse = NA), "reverse")
})

test_that("nd_palettes is the three fixed anchor vectors", {
  expect_named(nd_palettes, c("nd", "tableau", "okabe_ito"))
  expect_length(nd_palettes$nd, 6L)
  expect_length(nd_palettes$tableau, 10L)
  expect_length(nd_palettes$okabe_ito, 8L)
})
