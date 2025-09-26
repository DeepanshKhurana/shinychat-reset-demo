document.addEventListener("DOMContentLoaded", function() {
  setTimeout(function() {
    const targetId = "chat-chat_user_input";
    const inputId  = "chat-reset_chat";

    const root = document.getElementById(targetId);
    if (!root) return;

    const parentDiv = root.parentNode;
    if (!parentDiv) return;

    if (parentDiv.querySelector("#chat-reset_chat")) return;

    const link = document.createElement("a");
    link.id = "chat-reset_chat";
    link.href = "#";
    link.setAttribute("role", "button");
    link.setAttribute("aria-label", "Reset chat");
    link.title = "Reset chat";
    link.innerHTML = '<i class="fa-solid fa-rotate-right" style="margin-right:0.5px"></i>';

    Object.assign(link.style, {
      background: "darkslategrey",
      color: "white",
      padding: "0.5px 4px",
      cursor: "pointer",
      textDecoration: "none",
      position: "absolute",
      bottom: `calc(6px + var(--_input-padding-bottom))`,
      borderRadius: "100%",
      right: "60px",
      bottom: "25px"
    });

    parentDiv.appendChild(link);

    const fire = () => {
      if (window.Shiny && Shiny.setInputValue) {
        Shiny.setInputValue(inputId, Date.now(), { priority: "event" });
      }
    };

    link.addEventListener("click", (e) => {
      e.preventDefault();
      fire();
    });

  }, 1000);
});
