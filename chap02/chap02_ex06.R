library(shiny)
library(DT)

ui <- fluidPage(
    tableOutput("static"),
    dataTableOutput("dynamic")
)

server <- function(input, output, session) {
    output$static <- renderTable({
        head(mtcars)
    })
    
    output$dynamic <- renderDataTable({
        datatable(mtcars, options = list(pageLength = 5, autoWidth = TRUE))
    })
}

shinyApp(ui = ui, server = server)