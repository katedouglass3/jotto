defmodule AppWeb.Components.UI.Footer do
  use Phoenix.Component

  use Phoenix.VerifiedRoutes,
    endpoint: AppWeb.Endpoint,
    router: AppWeb.Router,
    statics: AppWeb.static_paths()

  use Gettext, backend: AppWeb.Gettext

  import AppWeb.Components.UI.ContactDrawer
  import AppWeb.Components.UI.Button
  import AppWeb.Components.UI.Input
  import AppWeb.CoreComponents

  def footer(assigns) do
    ~H"""
    <footer class="bg-white rounded-lg shadow-sm m-4 dark:bg-gray-800" style="margin-top: 30px;">
      <div class="w-full mx-auto max-w-screen-xl p-4 md:flex md:items-center md:justify-between">
        <span class="text-sm text-gray-500 sm:text-center dark:text-gray-400">
          {gettext("© 2025")}
          <a href="https://flowbite.com/" class="hover:underline">{gettext("Kate Douglass")}</a>{gettext(
            ". All Rights Reserved."
          )}
        </span>
        <.contact_drawer>
          <.simple_form :let={f} for={@message_changeset} action={~p"/messages"} class="mb-6">
            <.error :if={@message_changeset.action}>
              {gettext("Oops, something went wrong! Please check the errors below.")}
            </.error>

    <!-- Email Input -->
            <div class="mb-6">
              <label for="email" class="block mb-2 text-sm font-medium text-gray-900 dark:text-white">
                {gettext("Your email")}
              </label>
              <.input
                field={f[:email]}
                type="email"
                id="email"
                placeholder={gettext("name@company.com")}
                required
                class="bg-gray-50 border border-gray-300 text-gray-900 text-sm rounded-lg focus:ring-blue-500 focus:border-blue-500 block w-full p-2.5 dark:bg-gray-700 dark:border-gray-600 dark:placeholder-gray-400 dark:text-white dark:focus:ring-blue-500 dark:focus:border-blue-500"
              />
            </div>

    <!-- Subject Input -->
            <div class="mb-6">
              <label
                for="subject"
                class="block mb-2 text-sm font-medium text-gray-900 dark:text-white"
              >
                {gettext("Subject")}
              </label>
              <.input
                field={f[:roomname]}
                type="text"
                id="subject"
                placeholder={gettext("Let us know how we can help you")}
                maxlength="30"
                class="bg-gray-50 border border-gray-300 text-gray-900 text-sm rounded-lg focus:ring-blue-500 focus:border-blue-500 block w-full p-2.5 dark:bg-gray-700 dark:border-gray-600 dark:placeholder-gray-400 dark:text-white dark:focus:ring-blue-500 dark:focus:border-blue-500"
              />
            </div>

    <!-- Message Input -->
            <div class="mb-6">
              <label
                for="message"
                class="block mb-2 text-sm font-medium text-gray-900 dark:text-white"
              >
                {gettext("Your message")}
              </label>
              <.input
                field={f[:message]}
                type="textarea"
                id="message"
                rows="4"
                placeholder={gettext("Your message...")}
                required
                maxlength="255"
                minlength="5"
                class="block p-2.5 w-full text-sm text-gray-900 bg-gray-50 rounded-lg border border-gray-300 focus:ring-blue-500 focus:border-blue-500 dark:bg-gray-700 dark:border-gray-600 dark:placeholder-gray-400 dark:text-white dark:focus:ring-blue-500 dark:focus:border-blue-500"
              />
            </div>

    <!-- Submit Button -->
            <:actions>
              <.button
                type="submit"
                class="text-white bg-blue-700 hover:bg-blue-800 w-full focus:ring-4 focus:ring-blue-300 font-medium rounded-lg text-sm px-5 py-2.5 mb-2 dark:bg-blue-600 dark:hover:bg-blue-700 focus:outline-none dark:focus:ring-blue-800 block"
              >
                {gettext("Send message")}
              </.button>
            </:actions>
          </.simple_form>
        </.contact_drawer>
      </div>
    </footer>
    """
  end
end
