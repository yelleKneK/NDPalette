# NDPalette 0.1.0

* Initial version.

* `nd_palette()` returns colors from the Notre Dame brand palette
  (`"nd"`, the default), the Okabe-Ito colorblind-safe palette
  (`"okabe_ito"`), or the seven former Notre Dame brand colors
  (`"former"`). The `"nd"` palette leads with six Notre Dame brand
  colors that read clearly on a white background (navy, bright gold,
  green, bright blue, metallic gold, and dark sky blue) and extends
  through the seven former Notre Dame brand colors, thirteen anchors in
  all, interpolating beyond thirteen. The
  warm whites and the medium and light sky-blue tints are excluded and
  never emitted.

* `ggplot2` scales `scale_color_nd()`, `scale_fill_nd()`, and the
  British-spelling alias `scale_colour_nd()` apply the `"nd"` palette to
  the `colour` and `fill` aesthetics.

* `show_palette()` draws a row of color swatches to preview any
  palette, defaulting to the full Notre Dame set. Swatches can be
  labeled with their hexadecimal values (the default), left unlabeled,
  or labeled with readable names passed as a character vector.

* `nd_palettes`, a named list of the three fixed anchor palettes
  (thirteen Notre Dame colors, eight Okabe-Ito colors, and the seven
  former Notre Dame colors), is exported for tools and users that want
  the raw hexadecimal anchors.

* `nd_colors`, a data frame cataloging every Notre Dame color the
  package knows about with its brand (University or Athletics) and role
  (primary, secondary, former, tint, or neutral), is exported as a
  reference, and `nd_color()` looks up hex values from it by name or by
  role. The Athletics colors (a shared blue, the dome golds, and Irish
  Green) are reference only and never enter `nd_palette()` or the scales.

* `nd_tints`, a named vector of the four near-white Notre Dame brand
  tints (warm white, light warm white, medium sky blue, and light sky
  blue), is exported for backgrounds, fills, and the light end of
  sequential brand ramps. These tints are too light to read as data
  colors on white and are never returned by `nd_palette()`.

* `nd_css()` builds a Notre Dame R Markdown stylesheet from the package
  colors, so an HTML report and its plots carry one brand palette and
  cannot drift apart. `nd_css_path()` returns the copy shipped with the
  package (for the YAML `css` field), and `html_nd_document()` is an R
  Markdown output format that applies it.
