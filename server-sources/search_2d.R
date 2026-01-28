zzfind_Quadratic_approx <- function(g, x0, y0) {
  dx <- D(g(x,y) ~ x)
  dy <- D(g(x,y) ~ y)
  dxy <- D(g(x,y) ~ x + y)
  dxx <- D(g(x,y) ~ x + x)
  dyy <- D(g(x,y) ~ y + y)

  ## return the coefficients
  c(g(x0, y0), dx(x0,y0), dy(x0,y0), dxy(x0,y0), dxx(x0, y0), dyy(x0,y0))
}

zzfind_Linear_approx <- function(g, x0, y0) {
  dx <- D(g(x,y) ~ x)
  dy <- D(g(x,y) ~ y)
  
  #return the coefficients
  c(g(x0, y0), dx(x0,y0), dy(x0,y0))
}

zzfind_our_fun <- reactiveVal(rfun(~ x + y))
zzfind_guesses_x <- reactiveVal(numeric(0))
zzfind_guesses_y <- reactiveVal(numeric(0))
zzfind_dx_fun  <- reactiveVal(NA)
zzfind_dy_fun <- reactiveVal(NA)
zzfind_quad <- reactiveVal(NA)


observeEvent(input$zzfind_xstar, {
  zzfind_guesses_x(c(zzfind_guesses_x(), input$zzfind_xstar$x))
  zzfind_guesses_y(c(zzfind_guesses_y(), input$zzfind_xstar$y))
})

observeEvent(
  input$zzfind_restart,
  {
    fun <- rfun(~ x + y)
    zzfind_our_fun(fun)
    zzfind_dx_fun(D(zzfind_our_fun()(x,y) ~ x))
    zzfind_dy_fun(D(zzfind_our_fun()(x,y) ~ y))
    zzfind_guesses_x(numeric(0))
    zzfind_guesses_y(numeric(0))
  },
  ignoreNULL = FALSE,
  ignoreInit = FALSE)

output$zzfind_graphics <- renderPlot({
  Guesses <- data.frame(x = zzfind_guesses_x(), y = zzfind_guesses_y())
  Guesses$val <- with(Guesses, zzfind_our_fun()(x=x, y=y))

  P <- ggplot(data = Guesses, mapping = aes(x=x, y=y)) +
    lims(x = c(-5, 5), y = c(-5, 5))

  if (input$zzfind_show_fun) {
    P <- contour_plot(zzfind_our_fun()(x=x, y=y) ~ x + y,
                      domain(x=c(-5,5), y=c(-5,5)),
                      filled = TRUE, skip = 3)
  } else {
    P <- P + geom_blank()
  }


  if (nrow(Guesses) > 0) {
    P <- P + geom_label(data = Guesses, 
                       aes(x = x, y = y, label = as.character(round(val, 2)))) 
  }

  if (length(zzfind_guesses_x()) > 0) {
    xx <- zzfind_guesses_x()[length(zzfind_guesses_x())]
    yy <- zzfind_guesses_y()[length(zzfind_guesses_y())]
    angle <- atan2(zzfind_dy_fun()(x = xx,y = yy), zzfind_dx_fun()(x = xx, y = yy))

    if (input$zzfind_hint_level == 2) {
      
      P <- suppressWarnings(
        P + geom_segment(
          aes(x = xx, y = yy, 
          xend = xx + cos(angle), yend = yy + sin(angle)), 
          arrow = grid::arrow(type="closed", length = unit(2, "mm")))
      )
    }
    
    
    if (input$zzfind_hint_level == 3) {
      coefs <- zzfind_Linear_approx(zzfind_our_fun(), xx, yy)
      linf <- function(x, y) {
        coefs[1] + coefs[2]*(x - xx) + coefs[3]*(y - yy) 
      }
      P <- P |> contour_plot(linf(x = x, y = y) ~ x + y,
                             domain(x = c(-5,5), y = c(-5,5)),
                             filled = FALSE,
                             contour_color = "red",
                             label_color = "red",
                             skip = 0,
                             n_contours = 5)
    }
    
    if (input$zzfind_hint_level == 4) {
      coefs <- zzfind_Quadratic_approx(zzfind_our_fun(), xx, yy)
      quadf <- function(x, y) {
        coefs[1] + coefs[2]*(x - xx) + coefs[3]*(y - yy) +
          coefs[4]*(x - xx)*(y - yy) + coefs[5]*(x - xx)^2 +
          coefs[6]*(y - yy)^2
      }
      P <- P |> contour_plot(quadf(x = x, y = y) ~ x + y,
                            domain(x = c(-5,5), y = c(-5,5)),
                            filled = FALSE,
                            contour_color = "red",
                            label_color = "red",
                            skip = 0,
                            n_contours = 5)
    }
  }

  P + coord_fixed() + theme_minimal()
})

