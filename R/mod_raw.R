#' raw UI Function
#'
#' @description A shiny Module.
#'
#' @param id,input,output,session Internal parameters for {shiny}.
#'
#' @noRd 
#'
#' @importFrom shiny NS tagList 
mod_raw_ui <- function(id) {
  ns <- NS(id)
  tagList(
 
  )
}
    
#' raw Server Functions
#'
#' @noRd 
mod_raw_server <- function(id){
  moduleServer(id, function(input, output, session){
    ns <- session$ns
 
  })
}
    
## To be copied in the UI
# mod_raw_ui("raw_1")
    
## To be copied in the server
# mod_raw_server("raw_1")
