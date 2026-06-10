# Notre Dame color palettes.
#
# The default palette, "nd", is a qualitative data palette that
# approximates the University of Notre Dame brand colors
# (https://onmessage.nd.edu/university-branding/colors/). It leads with
# six leading brand colors that read clearly on white and extends, for
# data that need more than six distinguishable categories, through seven
# former Notre Dame brand colors, thirteen anchors in all.
# Past thirteen colors the anchors are interpolated.
#
# A colorblind-friendly ordering of the actual Notre Dame colors is
# offered as the "nd_cvd" palette, and the seven former colors are offered
# on their own as the "former" palette. The four near-white brand tints
# that are too light to read as data on white are exported separately as
# `nd_tints` for backgrounds, fills, and the light end of sequential brand
# ramps; six informal soft page/app backgrounds (not Notre Dame brand
# colors), from a very light warm white to a warm soft yellow, are
# exported as `nd_informal_tints`.
#
# Two design constraints are baked into the data anchors and must be
# preserved:
#   1. The warm whites (Warm White #efe9d9, Light Warm White #f8f4ec)
#      are never returned as data colors by nd_palette(); they are
#      unreadable on a white background.
#   2. Of the three sky blues, only Dark Sky Blue is admissible as a
#      data color; the Medium and Light Sky Blue tints are not.
# None of the four excluded tints appears in the data anchors below, so
# nd_palette() cannot emit them. They live only in `nd_tints`.

# Six leading Notre Dame brand colors, in white-safe priority order; these
# lead the "nd" data palette. Two are the University's current primaries
# (ND Blue, Metallic Gold) and four are secondary brand colors; `nd_colors`
# carries the full brand-role labels. Metallic Gold is held to sixth, after
# Dark Sky Blue, so the two golds (Bright Gold at second, Metallic Gold at
# sixth) are not paired until a plot has six or more groups.
.nd_leading_colors <- c(
  navy          = "#0c2340",  # ND Blue (primary)
  bright_gold   = "#d39f10",  # Bright Gold (anchor gold, secondary)
  green         = "#0a843d",  # Green (secondary)
  bright_blue   = "#1c4f8f",  # Bright Blue (secondary)
  dark_sky_blue = "#c1cddd",  # Dark Sky Blue (secondary; one admissible sky blue)
  metallic_gold = "#ae9142"   # Metallic Gold (primary)
)

# Seven former Notre Dame brand colors: historical brand colors no
# longer in the current brand guide, retained to extend the "nd" data
# palette past six and offered on their own as "former". Ordered to
# introduce new hues early (teal, maroon, purple, olive).
.nd_former_colors <- c(
  teal        = "#36deb8",
  maroon      = "#4c1c2a",
  purple      = "#342551",
  light_olive = "#a8a600",
  dark_olive  = "#456300",
  pale_yellow = "#e3e361",
  black       = "#1e1a13"
)

# The "nd" data palette: the six leading colors followed by seven former
# Notre Dame brand colors, thirteen anchors in all.
.nd_colors <- c(.nd_leading_colors, .nd_former_colors)

# Additional current secondary brand colors from the University palette
# that are catalogued in `nd_colors` for completeness but are not part of
# the curated "nd" data ordering. Medium Blue and Dark Gold sit close to
# Bright Blue / the gold anchors already in the data palette, and Light
# Green is a pale secondary; all three remain available by name through
# nd_color() and feed the colorblind-friendly ordering where they help.
.nd_extra_secondary_colors <- c(
  medium_blue = "#143865",  # Medium Blue (secondary)
  dark_gold   = "#8c7535",  # Dark Gold (secondary)
  light_green = "#b3dac5"   # Light Green (secondary; pale)
)

# Four near-white Notre Dame brand tints, too light to read as data on a
# white background and therefore never returned by nd_palette(). Exported
# as `nd_tints` for backgrounds, fills, and the light end of sequential
# brand ramps.
.nd_tints_colors <- c(
  warm_white       = "#efe9d9",  # Warm White
  light_warm_white = "#f8f4ec",  # Light Warm White
  medium_sky_blue  = "#e1e8f2",  # Medium Sky Blue
  light_sky_blue   = "#edf2f9"   # Light Sky Blue
)

