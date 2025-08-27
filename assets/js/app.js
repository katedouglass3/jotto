// If you want to use Phoenix channels, run `mix help phx.gen.channel`
// to get started and then uncomment the line below.
// import "./user_socket.js"

// You can include dependencies in two ways.
//
// The simplest option is to put them in assets/vendor and
// import them using relative paths:
//
//     import "../vendor/some-package.js"
//
// Alternatively, you can `npm install some-package --prefix assets` and import
// them using a path starting with the package name:
//
//     import "some-package"
//

// Include phoenix_html to handle method=PUT/DELETE in forms and buttons.
import "phoenix_html"
// Establish Phoenix Socket and LiveView configuration.
import { Socket } from "phoenix"
import { LiveSocket } from "phoenix_live_view"
import topbar from "../vendor/topbar"
import Chart from "chart.js/auto"

let liveSocketPath = process.env.NODE_ENV === "production" ? "/csci379-25s-n/live" : "/live";

let csrfToken = document.querySelector("meta[name='csrf-token']").getAttribute("content")
let Hooks = {};

Hooks.AutoScroll = {
  updated() {
    window.scrollTo({ top: document.body.scrollHeight, behavior: "smooth" });
  }
};

Hooks.AddTag = {
  mounted() {
    this.el.addEventListener("click", (event) => {
      const input = document.getElementById("add-tag-btn");

      if (input) {
        input.value = "new";  // Set value to "new" so LiveView detects the change
        input.dispatchEvent(new Event("change", { bubbles: true }));  // Dispatch LiveView event
      }
    });
  }
};

Hooks.LogoutButton = {
  mounted() {
    this.handleEvent("logout", () => {
      let btn = document.getElementById("logout-button");
      if (btn) btn.click();
    });
  }
};

Hooks.CopyField = {
  mounted() {
    const inputField = this.el.querySelector("input");
    const copyButton = this.el.querySelector("button");
    const defaultIcon = this.el.querySelector("#default-icon");
    const successIcon = this.el.querySelector("#success-icon");
    const defaultTooltip = this.el.querySelector("#default-tooltip-message");
    const successTooltip = this.el.querySelector("#success-tooltip-message");

    copyButton.addEventListener("click", async () => {
      try {
        await navigator.clipboard.writeText(inputField.value);

        // Show success feedback
        defaultIcon.classList.add("hidden");
        successIcon.classList.remove("hidden");
        defaultTooltip.classList.add("hidden");
        successTooltip.classList.remove("hidden");

        // Reset after 2 seconds
        setTimeout(() => {
          defaultIcon.classList.remove("hidden");
          successIcon.classList.add("hidden");
          defaultTooltip.classList.remove("hidden");
          successTooltip.classList.add("hidden");
        }, 2000);
      } catch (err) {
        console.error("Failed to copy text: ", err);
      }
    });
  }
}

Hooks.TimeZone = {
  mounted() {
    const timeZone = Intl.DateTimeFormat().resolvedOptions().timeZone
    this.pushEvent("user-timezone", { time_zone: timeZone })
  }
}

Hooks.ImageTransition = {
  mounted() {
    this.handleEvent("new-image", ({ src }) => {
      let img = this.el;

      // Add exit animation
      img.classList.add("fly-out");

      setTimeout(() => {
        // Change the image source
        img.src = src;
        img.classList.remove("fly-out");

        // Add enter animation
        img.classList.add("fly-in");

        setTimeout(() => {
          img.classList.remove("fly-in");
        }, 500); // Matches animation duration
      }, 500); // Matches animation duration
    });
  }
}

Hooks.Chart = {
  mounted() {
    this.initChart();
  },

  updated() {
    this.initChart();
  },

  initChart() {
    const config = JSON.parse(this.el.dataset.config);

    // Destroy existing chart if it exists
    if (this.el._chart) {
      this.el._chart.destroy();
    }

    // Create new chart
    this.el._chart = new Chart(this.el, config);
  }
};

Hooks.MinesweeperClickHandler = {
  mounted() {
    this.el.addEventListener("click", (event) => {
      const index = this.el.getAttribute("phx-value-index");

      if (event.button === 0) {
        // Left-click: Open the cell
        this.pushEvent("open", { index: index });
      } else if (event.button === 2) {
        // Right-click: Flag the cell
        event.preventDefault(); // This prevents the default right-click menu
        this.pushEvent("flag", { index: index });
      }
    });

    // Prevent the default right-click menu from appearing when the hook is mounted
    this.el.addEventListener("contextmenu", (event) => {
      event.preventDefault();
      const index = this.el.getAttribute("phx-value-index");
      this.pushEvent("flag", { index });
    });
  },
};

