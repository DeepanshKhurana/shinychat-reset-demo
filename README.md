# Shinychat Reset Demo

A quick proof of concept showing how to add a nicer reset button to [shinychat](https://github.com/posit-dev/shinychat) using JavaScript injection.

## Preview

![Shinychat Reset Demo](www/shinychat_reset_demo.gif)

## What it does

- Adds a (nicer) reset button (🔄) to the chat interface
- Clears chat history when clicked
- Uses JavaScript to inject the button dynamically

## How it works

1. **JavaScript injection** (`www/js/inject_reset_chat.js`) - Creates and positions the reset button (**crucial!**)
2. **Shiny module** (`mod_chat.R`) - Handles the reset logic with `observeEvent(input$reset_chat, ...)`
3. **Main app** (`app.R`) - Ties everything together

## Stealing rights

Use it, make it better, say you built it and impress your boss!
