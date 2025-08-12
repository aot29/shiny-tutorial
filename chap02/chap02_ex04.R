library(shiny)

ui <- fluidPage(
    selectInput("animal", "What's your favourite animal?", 
        choices = list(
            "4 legs"=list("dog", "cat", "mouse"), 
            "2 legs"=list("bird"),
            "other"=list("I hate animals")
        )
    )
)

server <- function(input, output, session) {}

shinyApp(ui = ui, server = server)
