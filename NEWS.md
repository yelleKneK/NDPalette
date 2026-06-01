# palettesND 0.1.0

* Initial version.

* `nd_palette()` returns colors from the Notre Dame brand palette
  (`"nd"`, the default), the Tableau 10 palette (`"tableau"`), or the
  Okabe-Ito colorblind-safe palette (`"okabe_ito"`). The `"nd"` palette
  uses the six Notre Dame brand colors that read clearly on a white
  background (navy, bright gold, green, bright blue, metallic gold, and
  dark sky blue) and pivots to Tableau 10 when seven or more colors are
  needed, interpolating beyond ten. The warm whites and the medium and
  light sky-blue tints are excluded and never emitted.

* `ggplot2` scales `scale_color_nd()`, `scale_fill_nd()`, and the
  British-spelling alias `scale_colour_nd()` apply the `"nd"` palette to
  the `colour` and `fill` aesthetics.

* `nd_palettes`, a named list of the three fixed anchor palettes (six,
  ten, and eight colors), is exported for tools and users that want the
  raw hexadecimal anchors.