# Six informal tints. These are NOT University of Notre Dame brand colors.
# They are warm page/app backgrounds for use where a white screen is not
# wanted (HTML reports, vignettes, Shiny apps), offered alongside the
# official Warm Whites. The set runs from a very light warm white through
# progressively warmer soft yellows; the two `faint_*` tints sit just off
# pure white (CIE L* about 99) for the lightest touch. Exported as
# `nd_informal_tints` and labelled role = "informal" in `nd_colors`.
.nd_informal_tints_colors <- c(
  faint_white       = "#fdfcfa",  # very light warm white (informal, non-brand)
  soft_white        = "#faf7f1",  # soft warm white (informal, non-brand)
  faint_yellow      = "#fefdf3",  # very light soft yellow (informal, non-brand)
  soft_yellow_light = "#fdf9e6",  # light soft yellow (informal, non-brand)
  soft_yellow       = "#faf3d7",  # soft yellow (informal, non-brand)
  soft_yellow_warm  = "#f6edc6"   # warmer soft yellow (informal, non-brand)
)

# Colorblind-friendly ordering of the actual Notre Dame colors. Rather
# than borrowing a palette from another package, these are Notre Dame
# colors (current and former) reordered by a greedy max-min search that,
# at each step, adds the color that keeps the worst-case minimum CIE-Lab
# Delta-E as large as possible across normal vision and simulated
# deuteranopia, protanopia, and tritanopia (colorspace severity 1, the
# dichromat case). The ten anchors below hold a worst-case Delta-E of
# about 13 across all four conditions, so two through ten categories stay
# distinguishable under the common forms of color vision deficiency. The
# set leads with ND Blue and Bright Gold, the Notre Dame pair that is
# furthest apart under simulation. Past ten anchors, brand colors begin to
# collide under simulation, so the palette stops at ten and interpolates
# beyond it (interpolated colors are not guaranteed CVD-safe).
.nd_cvd_colors <- c(
  navy          = "#0c2340",
  bright_gold   = "#d39f10",
  teal          = "#36deb8",
  green         = "#0a843d",
  bright_blue   = "#1c4f8f",
  pale_yellow   = "#e3e361",
  black         = "#1e1a13",
  dark_olive    = "#456300",
  dark_sky_blue = "#c1cddd",
  metallic_gold = "#ae9142"
)

# Notre Dame Athletics brand colors, kept for reference in `nd_colors`.
# Athletics is a separate brand system: it shares Notre Dame Blue with the
# University, pairs it with a warmer Standard Dome Gold (Pantone 117) and a
# Metallic Dome Gold (Pantone 8642) that has no sanctioned digital value,
# and uses an Irish Green (Pantone 348) one Pantone step from the
# University green (Pantone 347). These are reference only; they never
# enter nd_palette() or the scales.
.nd_athletics_colors <- c(
  athletics_blue     = "#0c2340",  # Notre Dame Blue (shared with University)
  dome_gold          = "#c99700",  # Standard Dome Gold (Pantone 117)
  metallic_dome_gold = NA,         # Metallic Dome Gold (Pantone 8642, no hex)
  irish_green        = "#00843d",  # Irish Green (Pantone 348)
  athletics_white    = "#ffffff"   # White
)

#' Notre Dame color palettes
#'
#' The fixed anchor palettes that back \code{\link{nd_palette}}: the
#' thirteen-color Notre Dame data palette (\code{nd}), the ten-color
#' colorblind-friendly Notre Dame ordering (\code{nd_cvd}), and the seven
#' former Notre Dame brand colors (\code{former}). This object is exported
#' so other tools (for example \pkg{paletteer}) and users who want the raw
#' hexadecimal anchors have a stable object to read.
#'
#' The \code{former} entry holds historical Notre Dame brand colors that
#' are no longer in the current brand guide. They make up colors seven
#' through thirteen of the \code{nd} palette and are also selectable on
#' their own with \code{nd_palette(palette = "former")}. The \code{nd_cvd}
#' entry is a colorblind-friendly reordering of the actual Notre Dame
#' colors (see \code{\link{nd_palette}}).
#'
#' @format A named list of three character vectors of hexadecimal color
#'   strings, of lengths 13 (\code{nd}), 10 (\code{nd_cvd}), and 7
#'   (\code{former}).
#'
#' @seealso \code{\link{nd_palette}} for the palette engine,
#'   \code{\link{nd_colors}} for the full color table with role labels,
#'   and \code{\link{nd_tints}} for the near-white brand tints.
#'
#' @examples
#' nd_palettes$nd
#' nd_palettes$nd_cvd
#' nd_palettes$former
#'
#' @export
nd_palettes <- list(
  nd     = unname(.nd_colors),
  nd_cvd = unname(.nd_cvd_colors),
  former = unname(.nd_former_colors)
)

