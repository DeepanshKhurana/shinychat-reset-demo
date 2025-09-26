library(bslib)
library(shiny)
library(shinychat)
source("mod_chat.R")

ui <- page_fluid(
  tags$head(
    tags$link(rel = "stylesheet", href = "https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css"),
    tags$script(src = "js/inject_reset_chat.js")
  ),
  style = "display: flex; justify-content: center; height: 100vh;",
  card(
    style = "width: 100%;  margin: 1rem;",
    mod_chat_ui("chat")
  ),
  uiOutput("current_messages") |>
    tagAppendAttributes(style = "width: 100%;  margin: 1rem;")
)

server <- function(input, output, session) {
  messages <- reactiveVal(character(0))
  mod_chat_server("chat", messages)

  output$current_messages <- renderUI({
    card(
      style = "width: 100%; margin: 1rem;",
      card_header(
        "Messages History"
      ),
      if (length(messages()) == 0) {
        p("No messages yet.")
      } else {
        tags$ul(
          lapply(messages(), function(msg) {
            tags$li(msg)
          })
        )
      }
    )
  })
}

shinyApp(ui, server)
