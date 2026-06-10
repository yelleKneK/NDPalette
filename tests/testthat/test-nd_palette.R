test_that("nd_palette() returns the Notre Dame primaries for n <= 6", {
  expect_equal(nd_palette(1), "#0c2340")
  expect_equal(nd_palette(2), c("#0c2340", "#d39f10"))
  expect_equal(nd_palette(4),
               c("#0c2340", "#d39f10", "#0a843d", "#1c4f8f"))
  expect_equal(nd_palette(6),
               c("#0c2340", "#d39f10", "#0a843d", "#1c4f8f",
                 "#c1cddd", "#ae9142"))
})

test_that("nd_palette() extends into the former Notre Dame colors", {
  # The primaries are preserved, not replaced, as the count grows.
  expect_equal(nd_palette(8)[1:6], nd_palette(6))
  # Position 7 is the first former Notre Dame color (teal).
  expect_equal(nd_palette(7)[7], "#36deb8")
  expect_equal(nd_palette(13)[7:13],
               c("#36deb8", "#4c1c2a", "#342551", "#a8a600",
                 "#456300", "#e3e361", "#1e1a13"))
})

test_that("nd_palette() finishes with the near-black at the thirteenth anchor", {
  expect_equal(nd_palette(13)[13], "#1e1a13")
  expect_length(nd_palette(13), 13L)
  expect_equal(nd_palette(13), nd_palettes$nd)
})

test_that("nd_palette() interpolates beyond the thirteen anchors", {
  expect_length(nd_palette(20), 20L)
  expect_true(all(grepl("^#[0-9A-Fa-f]{6}$", nd_palette(20))))
})

test_that("nd_palette() with NULL returns the canonical anchor set", {
  expect_equal(nd_palette(), nd_palette(13))          # thirteen ND colors
  expect_equal(nd_palette(), nd_palettes$nd)
  expect_length(nd_palette(palette = "nd_cvd"), 10L)  # ten colorblind colors
})

test_that("nd_palette() never emits excluded or non-brand colors", {
  # Near-white brand tints, the dropped legacy near-whites and grays, the
  # web primaries, and the legacy near-duplicates of the ND primaries
  # must never appear as data colors.
  excluded <- toupper(c(
    "#efe9d9", "#f8f4ec", "#e1e8f2", "#edf2f9",  # warm whites, light sky blues
    "#e6e8fa", "#ebebeb",                        # silver, gray92 (near-white)
    "#808080", "#a8acb5",                        # grey, aluminum
    "#ff0000", "#0000ff", "#008000",             # web red, blue, green
    "#cc0000", "#687b96", "#ccbe70",             # personal colors removed from nd
    "#2c5196", "#191970", "#009900", "#b8860b"   # near-duplicates of primaries
  ))
  emitted <- unlist(lapply(1:40, function(k)
    c(nd_palette(k),
      nd_palette(k, "nd_cvd"),
      nd_palette(k, "former"))))
  expect_false(any(toupper(emitted) %in% excluded))
})

test_that("nd_palette() holds Metallic Gold to sixth so the golds are not paired early", {
  # Dark Sky Blue (the one admissible sky blue) is fifth; Metallic Gold sixth.
  expect_equal(nd_palette(5)[5], "#c1cddd")
  expect_equal(nd_palette(6)[6], "#ae9142")
  # The two golds (Bright Gold, Metallic Gold) do not appear together until six.
  expect_false("#ae9142" %in% nd_palette(5))
  expect_true(all(c("#d39f10", "#ae9142") %in% nd_palette(6)))
})

test_that("nd_palette() honors reverse", {
  expect_equal(nd_palette(2, reverse = TRUE), c("#d39f10", "#0c2340"))
  expect_equal(nd_palette(13, reverse = TRUE), rev(nd_palette(13)))
  expect_equal(nd_palette(reverse = TRUE), rev(nd_palette()))
})

test_that("nd_palette() accepts the ND / notre_dame aliases", {
  expect_identical(nd_palette(3, "ND"), nd_palette(3, "nd"))
  expect_identical(nd_palette(3, "notre_dame"), nd_palette(3, "nd"))
})

