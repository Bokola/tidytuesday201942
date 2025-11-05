#' The application User-Interface
#'
#' @param request Internal parameter for `{shiny}`.
#'     DO NOT REMOVE.
#' @import shiny
#' @noRd
app_ui <- function(request) {
  tagList(
    # Leave this function for adding external resources
    golem_add_external_resources(),
    # Your application UI logic
    # List the first level UI elements here
    tagList(
      nav_(
        "#TidyTuesday 2019-10-05",
        c(
          "raw_data" = "dataset",
          "geom_point" = "geom_point",
          "geom_hist" = "geom_hist",
          "geom_boxplot" = "geom_boxplot",
          "geom_bar" = "geom_bar",
          "about" = "About"
        )
      ),
      # $div$ tag is an HTML element acting as a generic container
      # for grouping other HTML elements, used together with CSS to
      # style and structure a webpage
      tags$div(
        class = "container",
        fluidRow(
          id = "raw_data", mod_raw_ui("raw_ui_1")
        ) %>% tagAppendAttributes(
          style = "display:none"
        ),
        fluidRow(
          id = "geom_point", mod_dataviz_ui("dataviz_ui_1", "point")
        ) %>% tagAppendAttributes(
          style = "display:none"
        ),
        fluidRow(
          id = "geom_hist", mod_dataviz_ui("dataviz_ui_2", "hist")
        ) %>% tagAppendAttributes(
          style = "display:none"
        ),
        fluidRow(
          id = "geom_boxplot", mod_dataviz_ui("dataviz_ui_3", "boxplot")
        ) %>% tagAppendAttributes(
          style = "display:none"
        ),
        fluidRow(
          id = "geom_bar", mod_dataviz_ui("dataviz_ui_4", "bar")
        ) %>% tagAppendAttributes(
          style = "display:none"
        ),
        fluidRow(
          id = "about", mod_about_ui("about_ui_1")
        ) %>% tagAppendAttributes(
          style = "display:none"
        )
      )
    )
  )
}

#' Add external Resources to the Application
#'
#' This function is internally used to add external
#' resources inside the Shiny application.
#'
#' @import shiny
#' @importFrom golem add_resource_path activate_js favicon bundle_resources
#' @noRd
golem_add_external_resources <- function() {
  add_resource_path(
    "www",
    app_sys("app/www")
  )

  tags$head(
    favicon(),
    bundle_resources(
      path = app_sys("app/www"),
      app_title = "Tidytuesday 2019 -42"
    ),

    # Add here other external resources
    # if you have a custom.css in the inst/app/www
    # for example, you can add shinyalert::useShinyalert()
    tags$link(
      rel = "stylesheet",
      type = "text/css",
      href="https://stackpath.bootstrapcdn.com/bootstrap/4.3.1/css/bootstrap.min.css",
      integrity="sha384-ggOyR0iXCbMQv3Xipma34MD+dH/1fQ784/j6cY/iJTQUOhcWr7x9JvoRxT2MZw1T",
      crossorigin="anonymous"
    ),
    tags$script(
      src="https://stackpath.bootstrapcdn.com/bootstrap/4.3.1/js/bootstrap.min.js",
      integrity="sha384-JjSmVgyd0p3pXB1rRibZUAYoIIy6OrQ6VrjIEaFf/nJGzIxFDsf4x0xIM+B07jRM",
      crossorigin="anonymous"
    ),
    tags$link(
      rel = "stylesheet",
      type = "text/css",
      href = "www/custom.css"
    ),
    tags$script(src="www/script.js")
  )
}
