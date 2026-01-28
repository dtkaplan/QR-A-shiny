

library(shiny)
library(mosaicCalc)


climb_fseed <- reactiveVal(9382)

climb_positions <- reactiveVal(tibble::tibble(x = NULL, y = NULL, val=NULL, dx = NULL, dy = NULL))
climb_get_fun <- reactive({
  f <- mosaicCalc::doodle_fun(~ x & y, seed = climb_fseed())
  return(f)
})

climb_get_vals <- reactive({
  tmp <- input$climb_plot_click
  if (is.null(tmp)) return(tibble::tibble(x = NULL, y = NULL, val=NULL, dx = NULL, dy = NULL))
  
  f <- climb_get_fun()
  grad <- c(D(f(x, y) ~ x)(tmp$x, tmp$y), D(f(x, y) ~ y)(tmp$x, tmp$y))
  # scale it so that it fits in graphics domain
  
  tmp <- tibble::tibble(x = tmp$x, y = tmp$y, 
                        val = f(tmp$x, tmp$y), 
                        dx = grad[1], dy = grad[2])
  
  lgrad <- sqrt(sum(grad^2))
  grad <- grad / (1 + lgrad)
  
  tmp |> dplyr::mutate(xend = x + grad[1], yend = y + grad[2])
})

observe({
  input$climb_clear
  set.seed(NULL)
  climb_fseed(round(runif(1, 100000,200000 )))
  isolate(climb_positions(climb_positions() |> head(0)))
  updateCheckboxInput(
    session,
    "climb_hint",
    value = FALSE
  )
  updateCheckboxInput(
    session,
    "climb_gradient",
    value = FALSE
  )
})

climb_make_graphics <- reactive({
  f <- climb_get_fun()
  hint <- 0.25 * input$climb_hint
  
  if (!is.null(input$climb_plot_click)) {
    pts <- isolate(climb_get_vals())
    isolate(climb_positions(bind_rows(climb_positions(), pts)))
  }
  P <- contour_plot(f(x, y) ~ x & y, domain(x = -4:4, y = -4:4), 
                    alpha = hint, fill_alpha = 0.2*hint, label_alpha = .5*hint) |>
    gf_theme(theme_minimal())
  
  if (nrow(climb_positions()) > 0) {
    P <- P |> gf_label(y ~ x, label = ~ round(val, 1), data = climb_positions())
    if (input$climb_gradient) {
      P <- P |> gf_segment(y + yend ~ x + xend, data = climb_positions(), 
                           arrow = grid::arrow(type="closed", length = unit(1, "mm")))
    }
  }
  P
})

output$climb_distPlot <- renderPlot({
  climb_make_graphics() |>
    gf_refine(coord_fixed())
})

