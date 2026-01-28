run_SIR_model <- function(isolation, initial, social) {
  SIR <- makeODE(dS~ -a*S*I, dI ~ a*S*I - b*I, 
                 a=0.0003/social, b=0.6*80/(100-isolation), 
                 S=100000, I=initial)
  
  Traj <- suppressMessages(integrateODE(SIR, domain(t=0:50)))
  Points <- tibble::tibble(
    days = seq(0, 50, by = 0.1),
    infectives = Traj$I(days/2)/1000,
    susceptibles = Traj$S(days/2)/1000
  ) 
  plot(susceptibles ~ days, data = Points, type = "l", 
       ylim = c(0,100),
       ylab = "Number of people (thousands)",
       xlab = "Time since initial cases (days)"
  )
  lines(Points$days, Points$infectives, col = "red")
  
  # ggplot(Points, aes(x = days, y=susceptibles)) +
  #   geom_line()
}

output$SIRplot <- renderPlot({
  run_SIR_model(
    input$SIRisolation, 
    as.numeric(input$SIRinitial), 
    input$SIRsocial)
})