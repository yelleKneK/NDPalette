test_that("nd_colors is a well-formed reference table", {
  expect_s3_class(nd_colors, "data.frame")
  expect_named(nd_colors,
               c("name", "key", "hex", "brand", "role", "white_safe", "pms",
                 "description"))
  expect_equal(nrow(nd_colors), 31L)
  expect_type(nd_colors$name, "character")
  expect_type(nd_colors$key, "character")
  expect_type(nd_colors$hex, "character")
  expect_type(nd_colors$brand, "character")
  expect_type(nd_colors$role, "character")
  expect_type(nd_colors$white_safe, "logical")
  expect_type(nd_colors$pms, "character")
  expect_type(nd_colors$description, "character")
})

test_that("nd_colors labels former-color tiers: six secondary, purple tertiary", {
  former <- nd_colors[nd_colors$role == "former", ]
  expect_equal(nrow(former), 7L)
  expect_false(any(is.na(former$description)))
  # Each former color is labeled by its proper tier (secondary or tertiary).
  expect_match(former$description,
               "[Ff]ormer (secondary|tertiary) Notre Dame color", all = TRUE)
  # The teal names its underlying hue.
  expect_match(nd_colors$description[nd_colors$key == "teal"], "teal")
  # Purple is the ONLY former tertiary color; the other six are secondary.
  expect_equal(former$key[grepl("tertiary", former$description)], "purple")
  expect_equal(sum(grepl("secondary", former$description)), 6L)
  # Every catalog row has a description.
  expect_false(any(is.na(nd_colors$description)))
})

test_that("nd_colors keys and names are unique", {
  expect_false(any(duplicated(nd_colors$key)))
  expect_false(any(duplicated(nd_colors$name)))
})

test_that("nd_colors uses a fixed brand and role vocabulary", {
  expect_true(all(nd_colors$brand %in% c("university", "athletics", "none")))
  expect_true(all(nd_colors$role %in%
                    c("primary", "secondary", "former", "tint",
                      "informal", "neutral")))
})

test_that("nd_colors non-NA hex values are valid six-digit hex", {
  hx <- nd_colors$hex[!is.na(nd_colors$hex)]
  expect_true(all(grepl("^#[0-9A-Fa-f]{6}$", hx)))
})

test_that("the nd palette anchors are catalogued as white-safe ND colors", {
  # Every one of the thirteen data colors is a white-safe University row
  # in the catalog (the catalog also holds extra official colors that are
  # not part of the curated data palette, so this is a subset relation).
  m <- match(nd_palettes$nd, nd_colors$hex)
  expect_false(anyNA(m))
  expect_true(all(nd_colors$brand[m] == "university"))
  expect_true(all(nd_colors$white_safe[m]))
  expect_true(all(nd_colors$role[m] %in% c("primary", "secondary", "former")))
})

test_that("nd_colors catalogs the three extra official secondary colors", {
  for (k in c("medium_blue", "dark_gold", "light_green")) {
    row <- nd_colors[nd_colors$key == k, ]
    expect_equal(nrow(row), 1L)
    expect_equal(row$brand, "university")
    expect_equal(row$role, "secondary")
    expect_true(row$white_safe)
  }
  expect_equal(nd_color("medium_blue"), "#143865")
  expect_equal(nd_color("dark_gold"),   "#8c7535")
  expect_equal(nd_color("light_green"), "#b3dac5")
})

test_that("nd_colors catalogs the six informal soft backgrounds", {
  inf <- nd_colors[nd_colors$role == "informal", ]
  expect_equal(inf$key, c("faint_white", "soft_white", "faint_yellow",
                          "soft_yellow_light", "soft_yellow", "soft_yellow_warm"))
  expect_equal(inf$hex, unname(nd_informal_tints))
  expect_true(all(inf$brand == "none"))      # not Notre Dame brand colors
  expect_true(all(!inf$white_safe))          # backgrounds, not data colors
})

test_that("nd_colors marks only ND Blue and Metallic Gold as primary", {
  univ_primary <- nd_colors$key[nd_colors$brand == "university" &
                                  nd_colors$role == "primary"]
  expect_equal(univ_primary, c("navy", "metallic_gold"))
})

test_that("nd_colors tints match nd_tints and are not white-safe", {
  tint_rows <- nd_colors[nd_colors$role == "tint", ]
  expect_equal(tint_rows$hex, unname(nd_tints))
  expect_equal(tint_rows$key, names(nd_tints))
  expect_true(all(!tint_rows$white_safe))
})

test_that("nd_colors carries the five Athletics reference rows", {
  ath <- nd_colors[nd_colors$brand == "athletics", ]
  expect_equal(ath$key,
               c("athletics_blue", "dome_gold", "metallic_dome_gold",
                 "irish_green", "athletics_white"))
  # Athletics shares Notre Dame Blue with the University.
  expect_equal(ath$hex[ath$key == "athletics_blue"], "#0c2340")
  # Standard Dome Gold and Irish Green carry their Pantone references.
  expect_equal(ath$pms[ath$key == "dome_gold"], "117")
  expect_equal(ath$pms[ath$key == "irish_green"], "348")
})

test_that("nd_colors gives Metallic Dome Gold an NA hex but a Pantone code", {
  mdg <- nd_colors[nd_colors$key == "metallic_dome_gold", ]
  expect_true(is.na(mdg$hex))
  expect_true(is.na(mdg$white_safe))
  expect_equal(mdg$pms, "8642")
})

test_that("nd_color() returns hex by key", {
  expect_equal(nd_color("navy"), "#0c2340")
  expect_equal(nd_color("navy", "green"), c("#0c2340", "#0a843d"))
  # A vector argument is flattened like separate arguments.
  expect_equal(nd_color(c("navy", "green")), c("#0c2340", "#0a843d"))
})

test_that("nd_color() returns an unnamed vector", {
  expect_null(names(nd_color("navy", "green")))
})

test_that("nd_color() matches display names and is case-insensitive", {
  expect_equal(nd_color("ND Blue"), "#0c2340")
  expect_equal(nd_color("nd blue"), "#0c2340")
  expect_equal(nd_color("NAVY"), "#0c2340")
})

test_that("nd_color() selects a role group", {
  expect_equal(nd_color(role = "former"), nd_palette(palette = "former"))
  expect_equal(nd_color(role = "tint"), unname(nd_tints))
})

test_that("nd_color() selects a brand and drops colors without a hex", {
  expect_equal(nd_color(brand = "athletics"),
               c("#0c2340", "#c99700", "#00843d", "#ffffff"))
  # Filtering by brand does not warn about the omitted Pantone-only color.
  expect_warning(nd_color(brand = "athletics"), regexp = NA)
})

test_that("nd_color() combines role and brand filters", {
  expect_equal(nd_color(role = "primary", brand = "university"),
               c("#0c2340", "#ae9142"))
})

test_that("nd_color() warns and omits when a hexless color is named", {
  expect_warning(res <- nd_color("metallic_dome_gold"), "no digital hex")
  expect_equal(res, character(0))
})

test_that("nd_color() validates its arguments", {
  expect_error(nd_color(), "Supply one or more")
  expect_error(nd_color("navy", role = "primary"), "not both")
  expect_error(nd_color("bogus"), "Unknown color")
  expect_error(nd_color(1), "must be character")
  expect_error(nd_color(role = "nonexistent"), "No colors matched")
})
