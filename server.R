library(shiny)
library(mosaicCalc)
library(mosaic)



server <- function(input, output, session) {
  
  source("server-sources/QR-A-SIR.R", local = TRUE)
  
  source("server-sources/climb.R", local = TRUE)
  
  source("server-sources/cows.R", local = TRUE)

  source("server-sources/search_1d.R", local = TRUE)

  source("server-sources/search_2d.R", local = TRUE)

  source("server-sources/graph_antiD.R", local = TRUE)
}



