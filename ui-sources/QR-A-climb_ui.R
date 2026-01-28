
library(shiny)

climb_ui <- function() {
  fluidPage(
    
    # Sidebar with a slider input for number of bins
    sidebarLayout(
      sidebarPanel(
        shiny::actionButton("climb_clear", "Clear"),
        shiny::checkboxInput("climb_gradient", "Show gradient", value = FALSE),
        shiny::checkboxInput("climb_hint", "Show hint:", value = FALSE),
        width = 2
      ),
      
      # Show a plot of the generated distribution
      mainPanel(
        plotOutput("climb_distPlot", click = "climb_plot_click")
      )
    )
  )
}
