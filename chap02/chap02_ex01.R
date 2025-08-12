library(shiny)

ui <- fluidPage(
    textInput("name", NULL, placeholder="What's your name?")
)

server <- function(input, output, session) {}

shinyApp(ui = ui, server = server)
