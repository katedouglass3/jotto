defmodule AppWeb.Components.UI.ContactDrawer do
  use Phoenix.Component

  use Phoenix.VerifiedRoutes,
    endpoint: AppWeb.Endpoint,
    router: AppWeb.Router,
    statics: AppWeb.static_paths()

  use Gettext, backend: AppWeb.Gettext

  alias Phoenix.LiveView.JS

  @doc """
  Renders a button.

  ## Examples

      <.button>Send!</.button>
      <.button phx-click="go" class="ml-2">Send!</.button>
  """

  # attr :changeset, Ecto.Changeset, required: true
  # attr :action, :string, default: "/messages"
  slot :inner_block, required: true

  def contact_drawer(assigns) do
    ~H"""
    <!-- drawer init and show -->
    <div class="text-center">
      <button
        class="text-white bg-blue-700 hover:bg-blue-800 focus:ring-4 focus:ring-blue-300 font-medium rounded-lg text-sm px-5 py-2.5 mb-2 dark:bg-blue-600 dark:hover:bg-blue-700 focus:outline-none dark:focus:ring-blue-800"
        type="button"
        phx-click={open_contact()}
      >
        {gettext("Contact Me")}
      </button>
    </div>

    <!-- drawer component -->
    <div
      id="drawer-contact"
      class="fixed top-0 left-0 z-40 h-screen p-4 overflow-y-auto transition-transform -translate-x-full bg-white w-80 dark:bg-gray-800"
      tabindex="-1"
      phx-click-away={close_contact()}
    >
      <p
        id="drawer-label"
        class="inline-flex items-center mb-6 text-base font-semibold text-gray-500 uppercase dark:text-gray-400"
      >
        <svg
          class="w-4 h-4 me-2.5"
          aria-hidden="true"
          xmlns="http://www.w3.org/2000/svg"
          fill="currentColor"
          viewBox="0 0 20 16"
        >
        <path d="m10.036 8.278 9.258-7.79A1.979 1.979 0 0 0 18 0H2A1.987 1.987 0 0 0 .641.541l9.395 7.737Z" />
        <path d="M11.241 9.817c-.36.275-.801.425-1.255.427-.428 0-.845-.138-1.187-.395L0 2.6V14a2 2 0 0 0 2 2h16a2 2 0 0 0 2-2V2.5l-8.759 7.317Z" />
      </svg>{gettext("Contact us")}
      </p>
      <button
        type="button"
        phx-click={close_contact()}
        class="text-gray-400 bg-transparent hover:bg-gray-200 hover:text-gray-900 rounded-lg text-sm w-8 h-8 absolute top-2.5 end-2.5 inline-flex items-center justify-center dark:hover:bg-gray-600 dark:hover:text-white"
      >
        <svg
          class="w-3 h-3"
          aria-hidden="true"
          xmlns="http://www.w3.org/2000/svg"
          fill="none"
          viewBox="0 0 14 14"
        >
          <path
            stroke="currentColor"
            stroke-linecap="round"
            stroke-linejoin="round"
            stroke-width="2"
            d="m1 1 6 6m0 0 6 6M7 7l6-6M7 7l-6 6"
          />
        </svg>
        <span class="sr-only">{gettext("Close menu")}</span>
      </button>
      {render_slot(@inner_block)}
      <p class="mb-2 text-sm text-gray-500 dark:text-gray-400">
        <a href="#" class="hover:underline">{gettext("ked031@bucknell.edu")}</a>
      </p>
      <p class="text-sm text-gray-500 dark:text-gray-400">
        <a href="#" class="hover:underline">{gettext("610-314-6006")}</a>
      </p>
    </div>
    """
  end

  defp open_contact do
    %JS{}
    |> JS.remove_class("-translate-x-full", to: "#drawer-contact")
    |> JS.set_attribute({"aria-hidden", "false"}, to: "#drawer-contact")
  end

  defp close_contact do
    %JS{}
    |> JS.add_class("-translate-x-full", to: "#drawer-contact")
    |> JS.set_attribute({"aria-hidden", "true"}, to: "#drawer-contact")
  end
end
