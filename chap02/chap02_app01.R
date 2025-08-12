library(shiny)

animals <- c("dog", "cat", "mouse", "bird", "other", "I hate animals")

ui <- fluidPage(
    # free text
    textInput("name", "What's your name?"),
    passwordInput("password", "What's your password?"),
    textAreaInput("story", "Tell me about yourself", rows = 3),
    # numeric input
    numericInput("num", "Number one", value = 0, min = 0, max = 100),
    sliderInput("num2", "Number two", value = 50, min = 0, max = 100),
    sliderInput("rng", "Range", value = c(10, 20), min = 0, max = 100),
    # date input
    dateInput("dob", "When were you born?"),
    dateRangeInput("holiday", "When do you want to go on vacation next?"),
    # choice input
    selectInput("state", "What's your favourite state?", state.name),
    # plain radio buttons
    radioButtons("animal", "What's your favourite animal?", animals),
    # name / value radio buttons
    radioButtons("rb", "Choose one:",
        choiceNames = list(
            icon("angry"),
            icon("smile"),
            icon("sad-tear")
        ),
        choiceValues = list("angry", "happy", "sad")
    ),
    # multiple select
    selectInput(
        "state_mult", "What's your favourite state?", state.name,
        multiple = TRUE
    ),
    # booleans
    checkboxInput("cleanup", "Clean up?", value = TRUE),
    checkboxInput("shutdown", "Shutdown?"),
    # file upload
    fileInput("upload", NULL),
    # buttons
    actionButton("click", "Click me!"),
    actionButton("drink", "Drink me!", icon = icon("cocktail")),
    actionButton("click_style", "Click me!", class = "btn-danger"),
    actionButton("drink_style", "Drink me!", icon = icon("cocktail"), class = "btn-lg btn-success")
)

server <- function(input, output, session) {}

shinyApp(ui = ui, server = server)
