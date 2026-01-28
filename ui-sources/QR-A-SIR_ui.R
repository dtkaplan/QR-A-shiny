SIR_ui <- function() {
  page_fillable(
    layout_columns(
      withMathJax(
        card(
          selectInput("SIRinitial", "Initial number of cases",
                      choices = c(0,1,2,5,10,25,100,500,1000,5000,10000, 50000),
                      selected = 1),
          sliderInput("SIRisolation", "Isolation (%)", min = 0, max = 50,
                      value = 0, step = 2),
          sliderInput("SIRsocial", "Social distance (ft)", min=3, max=50,
                      value = 5, step = 2)
        )
      ),
      card(
        plotOutput("SIRplot", height = "180px"),
      ),
      col_widths = c(3,8)
    )
  )
}