#' Notre Dame near-white brand tints
#'
#' The four Notre Dame brand tints that are too light to read as data
#' colors on a white background and so are never returned by
#' \code{\link{nd_palette}}: Warm White (\code{#efe9d9}), Light Warm White
#' (\code{#f8f4ec}), Medium Sky Blue (\code{#e1e8f2}), and Light Sky Blue
#' (\code{#edf2f9}). They remain useful brand colors away from the data
#' layer: as panel or page backgrounds, as fills behind text, and as the
#' light end of a sequential brand ramp running from a pale tint to a dark
#' brand color.
#'
#' @format A named character vector of four hexadecimal color strings. The
#'   names (\code{warm_white}, \code{light_warm_white},
#'   \code{medium_sky_blue}, \code{light_sky_blue}) let a tint be selected
#'   by role.
#'
#' @seealso \code{\link{nd_informal_tints}} for six informal (non-brand)
#'   soft backgrounds, \code{\link{nd_palette}} for the data
#'   palette, \code{\link{nd_colors}} for the full color table with role
#'   labels, and \code{\link{nd_palettes}} for the raw anchors.
#'
#' @examples
#' nd_tints
#'
#' # A light background tint behind a Notre Dame plot.
#' nd_tints[["light_sky_blue"]]
#'
#' # A sequential brand ramp from a light tint to a dark brand color.
#' grDevices::colorRampPalette(c(nd_tints[["light_sky_blue"]],
#'                               nd_palette(1)))(5)
#'
#' @export
nd_tints <- .nd_tints_colors

#' Informal soft backgrounds (not Notre Dame brand colors)
#'
#' Six warm tints for use as page or app backgrounds where a white screen
#' is not wanted, for example HTML reports, vignettes, and Shiny apps.
#' \strong{These are not University of Notre Dame brand
#' colors}; they are informal companions to the official Warm Whites in
#' \code{\link{nd_tints}}. Use them only as backgrounds, never as data
#' colors, and do not present them as Notre Dame colors.
#'
#' @format A named character vector of six hexadecimal color strings, from
#'   the lightest tint to the warmest soft yellow. The two \code{faint_*}
#'   tints sit just off pure white (CIE L* about 99) for the lightest touch:
#'   \code{faint_white} (\code{#fdfcfa}), \code{soft_white} (\code{#faf7f1}),
#'   \code{faint_yellow} (\code{#fefdf3}), \code{soft_yellow_light}
#'   (\code{#fdf9e6}), \code{soft_yellow} (\code{#faf3d7}), and
#'   \code{soft_yellow_warm} (\code{#f6edc6}).
#'
#' @seealso \code{\link{nd_tints}} for the official near-white brand
#'   tints, and \code{\link{nd_css}} for the R Markdown stylesheet whose
#'   page background can be set to one of these.
#'
#' @examples
#' nd_informal_tints
#'
#' # A soft-yellow page background behind a Notre Dame plot.
#' nd_informal_tints[["soft_yellow"]]
#'
#' @export
nd_informal_tints <- .nd_informal_tints_colors

# Internal helper: one row of the nd_colors catalog.
.nd_color_row <- function(name, key, hex, brand, role, white_safe,
                          pms = NA_character_, description = NA_character_) {
  data.frame(name = name, key = key, hex = hex, brand = brand, role = role,
             white_safe = white_safe, pms = pms, description = description,
             stringsAsFactors = FALSE)
}

