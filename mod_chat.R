mod_chat_ui <- function(id) {
  ns <- NS(id)
  tagList(
    shinychat::chat_ui(
      ns("chat")
    )
  )
}

mod_chat_server <- function(id, messages) {
  moduleServer(id, function(input, output, session) {

    shinychat::chat_append(
      "chat",
      "Welcome to the chat! I am just going to save what you tell me."
    )

    observeEvent(input$chat_user_input, {
      req(input$chat_user_input)
      reply <- "Message received and saved."
      shinychat::chat_append("chat", reply)
      messages(c(messages(), input$chat_user_input))
    })

    observeEvent(input$reset_chat, {
      shinychat::chat_append(
        "chat",
        "Clearing session..."
      )
      Sys.sleep(1)
      shinychat::chat_clear("chat")
      shinychat::chat_append(
        "chat",
        "Welcome to the chat! I am just going to save what you tell me."
      )
      messages(character(0))
    })
  })
}