test_that("nd_palette() selects the colorblind-friendly ND palette", {
  cvd <- c("#0c2340", "#d39f10", "#36deb8", "#0a843d", "#1c4f8f",
           "#e3e361", "#1e1a13", "#456300", "#c1cddd", "#ae9142")
  expect_equal(nd_palette(palette = "nd_cvd"), cvd)
  expect_equal(nd_palette(3, "nd_cvd"), cvd[1:3])
  expect_length(nd_palette(palette = "nd_cvd"), 10L)
  # Leads with the CVD-safe ND blue + gold pair.
  expect_equal(nd_palette(2, "nd_cvd"), c("#0c2340", "#d39f10"))
  # Aliases resolve to nd_cvd.
  expect_identical(nd_palette(4, "colorblind"), nd_palette(4, "nd_cvd"))
  expect_identical(nd_palette(4, "cvd"), nd_palette(4, "nd_cvd"))
})

test_that("nd_palette() no longer offers the Okabe-Ito palette", {
  expect_error(nd_palette(3, "okabe_ito"), "Unknown 'palette'")
  expect_false("okabe_ito" %in% names(nd_palettes))
})

test_that("nd_palette() no longer offers the Tableau palette", {
  expect_error(nd_palette(2, "tableau"), "Unknown 'palette'")
  expect_false("tableau" %in% names(nd_palettes))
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
  expect_named(nd_palettes, c("nd", "nd_cvd", "former"))
  expect_length(nd_palettes$nd, 13L)
  expect_length(nd_palettes$nd_cvd, 10L)
  expect_length(nd_palettes$former, 7L)
})

test_that("nd_palette() selects the former Notre Dame colors", {
  ft <- c("#36deb8", "#4c1c2a", "#342551", "#a8a600",
          "#456300", "#e3e361", "#1e1a13")
  expect_equal(nd_palette(palette = "former"), ft)
  expect_equal(nd_palette(7, "former"), ft)
  expect_length(nd_palette(palette = "former"), 7L)
  expect_equal(nd_palette(3, "former"), ft[1:3])
  # The former Notre Dame colors are exactly positions 7:13 of nd.
  expect_equal(nd_palette(palette = "former"), nd_palette(13)[7:13])
  expect_equal(nd_palette(palette = "former"),
               nd_palettes$former)
  # The old "former_tertiary" / "former-tertiary" names no longer resolve.
  expect_error(nd_palette(3, "former_tertiary"), "Unknown 'palette'")
  expect_error(nd_palette(3, "former-tertiary"), "Unknown 'palette'")
})

test_that("nd_palette() interpolates the former Notre Dame colors beyond seven", {
  expect_length(nd_palette(12, "former"), 12L)
  expect_true(all(grepl("^#[0-9A-Fa-f]{6}$",
                        nd_palette(12, "former"))))
})

test_that("nd_palette() honors reverse for the former Notre Dame colors", {
  expect_equal(nd_palette(7, "former", reverse = TRUE),
               rev(nd_palette(7, "former")))
})

test_that("nd_tints is the four near-white brand tints", {
  expect_length(nd_tints, 4L)
  expect_named(nd_tints,
               c("warm_white", "light_warm_white",
                 "medium_sky_blue", "light_sky_blue"))
  expect_equal(unname(nd_tints),
               c("#efe9d9", "#f8f4ec", "#e1e8f2", "#edf2f9"))
})

test_that("nd_tints colors are never emitted by nd_palette()", {
  emitted <- unlist(lapply(1:40, function(k)
    c(nd_palette(k),
      nd_palette(k, "nd_cvd"),
      nd_palette(k, "former"))))
  expect_false(any(toupper(emitted) %in% toupper(unname(nd_tints))))
})

test_that("nd_informal_tints are six non-brand soft backgrounds", {
  expect_length(nd_informal_tints, 6L)
  expect_named(nd_informal_tints,
               c("faint_white", "soft_white", "faint_yellow",
                 "soft_yellow_light", "soft_yellow", "soft_yellow_warm"))
  expect_equal(unname(nd_informal_tints),
               c("#fdfcfa", "#faf7f1", "#fefdf3", "#fdf9e6", "#faf3d7",
                 "#f6edc6"))
  # They are backgrounds only and must never appear as data colors.
  emitted <- unlist(lapply(1:40, function(k)
    c(nd_palette(k), nd_palette(k, "nd_cvd"), nd_palette(k, "former"))))
  expect_false(any(toupper(emitted) %in% toupper(unname(nd_informal_tints))))
})