#' Notre Dame colors with brand and role labels
#'
#' A reference table of the Notre Dame colors that \pkg{NDPalette}
#' approximates, each labeled with the brand system it belongs to
#' (University or Athletics) and its role within that system. Where
#' \code{\link{nd_palette}} is a curated, white-safe data palette,
#' \code{nd_colors} is the full catalog: it lists every color the package
#' knows about, including the near-white tints, the informal soft
#' backgrounds, and the Athletics colors, so a color can be found by name
#' and its role understood at a glance.
#'
#' The \code{role} column takes the values \code{"primary"},
#' \code{"secondary"}, \code{"former"}, \code{"tint"}, \code{"informal"},
#' and \code{"neutral"}. The \code{"informal"} rows (the soft yellows of
#' \code{\link{nd_informal_tints}}) are \strong{not} Notre Dame brand
#' colors; they have \code{brand = "none"} and are catalogued only as
#' convenient non-white backgrounds. The five Athletics rows are reference
#' only and are not wired into \code{nd_palette()} or the
#' \code{scale_*_nd()} scales.
#'
#' @format A data frame with one row per color and the columns:
#' \describe{
#'   \item{name}{Display name, for example \code{"ND Blue"}.}
#'   \item{key}{Short snake_case key for \code{\link{nd_color}}, for
#'     example \code{"navy"}. Unique across the table.}
#'   \item{hex}{Hexadecimal color string, or \code{NA} for a color
#'     specified only as a Pantone ink (Metallic Dome Gold).}
#'   \item{brand}{\code{"university"}, \code{"athletics"}, or \code{"none"}
#'     (the informal backgrounds).}
#'   \item{role}{Role within the brand system: \code{"primary"},
#'     \code{"secondary"}, \code{"former"}, \code{"tint"},
#'     \code{"informal"}, or \code{"neutral"}.}
#'   \item{white_safe}{\code{TRUE} if the color reads as a data color on a
#'     white background, \code{FALSE} for the near-white tints, the
#'     informal backgrounds, and white, \code{NA} when there is no hex to
#'     assess.}
#'   \item{pms}{Pantone reference where the brand guidance documents one,
#'     otherwise \code{NA}.}
#'   \item{description}{A short plain-language note on the color: its tier
#'     and its hue. The seven \code{"former"} rows give each color's former
#'     Notre Dame tier (six were \emph{secondary} colors and Purple the lone
#'     \emph{tertiary} color) and the hue, which a hex value or a key like
#'     \code{"maroon"} does not give the tier of.}
#' }
#'
#' @details
#' The seven \code{"former"} colors (teal, maroon, purple, two olives, a
#' pale yellow, and a near-black) are former Notre Dame colors no longer in
#' the current brand guide. In the former brand taxonomy six were
#' \emph{secondary} colors and Purple was the lone \emph{tertiary} color.
#' They are kept to widen the categorical palette past the six leading
#' brand colors; the \code{description} column gives each one's tier and hue. The hex values approximate the University's published brand
#' colors and are not an official color specification. \code{nd_colors} is provided so
#' users can look colors up by role and brand; for plotting, reach for
#' \code{\link{nd_palette}} and the \code{scale_*_nd()} scales, which return
#' only white-safe colors in a curated order.
#'
#' @seealso \code{\link{nd_color}} to pull hex values out of this table by
#'   name or by role, \code{\link{nd_palette}} for the data palette, and
#'   \code{\link{nd_tints}} for the near-white brand tints.
#'
#' @examples
#' nd_colors
#'
#' # The former Notre Dame colors, by role.
#' nd_colors[nd_colors$role == "former", c("name", "hex")]
#'
#' # The Athletics colors.
#' nd_colors[nd_colors$brand == "athletics", c("name", "hex", "pms")]
#'
#' @export
nd_colors <- rbind(
  # University primary colors.
  .nd_color_row("ND Blue", "navy", "#0c2340", "university", "primary", TRUE, "289",
                "Primary. The signature Notre Dame Blue."),
  .nd_color_row("ND Metallic Gold", "metallic_gold", "#ae9142", "university", "primary", TRUE, "10127",
                "Primary. The metallic Notre Dame Gold."),
  # University secondary colors.
  .nd_color_row("Medium Blue", "medium_blue", "#143865", "university", "secondary", TRUE, "2154",
                "Secondary. A deep blue between ND Blue and Bright Blue."),
  .nd_color_row("Bright Blue", "bright_blue", "#1c4f8f", "university", "secondary", TRUE, "2945",
                "Secondary. A bright mid blue."),
  .nd_color_row("Dark Gold", "dark_gold", "#8c7535", "university", "secondary", TRUE, "4495",
                "Secondary. A muted, darker gold."),
  .nd_color_row("Bright Gold", "bright_gold", "#d39f10", "university", "secondary", TRUE, "117",
                "Secondary. A saturated gold; the anchor gold of the data palette."),
  .nd_color_row("Green", "green", "#0a843d", "university", "secondary", TRUE, "347",
                "Secondary. The Notre Dame green."),
  .nd_color_row("Light Green", "light_green", "#b3dac5", "university", "secondary", TRUE, "2246",
                "Secondary. A pale, soft green."),
  .nd_color_row("Dark Sky Blue", "dark_sky_blue", "#c1cddd", "university", "secondary", TRUE, "5376",
                "Secondary. The one sky blue dark enough to use as a data color."),
  # University near-white tints (kept in nd_tints order).
  .nd_color_row("Warm White", "warm_white", "#efe9d9", "university", "tint", FALSE, "4545",
                "Near-white tint. A warm cream for page backgrounds."),
  .nd_color_row("Light Warm White", "light_warm_white", "#f8f4ec", "university", "tint", FALSE, "9064",
                "Near-white tint. A lighter warm cream."),
  .nd_color_row("Medium Sky Blue", "medium_sky_blue", "#e1e8f2", "university", "tint", FALSE, "650",
                "Near-white tint. A pale blue."),
  .nd_color_row("Light Sky Blue", "light_sky_blue", "#edf2f9", "university", "tint", FALSE, "656",
                "Near-white tint. The lightest pale blue."),
  # Former Notre Dame colors, no longer in the current brand guide. In the
  # former brand taxonomy six were SECONDARY colors and Purple was the lone
  # TERTIARY color (the hexes here match Notre Dame's published CMYK values).
  .nd_color_row("Teal", "teal", "#36deb8", "university", "former", TRUE, NA,
                "Former secondary Notre Dame color. A bright teal."),
  .nd_color_row("Maroon", "maroon", "#4c1c2a", "university", "former", TRUE, NA,
                "Former secondary Notre Dame color. A deep maroon (dark brownish red)."),
  .nd_color_row("Purple", "purple", "#342551", "university", "former", TRUE, NA,
                "Former tertiary Notre Dame color; the only former color of the tertiary tier. A dark violet purple."),
  .nd_color_row("Light Olive", "light_olive", "#a8a600", "university", "former", TRUE, NA,
                "Former secondary Notre Dame color. A yellow-green olive."),
  .nd_color_row("Dark Olive", "dark_olive", "#456300", "university", "former", TRUE, NA,
                "Former secondary Notre Dame color. A dark olive green."),
  .nd_color_row("Pale Yellow", "pale_yellow", "#e3e361", "university", "former", TRUE, NA,
                "Former secondary Notre Dame color. A soft chartreuse yellow."),
  .nd_color_row("Black", "black", "#1e1a13", "university", "former", TRUE, NA,
                "Former secondary Notre Dame color. A warm near-black."),
  # Informal soft backgrounds (NOT Notre Dame brand colors), lightest first.
  .nd_color_row("Faint White", "faint_white", "#fdfcfa", "none", "informal", FALSE, NA,
                "Informal background (not an ND brand color). A warm white just off pure white."),
  .nd_color_row("Soft White", "soft_white", "#faf7f1", "none", "informal", FALSE, NA,
                "Informal background (not an ND brand color). A soft warm white."),
  .nd_color_row("Faint Yellow", "faint_yellow", "#fefdf3", "none", "informal", FALSE, NA,
                "Informal background (not an ND brand color). A soft yellow just off pure white."),
  .nd_color_row("Soft Yellow (light)", "soft_yellow_light", "#fdf9e6", "none", "informal", FALSE, NA,
                "Informal background (not an ND brand color). A light, soft warm yellow."),
  .nd_color_row("Soft Yellow", "soft_yellow", "#faf3d7", "none", "informal", FALSE, NA,
                "Informal background (not an ND brand color). A soft yellow."),
  .nd_color_row("Soft Yellow (warm)", "soft_yellow_warm", "#f6edc6", "none", "informal", FALSE, NA,
                "Informal background (not an ND brand color). A warmer soft yellow."),
  # Notre Dame Athletics colors (reference only).
  .nd_color_row("Notre Dame Blue", "athletics_blue", "#0c2340", "athletics", "primary", TRUE, "289",
                "Athletics. Notre Dame Blue, shared with the University."),
  .nd_color_row("Standard Dome Gold", "dome_gold", "#c99700", "athletics", "primary", TRUE, "117",
                "Athletics. The warmer Standard Dome Gold."),
  .nd_color_row("Metallic Dome Gold", "metallic_dome_gold", NA, "athletics", "primary", NA, "8642",
                "Athletics. Metallic Dome Gold; a Pantone metallic ink with no digital hex."),
  .nd_color_row("Irish Green", "irish_green", "#00843d", "athletics", "secondary", TRUE, "348",
                "Athletics. Irish Green, one Pantone step from the University green."),
  .nd_color_row("White", "athletics_white", "#ffffff", "athletics", "neutral", FALSE, NA,
                "Athletics. White.")
)
rownames(nd_colors) <- NULL

