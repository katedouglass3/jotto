defmodule AppWeb.Router do
  use AppWeb, :router

  import AppWeb.UserAuth
  import AppWeb.LocaleController, only: [put_locale: 2]

  pipeline :browser do
    plug :accepts, ["html"]
    plug :fetch_session
    plug :put_locale
    plug :fetch_live_flash
    plug :put_root_layout, html: {AppWeb.Layouts, :root}
    plug :protect_from_forgery
    plug :put_secure_browser_headers
    plug :fetch_current_user
    plug AppWeb.CustomPlug
  end

  pipeline :api do
    plug :accepts, ["json"]
  end

  scope "/", AppWeb do
    pipe_through :browser

    # get "/", PageController, :home
    # get "/bio", PageController, :bio
    # get "/courses", PageController, :courses
    # get "/courses/:slug", PageController, :courses
    # get "/courses/:slug/edit", PageController, :edit
    # get "/planets", PlanetsController, :planets
    # get "/planets/:slug", PlanetsController, :planets

    put "/locale/:locale", LocaleController, :update

    # live "/live/planets", PlanetsLive
    # live "/facemash", FacemashLive

    # live "/posts", PostsLive.Index, :index
    # live "/posts/new", PostsLive.New, :new
    # live "/posts/:id/edit", PostsLive.Edit, :edit
    # live "/posts/:id", PostsLive.Show, :show
    # live "/posts/:id/show/edit", PostsLive.Show.Edit, :edit
  end

  # Other scopes may use custom stacks.
  # scope "/api", AppWeb do
  #   pipe_through :api
  # end

  # Enable LiveDashboard and Swoosh mailbox preview in development
  if Application.compile_env(:app, :dev_routes) do
    # If you want to use the LiveDashboard in production, you should put
    # it behind authentication and allow only admins to access it.
    # If your application does not have an admins-only section yet,
    # you can use Plug.BasicAuth to set up some basic authentication
    # as long as you are also using SSL (which you should anyway).
    import Phoenix.LiveDashboard.Router

    scope "/dev" do
      pipe_through :browser

      live_dashboard "/dashboard", metrics: AppWeb.Telemetry
      forward "/mailbox", Plug.Swoosh.MailboxPreview
    end
  end

  ## Authentication routes

  scope "/", AppWeb do
    pipe_through [:browser, :redirect_if_user_is_authenticated]

    live_session :redirect_if_user_is_authenticated,
      on_mount: [
        {AppWeb.UserAuth, :put_locale},
        {AppWeb.UserAuth, :redirect_if_user_is_authenticated},
        {AppWeb.UserAuth, :add_message_changeset}
      ] do
      live "/users/register", UserRegistrationLive, :new
      live "/users/log_in", UserLoginLive, :new
      live "/users/reset_password", UserForgotPasswordLive, :new
      live "/users/reset_password/:token", UserResetPasswordLive, :edit
    end

    post "/users/log_in", UserSessionController, :create
  end

  scope "/", AppWeb do
    pipe_through [:browser, :require_authenticated_user]

    live_session :require_authenticated_user,
      on_mount: [
        {AppWeb.UserAuth, :put_locale},
        {AppWeb.UserAuth, :ensure_authenticated},
        {AppWeb.UserAuth, :add_message_changeset}
      ] do
      live "/users/settings", UserSettingsLive, :edit
      live "/users/settings/confirm_email/:token", UserSettingsLive, :confirm_email

      # live "/topics/new", TopicLive.Index, :new
      # live "/topics/:slug/edit", TopicLive.Index, :edit
      # live "/topics/:slug/show/edit", TopicLive.Show, :edit

      # live "/topics/:slug/pages/new", PageLive.Index, :new
      # live "/topics/:slug/pages/:page_id/edit", PageLive.Show, :edit
      # live "/topics/:slug/pages/:page_id/show/edit", PageLive.Show, :edit

      # live "/topics", TopicLive.Index, :index
      # live "/topics/:slug", TopicLive.Show, :show

      # live "/topics/:slug/pages", PageLive.Index, :index
      # live "/topics/:slug/pages/:page_id", PageLive.Show, :show

      # live "/items", ItemLive.Index, :index
      # live "/items/new", ItemLive.Index, :new
      # live "/items/:id/edit", ItemLive.Index, :edit

      # live "/items/:id", ItemLive.Show, :show
      # live "/items/:id/show/edit", ItemLive.Show, :edit

      # live "/pages/new", PageLive.Index, :new
      # live "/pages/:id/edit", PageLive.Index, :edit
      # live "/pages/:id/show/edit", PageLive.Show, :edit

      resources "/messages", MessageController

      live "/jotto/daily", AppLive, :daily
      live "/jotto/daily/help", AppLive, :dailyhelp
      live "/jotto/daily/stats", AppLive, :dailystats
    end
  end

  scope "/", AppWeb do
    pipe_through [:browser]

    live_session :public_live,
      on_mount: [{AppWeb.UserAuth, :put_locale}, {AppWeb.UserAuth, :add_message_changeset}] do
      # live "/live/planets", PlanetsLive
      # live "/facemash", FacemashLive
      # live "/animations", AnimationsLive


      # # live "/pages", PageLive.Index, :index
      # # live "/pages/:id", PageLive.Show, :show

      # live "/posts", PostsLive.Index, :index
      # live "/posts/new", PostsLive.New, :new
      # live "/posts/:id/edit", PostsLive.Edit, :edit
      # live "/posts/:id", PostsLive.Show, :show

      # live "/gallery", GalleryLive
      # live "/minesweeper", MinesweeperLive
      # live "/minesweeper/:id", MinesweeperLive
      # live "/charts", ChartsLive

      # Everything below is for Jotto
      live "/", AppLive, :home
      live "/jotto", AppLive, :home
      live "/jotto/settings", AppLive, :settings
      live "/jotto/helpsolo", AppLive, :helpsolo
      live "/jotto/helptwo", AppLive, :helptwo
      live "/jotto/stats", AppLive, :stats

      live "/jotto/practice", AppLive, :practice
      live "/jotto/practice/help", AppLive, :practicehelp
      live "/jotto/practice/stats", AppLive, :practicestats

      live "/jotto/player", AppLive, :new
      live "/jotto/player/:game_id", AppLive, :play
      live "/jotto/player/:game_id/help", AppLive, :playhelp
      live "/jotto/player/:game_id/stats", AppLive, :playstats
      live "/jotto/player/:game_id/settings", AppLive, :playsettings

    end
  end

  scope "/", AppWeb do
    pipe_through [:browser]

    live_session :public_live_no_layout,
      on_mount: [{AppWeb.UserAuth, :put_locale}, {AppWeb.UserAuth, :add_message_changeset}],
      layout: false do
      # live "/chat", ChatLive, :chat
      # live "/chat/join", ChatLive, :join
      # live "/posts/:id/show/edit", PostsLive.Show.Edit, :edit
      # # live "/animations", AnimationsLive
      # live "/accessibility", AccessibilityLive
    end
  end

  scope "/", AppWeb do
    pipe_through [:browser]

    delete "/users/log_out", UserSessionController, :delete

    live_session :current_user,
      on_mount: [{AppWeb.UserAuth, :mount_current_user}] do
      live "/users/confirm/:token", UserConfirmationLive, :edit
      live "/users/confirm", UserConfirmationInstructionsLive, :new
    end
  end
end
