# Notre Dame color palettes.
#
# The default palette, "nd", is built from the official University of
# Notre Dame brand colors
# (https://onmessage.nd.edu/university-branding/colors/). Two design
# constraints are baked into the anchor set below and must be preserved:
#   1. The warm whites (Warm White #efe9d9, Light Warm White #f8f4ec)
#      are never used as data colors; they are unreadable on a white
#      background.
#   2. Of the three sky blues, only Dark Sky Blue is admissible; the
#      Medium and Light Sky Blue tints are never used as data colors.
# Neither excluded color appears in the vectors below, so the engine
# cannot emit them.

# The six Notre Dame data colors, in white-safe priority order: navy,
# bright gold, green, bright blue, metallic gold, dark sky blue.
.nd_colors <- c(
  navy          = "#0c2340",  # ND Blue (primary)
  bright_gold   = "#d39f10",  # Bright Gold (anchor gold)
  green         = "#0a843d",  # Green
  bright_blue   = "#1c4f8f",  # Bright Blue
  metallic_gold = "#ae9142",  # ND Metallic Gold
  dark_sky_blue = "#c1cddd"   # Dark Sky Blue (the one admissible sky blue)
)

# Tableau 10: the qualitative fallback used once more than six colors
# are needed.
.nd_tableau_colors <- c(
  "#4E79A7", "#E15759", "#59A14F", "#B07AA1", "#F28E2B",
  "#76B7B2", "#EDC948", "#9C755F", "#FF9DA7", "#BAB0AC"
)

# Okabe and Ito (2008) colorblind-safe qualitative palette, offered as
# an alternative for users who request it.
.nd_okabe_ito_colors <- c(
  "#0072B2", "#D55E00", "#009E73", "#CC79A7",
  "#E69F00", "#56B4E9", "#F0E442", "#999999"
)

#' Notre Dame color palettes
#'
#' The three fixed anchor palettes that back \code{\link{nd_palette}}:
#' the six Notre Dame brand data colors (\code{nd}), the ten-color
#' Tableau 10 palette (\code{tableau}), and the eight-color Okabe-Ito
#' colorblind-safe palette (\code{okabe_ito}). This object is exported
#' so other tools (for example \pkg{paletteer}) and users who want the
#' raw hexadecimal anchors have a stable object to read.
#'
#' @format A named list of three character vectors of hexadecimal color
#'   strings, of lengths 6, 10, and 8.
#'
#' @seealso \code{\link{nd_palette}}
#'
#' @examples
#' nd_palettes$nd
#'
#' @export
nd_palettes <- list(
  nd        = unname(.nd_colors),
  tableau   = .nd_tableau_colors,
  okabe_ito = .nd_okabe_ito_colors
)