#' Look up Notre Dame colors by name or role
#'
#' Returns the hexadecimal values of Notre Dame colors selected either by
#' name (one or more keys or display names from \code{\link{nd_colors}}) or
#' by filtering on \code{role} and \code{brand}. It is the convenient way
#' to grab a specific brand color, or a whole role group, without going
#' through a palette name.
#'
#' @param ... One or more color keys or display names (character), matched
#'   case-insensitively against the \code{key} and \code{name} columns of
#'   \code{\link{nd_colors}}, for example \code{"navy"} or \code{"ND Blue"}.
#'   Supply either names here or a \code{role}/\code{brand} filter, not
#'   both.
#' @param role Optional character vector of roles to keep: any of
#'   \code{"primary"}, \code{"secondary"}, \code{"former"}, \code{"tint"},
#'   \code{"informal"}, and \code{"neutral"}.
#' @param brand Optional character vector of brands to keep:
#'   \code{"university"}, \code{"athletics"}, and/or \code{"none"}.
#'
#' @details
#' Colors are returned in the order they appear in \code{\link{nd_colors}}
#' (for explicit names, in the order requested). The result is an unnamed
#' character vector, so it drops straight into
#' \code{\link[ggplot2]{scale_color_manual}}, base \code{col =} arguments,
#' and anywhere else a color vector is expected. Metallic Dome Gold has no
#' sanctioned digital hex (it is a Pantone metallic ink) and is omitted
#' from the result; naming it explicitly produces a warning so the omission
#' is not silent.
#'
#' @return An unnamed character vector of hexadecimal color strings.
#'
#' @author Ken Kelley \email{kkelley@@nd.edu}
#'
#' @seealso \code{\link{nd_colors}} for the full table and
#'   \code{\link{nd_palette}} for the curated data palette.
#'
#' @examples
#' nd_color("navy")
#' nd_color("navy", "green")
#' nd_color("ND Blue")            # display names work too
#'
#' # A role group: the seven former Notre Dame colors.
#' nd_color(role = "former")
#'
#' # The Athletics colors that have a digital value.
#' nd_color(brand = "athletics")
#'
#' @export
nd_color <- function(..., role = NULL, brand = NULL) {
  tab <- nd_colors
  dots <- unlist(list(...), use.names = FALSE)
  has_filter <- !is.null(role) || !is.null(brand)

  if (length(dots) == 0L && !has_filter) {
    stop("Supply one or more color keys or names, or a 'role' or 'brand' ",
         "to filter by. See nd_colors for the available colors.",
         call. = FALSE)
  }
  if (length(dots) > 0L && has_filter) {
    stop("Supply either color keys/names or a 'role'/'brand' filter, ",
         "not both.", call. = FALSE)
  }

  if (length(dots) > 0L) {
    if (!is.character(dots)) {
      stop("Color selectors must be character (keys or names).",
           call. = FALSE)
    }
    idx <- vapply(dots, function(tok) {
      hit <- which(tolower(tab$key) == tolower(tok) |
                     tolower(tab$name) == tolower(tok))
      if (length(hit) == 0L) NA_integer_ else hit[1L]
    }, integer(1L))
    if (anyNA(idx)) {
      bad <- dots[is.na(idx)]
      stop("Unknown color", if (length(bad) > 1L) "s" else "", ": ",
           paste0("\"", bad, "\"", collapse = ", "),
           ". See nd_colors$key for the available keys.", call. = FALSE)
    }
    out_rows <- tab[idx, , drop = FALSE]
  } else {
    keep <- rep(TRUE, nrow(tab))
    if (!is.null(role)) {
      if (!is.character(role)) {
        stop("'role' must be a character vector.", call. = FALSE)
      }
      keep <- keep & tolower(tab$role) %in% tolower(role)
    }
    if (!is.null(brand)) {
      if (!is.character(brand)) {
        stop("'brand' must be a character vector.", call. = FALSE)
      }
      keep <- keep & tolower(tab$brand) %in% tolower(brand)
    }
    out_rows <- tab[keep, , drop = FALSE]
    if (nrow(out_rows) == 0L) {
      stop("No colors matched that 'role' / 'brand'. See nd_colors for ",
           "the available roles and brands.", call. = FALSE)
    }
  }

  # Metallic Dome Gold has no digital hex; omit it. Warn only when it was
  # named explicitly, so the omission is never silent.
  no_hex <- is.na(out_rows$hex)
  if (any(no_hex) && length(dots) > 0L) {
    warning(paste0(out_rows$name[no_hex], collapse = ", "),
            if (sum(no_hex) > 1L) " have" else " has",
            " no digital hex value (Pantone only) and ",
            if (sum(no_hex) > 1L) "were" else "was", " omitted.",
            call. = FALSE)
  }
  out_rows$hex[!no_hex]
}