Hooks.JottoInput = {
  mounted() {
    const inputs = this.el.querySelectorAll("input[type='text']");
    const hiddenInputs = this.el.querySelectorAll("input[type='hidden']");

    setTimeout(() => {
      if (inputs.length > 0) {
        inputs[0].focus(); // Focus on the first input when the form loads
      }
    }, 10);

    inputs.forEach((input, index) => {
      input.addEventListener("keydown", (e) => {
      if (e.key === "Enter") {
        e.preventDefault();

        // Check if all inputs are filled
        const allFilled = Array.from(inputs).every((i) => i.value.trim() !== "");
        if (!allFilled) {
        return; // Do nothing if not all inputs are filled
        }

        // Collect the word from inputs
        const word = Array.from(inputs)
        .map((i) => i.value.toUpperCase())
        .join("");

        // Push the word as individual toggles
        const payload = {
        word: word,
        score: hiddenInputs[0]?.value,
        jots: hiddenInputs[1]?.value,
        };

        // Push event to LiveView with word data
        this.pushEvent("add_guess", payload);

        // Clear inputs and refocus on the first input
        inputs.forEach((i) => (i.value = ""));
        inputs[0].focus();
      } else if (e.key === "Backspace" && input.value === "" && index > 0) {
        inputs[index - 1].focus(); // Focus back to previous input on backspace
      }
      });

      input.addEventListener("input", () => {
        if (input.value.length === 1 && index < inputs.length - 1) {
          inputs[index + 1].focus(); // Automatically move to next input after typing one letter
        }
      });
    });
  }
};



// add hook to your LiveView connect (this may already be here):
let liveSocket = new LiveSocket(liveSocketPath, Socket, {
  longPollFallbackMs: 2500,
  params: { _csrf_token: csrfToken },
  hooks: Hooks
})
// let liveSocket = new LiveSocket(liveSocketPath, Socket, {
//   // longPollFallbackMs: 2500,
//   params: { _csrf_token: csrfToken }
// })

// adds or removes the 'dark' class from <html> based on the `theme` in localStorage,
// if given, or default preference otherwise.
function set_theme() {
  if (localStorage.theme === 'dark' || (!('theme' in localStorage) && window.matchMedia('(prefers-color-scheme: dark)').matches)) {
    document.documentElement.classList.add('dark')
  } else {
    document.documentElement.classList.remove('dark')
  }
}

// Exposes function to toggle dark mode on and off.
window.toggleDarkMode = () => {
  let isDark;
  if (localStorage.theme === 'dark' || (!('theme' in localStorage) && window.matchMedia('(prefers-color-scheme: dark)').matches)) {
    localStorage.theme = 'light';
    isDark = false;
  } else {
    localStorage.theme = 'dark';
    isDark = true;
  }
  set_theme()

  document.cookie = `dark_mode=${isDark ? 'true' : 'false'}; path=/`;
}

// set theme on page load
set_theme()

// Show progress bar on live navigation and form submits
topbar.config({ barColors: { 0: "#29d" }, shadowColor: "rgba(0, 0, 0, .3)" })
window.addEventListener("phx:page-loading-start", _info => topbar.show(300))
window.addEventListener("phx:page-loading-stop", _info => topbar.hide())


// connect if there are any LiveViews on the page
liveSocket.connect()

// expose liveSocket on window for web console debug logs and latency simulation:
// >> liveSocket.enableDebug()
// >> liveSocket.enableLatencySim(1000)  // enabled for duration of browser session
// >> liveSocket.disableLatencySim()
window.liveSocket = liveSocket

// allow modals to be opened from server
window.addEventListener("phx:open-modal", e => {
  el = document.getElementById(e.detail.id)
  liveSocket.execJS(el, el.getAttribute("data-open"))
})

// allow modals to be closed from server
window.addEventListener("phx:close-modal", e => {
  el = document.getElementById(e.detail.id)
  liveSocket.execJS(el, el.getAttribute("data-close"))
})
