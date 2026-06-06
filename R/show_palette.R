# Internal: WCAG relative luminance of one or more colors, used to pick a
# readable (black or white) label color for each swatch. Returns a
# numeric vector the same length as `hex`.
.nd_relative_luminance <- function(hex) {
  rgb <- grDevices::col2rgb(hex) / 255
  lin <- ifelse(rgb <= 0.03928, rgb / 12.92, ((rgb + 0.055) / 1.055)^2.4)
  as.numeric(0.2126 * lin[1, ] + 0.7152 * lin[2, ] + 0.0722 * lin[3, ])
}

#' Preview a color palette
#'
#' Draws a row of color swatches so a palette can be inspected at a
#' glance. By default it shows the full thirteen-color Notre Dame palette,
#' but it accepts any vector of colors, so it doubles as a quick preview
#' for \code{\link{nd_palette}} output or any hand-built palette.
#'
#' @param x A character vector of colors (hexadecimal strings or R color
#'   names). Defaults to the canonical Notre Dame anchor set,
#'   \code{nd_palette()}.
#' @param labels Controls the text drawn on each swatch. \code{TRUE} (the
#'   default) labels each swatch with its color value; \code{FALSE} draws
#'   no labels. A character vector, one element per color in \code{x},
#'   labels the swatches with those strings instead, so a palette can be
#'   shown with readable names rather than hexadecimal values. Either way
#'   the text is drawn in black or white, whichever reads better against
#'   the swatch.
#' @param border Color of the swatch borders, passed to
#'   \code{\link[graphics]{rect}}. Defaults to \code{"white"}; use
#'   \code{NA} for no border.
#'
#' @return The input vector \code{x}, invisibly. Called for the side
#'   effect of drawing to the active graphics device.
#'
#' @author Ken Kelley \email{kkelley@@nd.edu}
#'
#' @seealso \code{\link{nd_palette}}
#'
#' @importFrom graphics par plot rect text
#' @importFrom grDevices col2rgb
#'
#' @examples
#' # The full Notre Dame palette.
#' show_palette()
#'
#' # A six-color request, without labels.
#' show_palette(nd_palette(6), labels = FALSE)
#'
#' # Label the swatches with readable names instead of hex values.
#' six <- nd_palette(6)
#' show_palette(six, labels = nd_colors$name[match(six, nd_colors$hex)])
#'
#' # Any palette, not just the default: the colorblind-friendly ordering.
#' show_palette(nd_palette(5, palette = "nd_cvd"))
#'
#' @export
show_palette <- function(x = nd_palette(), labels = TRUE, border = "white") {
  x <- as.character(x)
  n <- length(x)
  if (n < 1L) {
    stop("'x' must contain at least one color.", call. = FALSE)
  }

  # `labels` is TRUE/FALSE (hex / none) or a character vector of custom
  # labels, one per color (for example readable names).
  if (is.logical(labels)) {
    if (length(labels) != 1L || is.na(labels)) {
      stop("'labels' must be TRUE, FALSE, or a character vector with one ",
           "label per color.", call. = FALSE)
    }
    label_text <- if (labels) x else NULL
  } else if (is.character(labels)) {
    if (length(labels) != n) {
      stop("'labels', when a character vector, must have one label per ",
           "color in 'x' (length ", n, ").", call. = FALSE)
    }
    label_text <- labels
  } else {
    stop("'labels' must be TRUE, FALSE, or a character vector with one ",
         "label per color.", call. = FALSE)
  }

  op <- graphics::par(mar = c(0, 0, 0, 0))
  on.exit(graphics::par(op), add = TRUE)

  graphics::plot(NA, xlim = c(0, n), ylim = c(0, 1), type = "n",
                 axes = FALSE, xlab = "", ylab = "",
                 xaxs = "i", yaxs = "i")
  graphics::rect(seq_len(n) - 1, 0, seq_len(n), 1, col = x, border = border)

  if (!is.null(label_text)) {
    txt_col <- ifelse(.nd_relative_luminance(x) > 0.4, "black", "white")
    graphics::text(seq_len(n) - 0.5, 0.5, labels = label_text, col = txt_col,
                   srt = 90, cex = 0.8)
  }

  invisible(x)
}