# Internal: normalize a user-supplied palette name to its canonical key.
# Accepts the "ND" and "notre_dame" aliases for "nd", and "colorblind"
# and "cvd" for "nd_cvd".
.nd_resolve_palette_name <- function(palette) {
  if (!is.character(palette) || length(palette) != 1L || is.na(palette)) {
    stop("'palette' must be a single character string.", call. = FALSE)
  }
  switch(palette,
    "nd"          = ,
    "ND"          = ,
    "notre_dame"  = ,
    "notredame"   = "nd",
    "nd_cvd"      = ,
    "cvd"         = ,
    "colorblind"  = ,
    "colourblind" = "nd_cvd",
    "former"      = "former",
    stop("Unknown 'palette': \"", palette, "\". Choose one of ",
         "\"nd\", \"nd_cvd\", or \"former\".", call. = FALSE)
  )
}

# Internal: take the first n colors from a fixed anchor vector,
# interpolating with colorRampPalette only when n exceeds the number of
# anchors. The common path (n <= length) returns the anchors verbatim,
# so the exact brand hex values are preserved for small n.
.nd_pick_fixed <- function(cols, n) {
  if (n <= length(cols)) {
    cols[seq_len(n)]
  } else {
    grDevices::colorRampPalette(cols)(n)
  }
}

