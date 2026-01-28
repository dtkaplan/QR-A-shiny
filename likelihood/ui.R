library(shiny)
library(mosaicCalc)

User picks a mileage that the car goes without an accident. 
Allow the user to select a hypothesized accident rate and show the likelihood
function that the car has gone that distance.

Simultaneously, show the posterior distribution on the hypothesized accident rates. 

fluidPage(
    sidebarLayout(
        sidebarPanel(
            sliderInput("bins",
                        "Number of bins:",
                        min = 1,
                        max = 50,
                        value = 30)
        ),

        # Show a plot of the generated distribution
        mainPanel(
            plotOutput("distPlot")
        )
    )
)
