# A small Shiny app themed with NDPalette.
#
# It colors the page chrome from the Notre Dame palette with a bslib theme,
# uses a soft non-white background, and paints the figure with the
# scale_*_nd() scales, so the page and its plot share one brand palette.
#
# Run it with:
#   shiny::runApp(system.file("examples", "nd-shiny-app", package = "NDPalette"))

library(shiny)
library(ggplot2)
library(NDPalette)

# A bslib Bootstrap theme colored from the Notre Dame palette. The page
# background is the informal soft yellow (a gentle alternative to white;
# not a Notre Dame brand color); text and accents are brand colors.
nd_theme <- bslib::bs_theme(
  version   = 5,
  bg        = nd_informal_tints[["soft_yellow"]],
  fg        = nd_color("navy"),
  primary   = nd_color("navy"),
  secondary = nd_color("bright_gold")
)

ui <- bslib::page_sidebar(
  theme = nd_theme,
  title = "NDPalette — Notre Dame colors for Shiny",
  sidebar = bslib::sidebar(
    selectInput("palette", "Palette",
                c("Notre Dame (nd)"              = "nd",
                  "Colorblind-friendly (nd_cvd)" = "nd_cvd",
                  "Former colors (former)"       = "former")),
    sliderInput("n", "Number of groups", min = 2, max = 10, value = 5),
    checkboxInput("reverse", "Reverse color order", FALSE),
    helpText("The swatches, the figure, and the page chrome all draw",
             "from one Notre Dame palette.")
  ),
  bslib::card(
    bslib::card_header("Swatches"),
    plotOutput("swatch", height = "110px")
  ),
  bslib::card(
    bslib::card_header("A grouped figure painted with scale_color_nd()"),
    plotOutput("plot", height = "360px")
  ),
  bslib::card(
    bslib::card_header("Color reference (nd_colors)"),
    tableOutput("table")
  )
)

server <- function(input, output, session) {
  cols <- reactive(
    nd_palette(input$n, palette = input$palette, reverse = input$reverse)
  )

  # Base-graphics swatch strip via show_palette().
  output$swatch <- renderPlot(show_palette(cols()))

  # A ggplot2 figure colored with the matching scale.
  output$plot <- renderPlot({
    set.seed(113)
    groups <- factor(LETTERS[seq_len(input$n)])
    df <- data.frame(
      x     = rnorm(input$n * 40),
      y     = rnorm(input$n * 40),
      group = rep(groups, each = 40)
    )
    ggplot(df, aes(x, y, color = group)) +
      geom_point(size = 2, alpha = 0.85) +
      scale_color_nd(palette = input$palette, reverse = input$reverse) +
      theme_minimal(base_size = 13) +
      labs(x = NULL, y = NULL, color = NULL)
  })

  # The catalog of every color the package knows about, including the
  # plain-language description (which names the hue of each former color).
  output$table <- renderTable(
    nd_colors[, c("name", "key", "hex", "role", "description")]
  )
}

shinyApp(ui, server)
