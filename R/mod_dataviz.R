#' dataviz UI Function
#'
#' @description A shiny Module.
#'
#' @param id,input,output,session Internal parameters for {shiny}.
#'
#' @noRd 
#'
#' @importFrom shiny NS tagList 
mod_dataviz_ui <- function(id) {
  ns <- NS(id)
  tagList(
 
  )
}
    
#' dataviz Server Functions
#'
#' @noRd 
mod_dataviz_server <- function(id){
  moduleServer(id, function(input, output, session){
    ns <- session$ns
 
  })
}
    
## To be copied in the UI
# mod_dataviz_ui("dataviz_1")
    
## To be copied in the server
# mod_dataviz_server("dataviz_1")