#' Notre Dame color palette
#'
#' Returns \code{n} colors from a named qualitative palette, and supplies
#' the matching \pkg{ggplot2} discrete color and fill scales. The default
#' palette, \code{"nd"}, approximates the University of Notre Dame brand
#' colors. All functions are exported so the same colors are available in
#' any \pkg{ggplot2} or base graphics call.
#'
#' @param n Number of colors to return. A single positive integer. When
#'   \code{NULL} (the default), the palette's canonical anchor set is
#'   returned: the thirteen Notre Dame colors for \code{"nd"}, the ten
#'   colorblind-friendly colors for \code{"nd_cvd"}, and the seven former
#'   colors for \code{"former"}.
#' @param palette Character string naming the palette. One of
#'   \code{"nd"} (the default), \code{"nd_cvd"}, or \code{"former"}. The
#'   aliases \code{"ND"} and \code{"notre_dame"} are accepted for
#'   \code{"nd"}, and \code{"colorblind"} and \code{"cvd"} for
#'   \code{"nd_cvd"}.
#' @param reverse Logical. If \code{TRUE}, the returned colors (or the
#'   scale's color order) are reversed. Defaults to \code{FALSE}.
#' @param ... For the \code{scale_*_nd} functions, additional arguments
#'   passed to \code{\link[ggplot2]{discrete_scale}} (for example
#'   \code{name}, \code{labels}, or \code{guide}).
#'
#' @details
#' \strong{The Notre Dame palette.} The \code{"nd"} colors approximate
#' the University of Notre Dame brand palette and are ordered as a
#' qualitative data palette. The first six are leading brand colors:
#' ND Blue (navy, \code{#0c2340}), Bright Gold (\code{#d39f10}), Green
#' (\code{#0a843d}), Bright Blue (\code{#1c4f8f}), Dark Sky Blue
#' (\code{#c1cddd}), and Metallic Gold (\code{#ae9142}). Of these, ND Blue
#' and Metallic Gold are the University's two current primaries and the
#' other four are secondary brand colors; \code{\link{nd_colors}} carries
#' the brand and role labels for the full set. Metallic Gold is placed
#' sixth, after Dark Sky Blue, so the two golds are not paired until a plot
#' has six or more groups. Because six
#' categories are often too few, the palette then extends through seven
#' former Notre Dame brand colors (teal, maroon, purple, light olive,
#' dark olive, pale yellow, and a near-black): historical brand colors,
#' no longer in the current brand guide, kept to widen the set of
#' distinguishable categories. They are also available on their own as
#' \code{palette = "former"}. Their inclusion widens the categorical
#' palette and is not a statement about current branding; a color such
#' as purple appearing here should not be read as a current, primary, or
#' signature Notre Dame color. Brand colors that read poorly as data
#' colors on a white background are deliberately excluded and can never
#' be returned: the warm whites and the lighter sky-blue tints (exported
#' separately as \code{\link{nd_tints}}). Among the sky blues only the
#' darkest is admissible.
#'
#' \strong{The colorblind-friendly palette.} The \code{"nd_cvd"} palette
#' is the actual Notre Dame colors (current and former) reordered for
#' people with color vision deficiency, rather than a palette borrowed
#' from elsewhere. The order was derived by a greedy search that, at each
#' step, adds the Notre Dame color keeping the worst-case minimum CIE-Lab
#' Delta-E as large as possible across normal vision and simulated
#' deuteranopia, protanopia, and tritanopia. The ten anchors hold a
#' worst-case Delta-E of about 13 across all four conditions, so two
#' through ten categories stay distinguishable for the common forms of
#' color vision deficiency. It leads with ND Blue and Bright Gold, the
#' Notre Dame pair furthest apart under simulation. Beyond ten colors the
#' palette interpolates, and interpolated colors are not guaranteed to be
#' colorblind-safe.
#'
#' \strong{Ordering and interpolation.} The colors are ordered so that a
#' palette of a few categories uses well-separated hues, with new hues
#' (teal, maroon, purple) introduced early as the count grows. A
#' request for \code{n} colors returns the first \code{n} anchors; when
#' \code{n} exceeds the available anchors the set is interpolated with
#' \code{\link[grDevices]{colorRampPalette}}. The \code{"nd_cvd"} and
#' \code{"former"} palettes draw from their own anchors (ten and seven)
#' and interpolate likewise.
#'
#' \strong{ggplot2 scales.} \code{scale_color_nd()} and
#' \code{scale_fill_nd()} apply a Notre Dame palette to the \code{colour}
#' and \code{fill} aesthetics of a \pkg{ggplot2} plot; both default to the
#' \code{"nd"} palette and take a \code{palette} argument so the
#' colorblind-friendly or former palettes can be used the same way (for
#' example \code{scale_color_nd(palette = "nd_cvd")}).
#' \code{scale_colour_nd()} is a British-spelling alias of
#' \code{scale_color_nd()}.
#'
#' @return For \code{nd_palette}, a character vector of \code{n}
#'   hexadecimal color strings. For the \code{scale_*_nd} functions, a
#'   \pkg{ggplot2} scale object to add to a plot.
#'
#' @author Ken Kelley \email{kkelley@@nd.edu}
#'
#' @seealso \code{\link{nd_colors}} for the full color table with brand
#'   and role labels and \code{\link{nd_color}} to pull colors from it by
#'   name, \code{\link{nd_palettes}} for the raw anchors,
#'   \code{\link{nd_tints}} for the near-white brand tints, and
#'   \code{\link{show_palette}} to preview a palette.
#'
#' @importFrom grDevices colorRampPalette
#'
#' @examples
#' # Two groups: Notre Dame navy and bright gold.
#' nd_palette(2)
#'
#' # The six leading Notre Dame brand colors.
#' nd_palette(6)
#'
#' # Seven or more colors continue into the former Notre Dame colors.
#' nd_palette(8)
#'
#' # The colorblind-friendly Notre Dame ordering.
#' nd_palette(5, palette = "nd_cvd")
#'
#' # The seven former Notre Dame colors on their own.
#' nd_palette(palette = "former")
#'
#' \donttest{
#' # As a ggplot2 scale.
#' set.seed(113)
#' df <- data.frame(x = rnorm(60),
#'                  y = rnorm(60),
#'                  g = factor(rep(c("A", "B", "C"), each = 20)))
#' library(ggplot2)
#' ggplot(df, aes(x, y, color = g)) +
#'   geom_point(size = 2) +
#'   scale_color_nd()
#' }
#'
#' @export
nd_palette <- function(n = NULL, palette = "nd", reverse = FALSE) {
  palette <- .nd_resolve_palette_name(palette)

  if (!is.logical(reverse) || length(reverse) != 1L || is.na(reverse)) {
    stop("'reverse' must be a single logical value (TRUE or FALSE).",
         call. = FALSE)
  }

  anchors <- switch(palette,
    "nd"     = unname(.nd_colors),
    "nd_cvd" = unname(.nd_cvd_colors),
    "former" = unname(.nd_former_colors)
  )

  # n = NULL returns the palette's canonical anchor set.
  if (is.null(n)) {
    if (reverse) anchors <- rev(anchors)
    return(anchors)
  }

  # Validate n: a single positive whole number.
  if (!is.numeric(n) || length(n) != 1L || is.na(n) ||
      n < 1 || n != round(n)) {
    stop("'n' must be a single positive integer, or NULL.", call. = FALSE)
  }
  n <- as.integer(n)

  out <- .nd_pick_fixed(anchors, n)
  if (reverse) out <- rev(out)
  out
}

