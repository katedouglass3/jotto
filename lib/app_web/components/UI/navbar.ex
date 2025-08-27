defmodule AppWeb.Components.UI.Navbar do
  use Phoenix.Component

  use Phoenix.VerifiedRoutes,
    endpoint: AppWeb.Endpoint,
    router: AppWeb.Router,
    statics: AppWeb.static_paths()

  use Gettext, backend: AppWeb.Gettext

  alias Phoenix.LiveView.JS
  import AppWeb.Components.UI.Button
  import AppWeb.Components.UI.Icon

  @doc """
  Renders a button.

  ## Examples

      <.navbar />
  """

  def navbar(assigns) do
    ~H"""
    <nav class="shrink-0 bg-white dark:bg-gray-900 w-full z-20 top-0 start-0 border-b border-gray-200 dark:border-gray-600">
      <div class="max-w-screen-xl flex flex-wrap items-center justify-between mx-auto px-4 py-2">
        <div class="flex items-center space-x-3 rtl:space-x-reverse">
          <.icon name="jotto_logo" class="h-8" />
          <span class="self-center text-2xl font-semibold whitespace-nowrap tracking-tight dark:text-white">
          </span>
        </div>

        <div class="flex items-center space-x-2 rtl:space-x-reverse px-2">
          <button
            type="button"
            onclick="toggleDarkMode()"
            class="items-center w-10 h-10 justify-center text-normal font-medium text-gray-700  rounded-lg hover:text-blue-700 focus-visible:z-10 focus-visible:ring-2 focus-visible:ring-gray-300 dark:focus-visible:ring-gray-500 focus:outline-none dark:text-gray-400 dark:border-gray-600 dark:hover:text-white "
          >
            <svg
              data-toggle-icon="moon"
              class="w-4 h-4 dark:hidden"
              aria-hidden="true"
              fill="currentColor"
              viewBox="0 0 18 20"
            >
              <path d="M17.8 13.75a1 1 0 0 0-.859-.5A7.488 7.488 0 0 1 10.52 2a1 1 0 0 0 0-.969A1.035 1.035 0 0 0 9.687.5h-.113a9.5 9.5 0 1 0 8.222 14.247 1 1 0 0 0 .004-.997Z">
              </path>
            </svg>
            <svg
              data-toggle-icon="sun"
              class="hidden dark:block w-4 h-4"
              aria-hidden="true"
              fill="currentColor"
              viewBox="0 0 20 20"
            >
              <path d="M10 15a5 5 0 1 0 0-10 5 5 0 0 0 0 10Zm0-11a1 1 0 0 0 1-1V1a1 1 0 0 0-2 0v2a1 1 0 0 0 1 1Zm0 12a1 1 0 0 0-1 1v2a1 1 0 1 0 2 0v-2a1 1 0 0 0-1-1ZM4.343 5.757a1 1 0 0 0 1.414-1.414L4.343 2.929a1 1 0 0 0-1.414 1.414l1.414 1.414Zm11.314 8.486a1 1 0 0 0-1.414 1.414l1.414 1.414a1 1 0 0 0 1.414-1.414l-1.414-1.414ZM4 10a1 1 0 0 0-1-1H1a1 1 0 0 0 0 2h2a1 1 0 0 0 1-1Zm15-1h-2a1 1 0 1 0 0 2h2a1 1 0 0 0 0-2ZM4.343 14.243l-1.414 1.414a1 1 0 1 0 1.414 1.414l1.414-1.414a1 1 0 0 0-1.414-1.414ZM14.95 6.05a1 1 0 0 0 .707-.293l1.414-1.414a1 1 0 1 0-1.414-1.414l-1.414 1.414a1 1 0 0 0 .707 1.707Z">
              </path>
            </svg>
            <span class="sr-only">{gettext("Toggle dark/light mode")}</span>
          </button>

          <.language_toggle locale={@locale} />

    <!-- Menu toggle button (always visible) -->
          <button
            id="menu-button"
            type="button"
            phx-click={toggle_menu()}
            class="inline-flex items-center p-2 w-10 h-10 justify-center text-sm text-gray-500 rounded-lg hover:bg-gray-100 focus:outline-none focus:ring-2 focus:ring-gray-200 dark:text-gray-400 dark:hover:bg-gray-700 dark:focus:ring-gray-600"
            aria-controls="menu"
            aria-expanded="false"
          >
            <span class="sr-only">{gettext("Open main menu")}</span>
            <svg class="w-5 h-5" xmlns="http://www.w3.org/2000/svg" fill="none" viewBox="0 0 17 14">
              <path
                stroke="currentColor"
                stroke-linecap="round"
                stroke-linejoin="round"
                stroke-width="2"
                d="M1 1h15M1 7h15M1 13h15"
              />
            </svg>
          </button>
        </div>

    <!-- Dropdown menu -->
        <div
          class="items-center justify-between w-full hidden transition-all duration-300 ease-in-out transform scale-95 opacity-0"
          id="menu"
          phx-click-away={close_menu()}
        >
          <ul class="flex flex-col p-4 mt-4 font-medium border border-gray-100 rounded-lg bg-gray-50 dark:bg-gray-800 dark:border-gray-700 space-y-2">
            <li>
              <.link
                href={~p"/jotto"}
                class="block py-2 px-3 text-white bg-blue-700 rounded-sm dark:text-white"
              >
                {gettext("Home")}
              </.link>
            </li>
            <li>
              <.link
                href={~p"/jotto/daily"}
                class="block py-2 px-3 text-gray-900 rounded-sm hover:bg-gray-100 dark:text-white dark:hover:bg-gray-700"
              >
                {gettext("Daily")}
              </.link>
            </li>
            <li>
              <.link
                href={~p"/jotto/practice"}
                class="block py-2 px-3 text-gray-900 rounded-sm hover:bg-gray-100 dark:text-white dark:hover:bg-gray-700"
              >
                {gettext("Practice")}
              </.link>
            </li>
            <li>
              <.link
                href={~p"/jotto/player"}
                class="block py-2 px-3 text-gray-900 rounded-sm hover:bg-gray-100 dark:text-white dark:hover:bg-gray-700"
              >
                {gettext("2 Player")}
              </.link>
            </li>
          </ul>
        </div>
      </div>
    </nav>
    """
  end

  defp toggle_menu do
    %JS{}
    |> JS.show(
      to: "#menu",
      transition: {
        "transition-all transform ease-out duration-300",
        "opacity-0 scale-95",
        "opacity-100 scale-100"
      }
    )
    # Ensure menu becomes visible
    |> JS.remove_class("hidden", to: "#menu")
    |> JS.toggle_attribute({"aria-expanded", "true", "false"}, to: "#menu-button")
  end

  defp close_menu do
    %JS{}
    |> JS.hide(
      to: "#menu",
      transition: {
        "transition-all transform ease-in duration-300",
        "opacity-100 scale-100",
        "opacity-0 scale-95"
      }
    )
    # Add classes back so next open has transition state
    |> JS.add_class("hidden", to: "#menu")
    |> JS.set_attribute({"aria-expanded", "false"}, to: "#menu-button")
  end
end
