#' @title rmod_raw_ui and mod_raw_server
#'
#' @description A shiny Module.
#'
#' @param id,input,output,session Internal parameters for {shiny}.
#'
#' @rdname mod_raw
#' @keywords internal
#' @export
#'
#' @importFrom shiny NS tagList includeMarkdown
mod_raw_ui <- function(id) {
  ns <- NS(id)
  tagList(
    includeMarkdown(
      system.file("app/www/home.md", package = "tidytuesday201942")
    )

  )
}

# Module Server
#'
#' @rdname mod_raw
#' @export
#' @keywords internal
#'
mod_raw_server <- function(id){
  moduleServer(id, function(input, output, session){
    ns <- session$ns

  })
}

## To be copied in the UI
# mod_raw_ui("raw_1")

## To be copied in the server
# mod_raw_server("raw_1")
