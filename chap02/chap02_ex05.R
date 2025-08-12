library(shiny)

ui <- fluidPage(
    textOutput("text"),
    verbatimTextOutput("code")
)

server <- function(input, output, session) {
    output$text <- renderText({
        "Hello"
    })
    
    output$code <- renderPrint({
        summary(1:10)
    })
}

shinyApp(ui = ui, server = server)
