
<!-- README.md is generated from README.Rmd. Please edit that file -->

# palettesND

`palettesND` provides the official University of Notre Dame brand colors
as qualitative palettes, together with `ggplot2` color and fill scales.
The default palette uses the six Notre Dame brand colors that read
clearly on a white background and expands to the Tableau 10 palette when
more than six colors are needed.

## Installation

``` r
# install.packages("remotes")
remotes::install_github("yelleKneK/palettesND")
```

## The Notre Dame palette

The default `"nd"` palette is the six Notre Dame brand data colors, in
white-safe priority order:

``` r
library(palettesND)

cols <- nd_palette(6)
labs <- c("ND Blue", "Bright Gold", "Green",
          "Bright Blue", "Metallic Gold", "Dark Sky Blue")
txt  <- c("white", "black", "white", "white", "black", "black")

op <- par(mar = c(0, 0, 0, 0))
image(seq_along(cols), 1, as.matrix(seq_along(cols)),
      col = cols, axes = FALSE, xlab = "", ylab = "")
text(seq_along(cols), 1.15, labs, col = txt, cex = 0.9)
text(seq_along(cols), 0.85, cols, col = txt, cex = 0.8)
```

<img src="man/figures/README-swatch-1.png" width="100%" />

``` r
par(op)
```

## Usage

In a `ggplot2` plot, add the scale; it maps the grouping levels to the
Notre Dame colors automatically:

``` r
library(ggplot2)

ggplot(iris, aes(Sepal.Length, Petal.Length, colour = Species)) +
  geom_point() +
  scale_colour_nd()

ggplot(mtcars, aes(factor(cyl), fill = factor(cyl))) +
  geom_bar() +
  scale_fill_nd()
```

Outside `ggplot2`, ask `nd_palette()` for the hex vector and use it
anywhere that accepts colors:

``` r
nd_palette(3)
#> [1] "#0c2340" "#d39f10" "#0a843d"
barplot(c(3, 5, 2), col = nd_palette(3))
```

<img src="man/figures/README-barplot-1.png" width="100%" />

Seven or more colors pivot to the Tableau 10 palette, interpolating past
ten:

``` r
nd_palette(8)
#> [1] "#4E79A7" "#E15759" "#59A14F" "#B07AA1" "#F28E2B" "#76B7B2" "#EDC948"
#> [8] "#9C755F"
```

Two alternative palettes are also available: `"tableau"` and the
colorblind-safe `"okabe_ito"`.

``` r
nd_palette(5, palette = "okabe_ito")
#> [1] "#0072B2" "#D55E00" "#009E73" "#CC79A7" "#E69F00"
```

The fixed anchors are exported as `nd_palettes` for tools (for example
[paletteer](https://emilhvitfeldt.github.io/paletteer/)) and for users
who want the raw values:

``` r
nd_palettes$nd
#> [1] "#0c2340" "#d39f10" "#0a843d" "#1c4f8f" "#ae9142" "#c1cddd"
```

## Color choices

The palette deliberately excludes four Notre Dame brand colors that read
poorly as data colors on a white background: Warm White, Light Warm
White, Medium Sky Blue, and Light Sky Blue. Among the sky blues only
Dark Sky Blue is admissible. Colors follow the official [University
branding
guidelines](https://onmessage.nd.edu/university-branding/colors/).
