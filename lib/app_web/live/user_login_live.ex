defmodule AppWeb.UserLoginLive do
  use AppWeb, :live_view
  use Gettext, backend: AppWeb.Gettext

  def render(assigns) do
    ~H"""
    <div class="my-4 mx-auto max-w-md">
    <.card>
    <div class="mx-auto max-w-sm">
      <.header class="text-center">
        {gettext("Log in to account")}
        <:subtitle>
          {gettext("Don't have an account?")}"
          <.link navigate={~p"/users/register"} class="font-semibold text-brand hover:underline">
            {gettext("Sign up")}
          </.link>
          {gettext("for an account now.")}
        </:subtitle>
      </.header>

      <.simple_form for={@form} id="login_form" action={~p"/users/log_in"} phx-update="ignore">
        <.input field={@form[:email]} type="email" label={gettext("Email")} required />
        <%!-- <.input field={@form[:username]} type="text" label="Username" required /> --%>
        <.input field={@form[:password]} type="password" label={gettext("Password")} required />

        <:actions>
          <.input field={@form[:remember_me]} type="checkbox" label={gettext("Keep me logged in")} />
            <.link href={~p"/users/reset_password"} class="text-sm font-semibold text-gray-900 hover:text-gray-700 dark:text-gray-300 dark:hover:text-gray-500">
            {gettext("Forgot your password?")}"
          </.link>
        </:actions>
        <:actions>
          <.button type="submit" phx-disable-with="Logging in..." class="w-full">
            {gettext("Log in")} <span aria-hidden="true">→</span>
          </.button>
        </:actions>
      </.simple_form>
    </div>
    </.card>
    </div>
    """
  end

  def mount(_params, _session, socket) do
    email = Phoenix.Flash.get(socket.assigns.flash, :email)
    form = to_form(%{"email" => email}, as: "user")
    {:ok, assign(socket, form: form), temporary_assigns: [form: form]}
  end

  # All other events will be redirected and resolved by the LiveHelper
  def handle_event(event, params, socket) do
    AppWeb.LiveHelper.handle_event(event, params, socket)
  end

  # ... all your other handle_info functions go here

  # All other info handlers will be redirected and resolved by the LiveHelper
  def handle_info(message, socket) do
    AppWeb.LiveHelper.handle_info(message, socket)
  end

end