# Internal: normalize a user-supplied palette name to its canonical key.
# Accepts the "ND" and "notre_dame" aliases for "nd".
.nd_resolve_palette_name <- function(palette) {
  if (!is.character(palette) || length(palette) != 1L || is.na(palette)) {
    stop("'palette' must be a single character string.", call. = FALSE)
  }
  switch(palette,
    "nd"         = ,
    "ND"         = ,
    "notre_dame" = ,
    "notredame"  = "nd",
    "tableau"    = "tableau",
    "okabe-ito"  = ,
    "okabe_ito"  = "okabe_ito",
    stop("Unknown 'palette': \"", palette, "\". Choose one of ",
         "\"nd\", \"tableau\", or \"okabe_ito\".", call. = FALSE)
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

# Internal: the "nd" selection rule. Six or fewer colors come from the
# Notre Dame set; seven or more pivot to Tableau.
.nd_pick_nd <- function(n) {
  if (n <= 6L) {
    unname(.nd_colors[seq_len(n)])
  } else {
    .nd_pick_fixed(.nd_tableau_colors, n)
  }
}

#' Notre Dame color palette
#'
#' Returns \code{n} colors from a named qualitative palette, and supplies
#' the matching \pkg{ggplot2} discrete color and fill scales. The default
#' palette, \code{"nd"}, is built from the official University of Notre
#' Dame brand colors. All functions are exported so the same colors are
#' available in any \pkg{ggplot2} or base graphics call.
#'
#' @param n Number of colors to return. A single positive integer. When
#'   \code{NULL} (the default), the palette's canonical anchor set is
#'   returned: the six Notre Dame colors for \code{"nd"}, the ten Tableau
#'   colors for \code{"tableau"}, and the eight Okabe-Ito colors for
#'   \code{"okabe_ito"}.
#' @param palette Character string naming the palette. One of
#'   \code{"nd"} (the default), \code{"tableau"}, or \code{"okabe_ito"}.
#'   The aliases \code{"ND"} and \code{"notre_dame"} are accepted for
#'   \code{"nd"}.
#' @param reverse Logical. If \code{TRUE}, the returned colors (or the
#'   scale's color order) are reversed. Defaults to \code{FALSE}.
#' @param ... For the \code{scale_*_nd} functions, additional arguments
#'   passed to \code{\link[ggplot2]{discrete_scale}} (for example
#'   \code{name}, \code{labels}, or \code{guide}).
#'
#' @details
#' \strong{The Notre Dame palette.} The \code{"nd"} colors are drawn from
#' the official University of Notre Dame brand palette: ND Blue (navy,
#' \code{#0c2340}), Bright Gold (\code{#d39f10}), Green (\code{#0a843d}),
#' Bright Blue (\code{#1c4f8f}), ND Metallic Gold (\code{#ae9142}), and
#' Dark Sky Blue (\code{#c1cddd}). Brand colors that read poorly as data
#' colors on a white background are deliberately excluded and can never
#' be returned: the warm whites and the lighter sky-blue tints. Among the
#' sky blues only the darkest is admissible.
#'
#' \strong{The six-or-fewer rule.} A qualitative palette of a few crisp,
#' well-separated hues serves most plots well, but readability degrades
#' as more colors are forced from a small branded set. So \code{"nd"}
#' uses the Notre Dame colors when six or fewer are needed and pivots to
#' the ten-color Tableau palette when seven or more are needed. Past ten
#' colors the Tableau anchors are interpolated with
#' \code{\link[grDevices]{colorRampPalette}}. The \code{"tableau"} and
#' \code{"okabe_ito"} palettes always draw from their own anchors.
#'
#' \strong{ggplot2 scales.} \code{scale_color_nd()} and
#' \code{scale_fill_nd()} apply the \code{"nd"} palette to the
#' \code{colour} and \code{fill} aesthetics of a \pkg{ggplot2} plot.
#' \code{scale_colour_nd()} is a British-spelling alias of
#' \code{scale_color_nd()}.
#'
#' @return For \code{nd_palette}, a character vector of \code{n}
#'   hexadecimal color strings. For the \code{scale_*_nd} functions, a
#'   \pkg{ggplot2} scale object to add to a plot.
#'
#' @author Ken Kelley \email{kkelley@@nd.edu}
#'
#' @references
#' Okabe, M., & Ito, K. (2008). \emph{Color universal design (CUD): How
#'   to make figures and presentations that are friendly to colorblind
#'   people}. \url{https://jfly.uni-koeln.de/color/}
#'
#' @seealso \code{\link{nd_palettes}}
#'
#' @importFrom grDevices colorRampPalette
#'
#' @examples
#' # Two groups: Notre Dame navy and bright gold.
#' nd_palette(2)
#'
#' # The full six-color Notre Dame set.
#' nd_palette(6)
#'
#' # Seven or more colors pivot to Tableau.
#' nd_palette(8)
#'
#' # An alternative palette, reversed.
#' nd_palette(3, palette = "okabe_ito", reverse = TRUE)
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

  # n = NULL returns the palette's canonical anchor set.
  if (is.null(n)) {
    out <- switch(palette,
      "nd"        = unname(.nd_colors),
      "tableau"   = .nd_tableau_colors,
      "okabe_ito" = .nd_okabe_ito_colors
    )
    if (reverse) out <- rev(out)
    return(out)
  }

  # Validate n: a single positive whole number.
  if (!is.numeric(n) || length(n) != 1L || is.na(n) ||
      n < 1 || n != round(n)) {
    stop("'n' must be a single positive integer, or NULL.", call. = FALSE)
  }
  n <- as.integer(n)

  out <- switch(palette,
    "nd"        = .nd_pick_nd(n),
    "tableau"   = .nd_pick_fixed(.nd_tableau_colors, n),
    "okabe_ito" = .nd_pick_fixed(.nd_okabe_ito_colors, n)
  )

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
scale_color_nd <- function(reverse = FALSE, ...) {
  if (!requireNamespace("ggplot2", quietly = TRUE)) {
    stop("Package 'ggplot2' is required for scale_color_nd(). ",
         "Install it with install.packages(\"ggplot2\").", call. = FALSE)
  }
  .nd_discrete_scale(
    "colour",
    function(k) nd_palette(k, palette = "nd", reverse = reverse),
    ...
  )
}

#' @rdname nd_palette
#' @export
scale_fill_nd <- function(reverse = FALSE, ...) {
  if (!requireNamespace("ggplot2", quietly = TRUE)) {
    stop("Package 'ggplot2' is required for scale_fill_nd(). ",
         "Install it with install.packages(\"ggplot2\").", call. = FALSE)
  }
  .nd_discrete_scale(
    "fill",
    function(k) nd_palette(k, palette = "nd", reverse = reverse),
    ...
  )
}

#' @rdname nd_palette
#' @export
scale_colour_nd <- scale_color_nd
