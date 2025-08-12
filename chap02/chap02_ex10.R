library(shiny)
library(DT)

ui <- fluidPage(
  dataTableOutput("table")
)
server <- function(input, output, session) {
  output$table <- renderDataTable(
    datatable(
        mtcars, 
        options = list(
            dom = 't',         # Only show table (no controls)
            paging = FALSE,    # No pagination
            ordering = FALSE,  # No column sorting
            info = FALSE,      # No info text
            searching = FALSE  # No search box
        )
      )
    )
}

shinyApp(ui = ui, server = server)