# Internal: construct a ggplot2 discrete scale across the version
# boundary at which the required `scale_name` positional argument was
# retired. ggplot2 (>= 3.5.0) defaults `scale_name` to deprecated() and
# warns if it is supplied; ggplot2 (< 3.5.0) requires it.
.nd_discrete_scale <- function(aesthetics, palette_fn, ...) {
  if (utils::packageVersion("ggplot2") >= "3.5.0") {
    ggplot2::discrete_scale(aesthetics, palette = palette_fn, ...)
  } else {
    ggplot2::discrete_scale(aesthetics, scale_name = "nd",
                            palette = palette_fn, ...)
  }
}

#' @rdname nd_palette
#' @export
scale_color_nd <- function(palette = "nd", reverse = FALSE, ...) {
  if (!requireNamespace("ggplot2", quietly = TRUE)) {
    stop("Package 'ggplot2' is required for scale_color_nd(). ",
         "Install it with install.packages(\"ggplot2\").", call. = FALSE)
  }
  palette <- .nd_resolve_palette_name(palette)
  .nd_discrete_scale(
    "colour",
    function(k) nd_palette(k, palette = palette, reverse = reverse),
    ...
  )
}

#' @rdname nd_palette
#' @export
scale_fill_nd <- function(palette = "nd", reverse = FALSE, ...) {
  if (!requireNamespace("ggplot2", quietly = TRUE)) {
    stop("Package 'ggplot2' is required for scale_fill_nd(). ",
         "Install it with install.packages(\"ggplot2\").", call. = FALSE)
  }
  palette <- .nd_resolve_palette_name(palette)
  .nd_discrete_scale(
    "fill",
    function(k) nd_palette(k, palette = palette, reverse = reverse),
    ...
  )
}

#' @rdname nd_palette
#' @export
scale_colour_nd <- scale_color_nd
