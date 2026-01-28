library(shiny)
library(bslib)

source("ui-definitions.R")

source("ui-sources/QR-A-SIR_ui.R")

source("ui-sources/QR-A-climb_ui.R")

source("ui-sources/search_1d_ui.R")

source("ui-sources/search_2d_ui.R")

source("ui-sources/graph_antiD_ui.R")

# source("ui-sources/DE-Euler-ui.R")
# I haven't figure out the list of functions dee_function_set[[]]

navbarPage("QR-A Apps",
  navbarMenu("About",
    do.call(nav_panel, c(list(title = "Welcome"), about_ui()))
    ),
  navbarMenu("Models",
    nav_panel("SIR_model",  SIR_ui(), title="SIR")
  ),
  navbarMenu("Optimization",
    nav_panel("Climb to the top",  climb_ui(), title="Climb"),
    nav_panel("f(x)", search_1d_ui(), title = "f(x)"),
    nav_panel("g(x, y)", search_2d_ui(), title = "g(x, y)")
  ),
  navbarMenu("Accumulation",
    nav_panel("antiD", graph_antiD_ui(), title = "antiD")
  ),
  navbarMenu("Dynamics",
  #   nav_panel("Euler accumulation", DE_euler_ui(), title = "Euler")
  ),
  
  
)


