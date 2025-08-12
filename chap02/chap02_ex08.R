library(shiny)

ui <- fluidPage(
    verbatimTextOutput("txt0"),
    textOutput("txt1"),
    verbatimTextOutput("txt2"),
    textOutput("txt3")
)

server <- function(input, output, session) {    
    output$txt0 <- renderPrint({
        summary(mtcars)
    })

    output$txt1 <- renderText({
        "Good morning"
    })
    
    output$txt2 <- renderPrint({
        summary(t.test(1:5, 2:6))
    })

    output$txt3 <- renderText({
        paste(capture.output(
            str(lm(mpg~wt, data=mtcars))
        ))
    })
}

shinyApp(ui = ui, server = server)