defmodule AppWeb.AppLive do
  @moduledoc """
  This module defines the LiveView for the app.
  """
  use AppWeb, :live_view

  alias AppWeb.Live.Pages

  # Will assign user fields
  on_mount {AppWeb.UserAuth, :mount_current_user}

  @impl true
  def render(%{live_action: :home} = assigns), do: Pages.HomePage.render(assigns)

  def render(%{live_action: :settings} = assigns), do: Pages.HomePage.render(assigns)

  def render(%{live_action: :helpsolo} = assigns), do: Pages.HomePage.render(assigns)

  def render(%{live_action: :helptwo} = assigns), do: Pages.HomePage.render(assigns)

  def render(%{live_action: :stats} = assigns), do: Pages.HomePage.render(assigns)

  def render(%{live_action: :daily} = assigns), do: Pages.DailyJottoPage.render(assigns)

  def render(%{live_action: :dailystats} = assigns), do: Pages.DailyJottoPage.render(assigns)

  def render(%{live_action: :dailyhelp} = assigns), do: Pages.DailyJottoPage.render(assigns)

  def render(%{live_action: :practice} = assigns), do: Pages.PracticePage.render(assigns)

  def render(%{live_action: :practicehelp} = assigns), do: Pages.PracticePage.render(assigns)

  def render(%{live_action: :practicestats} = assigns), do: Pages.PracticePage.render(assigns)

  def render(%{live_action: :new} = assigns), do: Pages.PlayerPage.render(assigns)

  def render(%{live_action: :play} = assigns), do: Pages.PlayerPage.render(assigns)

  def render(%{live_action: :playhelp} = assigns), do: Pages.PlayerPage.render(assigns)

  def render(%{live_action: :playstats} = assigns), do: Pages.PlayerPage.render(assigns)

  def render(%{live_action: :playsettings} = assigns), do: Pages.PlayerPage.render(assigns)

  def render(%{live_action: :create_game} = assigns), do: Pages.PlayerPage.render(assigns)

  def render(%{live_action: :error} = assigns) do
    ~H"""
    <div class="error-page">
      <h1>Error</h1>
      <p>Something went wrong. Please try again later.</p>
    </div>
    """
  end

  @impl true
  def mount(params, session, socket) do
    case socket.assigns.live_action do
      :home -> Pages.HomePage.mount(params, session, socket)
      :settings -> Pages.HomePage.mount(params, session, socket)
      :helpsolo -> Pages.HomePage.mount(params, session, socket)
      :helptwo -> Pages.HomePage.mount(params, session, socket)
      :stats -> Pages.HomePage.mount(params, session, socket)
      :daily -> Pages.DailyJottoPage.mount(params, session, socket)
      :dailystats -> Pages.DailyJottoPage.mount(params, session, socket)
      :dailyhelp -> Pages.DailyJottoPage.mount(params, session, socket)
      :practice -> Pages.PracticePage.mount(params, session, socket)
      :practicehelp -> Pages.PracticePage.mount(params, session, socket)
      :practicestats -> Pages.PracticePage.mount(params, session, socket)
      :new -> Pages.PlayerPage.mount(params, session, socket)
      :play -> Pages.PlayerPage.mount(params, session, socket)
      :playhelp -> Pages.PlayerPage.mount(params, session, socket)
      :playstats -> Pages.PlayerPage.mount(params, session, socket)
      :playsettings -> Pages.PlayerPage.mount(params, session, socket)
      :create_game -> Pages.PlayerPage.mount(params, session, socket)
      :_ -> {:ok, socket}

    end
  end

  @impl true
  def handle_params(params, uri, socket) do
    case socket.assigns.live_action do
      :home -> Pages.HomePage.handle_params(params, uri, socket)
      :settings -> Pages.HomePage.handle_params(params, uri, socket)
      :helpsolo -> Pages.HomePage.handle_params(params, uri, socket)
      :helptwo -> Pages.HomePage.handle_params(params, uri, socket)
      :stats -> Pages.HomePage.handle_params(params, uri, socket)
      :daily -> Pages.DailyJottoPage.handle_params(params, uri, socket)
      :dailystats -> Pages.DailyJottoPage.handle_params(params, uri, socket)
      :dailyhelp -> Pages.DailyJottoPage.handle_params(params, uri, socket)
      :practice -> Pages.PracticePage.handle_params(params, uri, socket)
      :practicehelp -> Pages.PracticePage.handle_params(params, uri, socket)
      :practicestats -> Pages.PracticePage.handle_params(params, uri, socket)
      :new -> Pages.PlayerPage.handle_params(params, uri, socket)
      :create_game -> Pages.PlayerPage.handle_params(params, uri, socket)
      :play -> Pages.PlayerPage.handle_params(params, uri, socket)
      :playhelp -> Pages.PlayerPage.handle_params(params, uri, socket)
      :playstats -> Pages.PlayerPage.handle_params(params, uri, socket)
      :playsettings -> Pages.PlayerPage.handle_params(params, uri, socket)
      _ -> {:noreply, socket}
    end
  end

  @impl true
  def handle_event(event, params, socket) do
    case socket.assigns.live_action do
      :home -> Pages.HomePage.handle_event(event, params, socket)
      :settings -> Pages.HomePage.handle_event(event, params, socket)
      :helpsolo -> Pages.HomePage.handle_event(event, params, socket)
      :helptwo -> Pages.HomePage.handle_event(event, params, socket)
      :stats -> Pages.HomePage.handle_event(event, params, socket)
      :daily -> Pages.DailyJottoPage.handle_event(event, params, socket)
      :dailystats -> Pages.DailyJottoPage.handle_event(event, params, socket)
      :dailyhelp -> Pages.DailyJottoPage.handle_event(event, params, socket)
      :practice -> Pages.PracticePage.handle_event(event, params, socket)
      :practicehelp -> Pages.PracticePage.handle_event(event, params, socket)
      :practicestats -> Pages.PracticePage.handle_event(event, params, socket)
      :new -> Pages.PlayerPage.handle_event(event, params, socket)
      :create_game -> Pages.PlayerPage.handle_event(event, params, socket)
      :play -> Pages.PlayerPage.handle_event(event, params, socket)
      :playhelp -> Pages.PlayerPage.handle_event(event, params, socket)
      :playstats -> Pages.PlayerPage.handle_event(event, params, socket)
      :playsettings -> Pages.PlayerPage.handle_event(event, params, socket)
      _ -> {:noreply, socket}
    end
  end

  @impl true
  def handle_info(info, socket) do
    IO.puts("APP_LIVE: Received message in main handle_info")
    IO.inspect(info, label: "Message details")

    case socket.assigns.live_action do
      :new -> Pages.PlayerPage.handle_info(info, socket)
      :create_game -> Pages.PlayerPage.handle_info(info, socket)
      :play -> Pages.PlayerPage.handle_info(info, socket)
      :playhelp -> Pages.PlayerPage.handle_info(info, socket)
      :playstats -> Pages.PlayerPage.handle_info(info, socket)
      :playsettings -> Pages.PlayerPage.handle_info(info, socket)
      _ -> {:noreply, socket}
    end
  end
end
