defmodule AppWeb.Live.Pages.PlayerPage do
  use AppWeb, :live_view

  alias App.ETS
  alias App.Jotto.JottoMult

  @impl true
  def mount(_params, _session, socket) do
    # FUTURE WORK - implement chat
    # user = Account.get_user!(socket.assigns.user_id)

    # username_value =
    #   case user do
    #     nil -> ""
    #     user -> user.username
    #   end

    settings_changeset =
      %JottoMult{}
      |> Ecto.Changeset.cast(%{}, [:target_score])

    {:ok,
     assign(socket,
       player_id: nil,
       reset_key: 0,
       settings_changeset: settings_changeset,
       error: nil
     )}
  end

  @impl true
  def render(%{game: %{player2: nil}} = assigns) do
    ~H"""
    <div class="container mx-auto p-4 text-gray-900 dark:text-gray-100">
      <.modal
        id="share-link"
        show
        backdrop="static"
        on_cancel={JS.patch(~p"/jotto")}
        heading={gettext("Waiting for Opponent...")}
      >
        <.paragraph class="italic text-center">
          {gettext("Share the link or room name with your opponent to start the game.")}
        </.paragraph>
        <.live_component
          module={AppWeb.Components.Live.CopyField}
          backdrop="static"
          id="share-link-component"
          value={AppWeb.Endpoint.url() <> ~p"/jotto/player/#{@game.id}"}
          on_cancel={JS.patch(~p"/jotto")}
        />
      </.modal>
    </div>
    """
  end

  def render(%{game: %{player1: _player1, player2: _player2}} = assigns) do
    IO.inspect(assigns.game, label: "Current game state")
    IO.inspect(assigns.game.player1, label: "Player 1")
    IO.inspect(assigns.game.player2, label: "Player 2")
    IO.inspect(assigns.player_id, label: "Player ID")

    if assigns.game.player2 == assigns.player_id do
      render_player2(assigns)
    else
      render_player1(assigns)
    end
  end

  def render(assigns) do
    ~H"""
    <div class="flex flex-col items-center justify-center h-screen">
      <.header class="text-4xl font-bold mb-4">{gettext("Something went wrong!")}</.header>
      <.paragraph class="text-lg mb-6">
        {gettext(
          "An unexpected error occurred. Please return to the previous working page or return home."
        )}
      </.paragraph>
      <.button type="button" color="purple" patch={~p"/jotto"}>
        {gettext("Go Home")}
      </.button>
    </div>
    """
  end

  defp render_player1(assigns) do
    ~H"""
    <div class="flex items-center justify-end space-x-3">
      <.button
        type="button"
        icon="stats"
        color="none"
        size="none"
        patch={~p"/jotto/player/#{@game.id}/stats?player_id=#{@game.player1}"}
        aria-label="Check stats for daily Jotto"
      >
      </.button>
      <.button
        type="button"
        icon="help"
        color="none"
        size="none"
        patch={~p"/jotto/player/#{@game.id}/help?player_id=#{@game.player1}"}
        aria-label="Learn how to play Jotto"
      >
      </.button>
      <.button
        type="button"
        icon="settings"
        color="none"
        size="none"
        patch={~p"/jotto/player/#{@game.id}/settings?#{[player_id: @game.player1]}"}
        aria-label="Jotto Settings"
      >
      </.button>
      <.modal
        :if={@live_action == :playsettings}
        id="play-settings-modal"
        show
        backdrop="dynamic"
        on_cancel={JS.patch(~p"/jotto/player/#{@game.id}?player_id=#{@game.player1}")}
        heading={gettext("Settings")}
      >
        <%= if @game.player1_guesses != nil and @game.player1_guesses != [] and @game.score1 != 0 do %>
          <.paragraph class="m-4 text-center">
            {gettext("Settings cannot be changed mid-game.")}
          </.paragraph>
        <% else %>
          <.form for={@settings_changeset} phx-submit="save_settings" id="play-settings-form">
            <div class="m-4">
              <.select
                id="target_score"
                options={[
                  {"150 Points", 150},
                  {"200 Points", 200},
                  {"250 Points", 250},
                  {"300 Points", 300}
                ]}
                label="Points to Win"
                selected={assigns.game.target_score}
              />
              <.button type="submit" class="mt-4">Save</.button>
            </div>
          </.form>
        <% end %>
      </.modal>

      <.modal
        :if={@live_action == :playhelp}
        id="play-help-modal"
        show
        backdrop="dynamic"
        on_cancel={JS.patch(~p"/jotto/player/#{@game.id}?player_id=#{@game.player1}")}
        heading={gettext("How to Play Jotto")}
      >
        <div class="p-4 space-y-4 text-gray-500 dark:text-gray-400">
          <section>
            <.header size="lg" class="font-semibold">
              {gettext("Two Player (Play With Friend)")}
            </.header>
            <p>
              {gettext(
                "In this mode, you'll play against a friend. One of you will choose a secret 5-letter word, and the other will try to guess it."
              )}
            </p>
            <ol class="list-decimal list-inside text-gray-900 dark:text-gray-100">
              <li>
                <strong>{gettext("Choose a secret word.")}</strong>
                <span class="text-gray-500 dark:text-gray-400">
                  {gettext("Each player selects a 5-letter word.")}
                </span>
              </li>
              <li>
                <strong>{gettext("Take turns guessing.")}</strong>
                <span class="text-gray-500 dark:text-gray-400">
                  {gettext(
                    "Players will alternate making guesses,receiving feedback on the jots for each guess."
                  )}
                </span>
              </li>
              <li>
                <strong>{gettext("Guess the word.")}</strong>
                <span class="text-gray-500 dark:text-gray-400">
                  {gettext("A round ends when the first player guesses their opponent's secret word.")}
                </span>
              </li>
              <li>
                <strong>{gettext("Play to the target score.")}</strong>
                <span class="text-gray-500 dark:text-gray-400">
                  {gettext(
                    "Continue playing rounds until someone reaches the target score. The target score can be changed in settings between rounds."
                  )}
                </span>
              </li>
            </ol>
            <p>
              {gettext("To start, create a room, and send the room link to your friend.")}
            </p>
          </section>
        </div>
      </.modal>
      <.modal
        :if={@live_action == :playstats}
        id="play-stats-modal"
        show
        backdrop="dynamic"
        on_cancel={JS.patch(~p"/jotto/player/#{@game.id}?player_id=#{@game.player1}")}
        heading={gettext("Score")}
      >
        <div class="flex justify-center items-center mt-4 w-full max-w-xs mx-auto">
          <canvas
            id="score-chart"
            phx-hook="Chart"
            data-config={Jason.encode!(score_chart_config(@game.score1, @game.score2))}
            class="w-full h-48"
          />
        </div>
      </.modal>
    </div>

    <div class="container mx-auto p-4 text-gray-900 dark:text-gray-100">
      <.modal
        :if={is_nil(@game.secret1)}
        id="create-player1-game-modal"
        show
        backdrop="static"
        on_cancel={JS.patch(~p"/jotto")}
        heading={gettext("Start Game")}
      >
        <.simple_form :let={f} for={@message_changeset} phx-submit="setup_game">
          <.error :if={@message_changeset.action}>
            {gettext("Oops, something went wrong! Please check the errors below.")}
          </.error>

    <!-- Username Input -->
          <%!-- <span class="flex flex-row justify-center items-center p-2 mb-6">
            <label for="username" class="block mb-2 text-sm font-medium text-gray-900 dark:text-white">
              {gettext("Username")}
            </label>
            <.input
              field={f[:username]}
              type="text"
              id="username"
              value={@username_value}
              placeholder={gettext("your_username")}
              required
              class="bg-gray-50 border border-gray-300 text-gray-900 text-sm rounded-lg focus:ring-blue-500 focus:border-blue-500 block w-full p-2.5 dark:bg-gray-700 dark:border-gray-600 dark:placeholder-gray-400 dark:text-white dark:focus:ring-blue-500 dark:focus:border-blue-500 mx-6"
            />
          </span> --%>

    <!-- Secret Word Input -->
          <%= if @error do %>
            <div class="flex justify-center mt-2 text-red-500 font-semibold">
              {@error}
            </div>
          <% end %>
          <div class="flex flex-col md:flex-row justify-center items-center mb-6">
            <label
              for="secret_word"
              class="block mb-2 text-sm font-medium text-gray-900 dark:text-white"
            >
              {gettext("Secret Word")}
            </label>
            <.input
              field={f[:secret_word]}
              type="text"
              id="secret_word"
              placeholder={gettext("Your Secret Word")}
              required
              class="bg-gray-50 border border-gray-300 text-gray-900 text-sm rounded-lg focus:ring-blue-500 focus:border-blue-500 block w-full p-2.5 dark:bg-gray-700 dark:border-gray-600 dark:placeholder-gray-400 dark:text-white dark:focus:ring-blue-500 dark:focus:border-blue-500 sm:mx-2 md:mx-5"
            />
          </div>

    <!-- Submit Button -->
          <div class="flex flex-row justify-center items-center text-center">
            <.button
              type="submit"
              color="purple"
              class="text-white bg-blue-700 hover:bg-blue-800 focus:ring-4 focus:ring-blue-300 font-medium rounded-lg text-sm px-5 py-2.5 mb-2 dark:bg-blue-600 dark:hover:bg-blue-700 focus:outline-none dark:focus:ring-blue-800"
            >
              {gettext("Play Jotto")}
            </.button>
          </div>
        </.simple_form>
      </.modal>
      <.modal
        :if={@game.player1_win}
        id="win-modal"
        show
        backdrop="dynamic"
        on_cancel={JS.patch(~p"/jotto/player/#{@game.id}?player_id=#{@game.player1}")}
        heading={gettext("You win!")}
      >
        <div class="flex flex-col items-center">
          <div class="mt-2 text-center font-mono text-lg">
            <%= if @game.game_over do %>
              {gettext("You guessed the secret word and got to the target score first!")}
            <% else %>
              {gettext("You guessed the secret word!")}
            <% end %>
          </div>
          <div class="mt-2 text-center font-mono text-lg">
            {gettext("Your score: ")}{@game.score1}
          </div>
          <div class="mt-4 w-full max-w-xs">
            <canvas
              id="score-chart"
              phx-hook="Chart"
              data-config={Jason.encode!(score_chart_config(@game.score1, @game.score2))}
              class="w-full h-48"
            />
          </div>
          <div class="mt-4">
            <%= if @game.game_over do %>
              <.button phx-click="play_again" color="purple">
                {gettext("Play Again")}
              </.button>
            <% else %>
              <.button phx-click="next_round" color="purple">
                {gettext("Next Round")}
              </.button>
            <% end %>
          </div>
        </div>
      </.modal>

      <.modal
        :if={@game.player2_win}
        id="loser-modal"
        show
        backdrop="dynamic"
        on_cancel={JS.patch(~p"/jotto/player/#{@game.id}?player_id=#{@game.player1}")}
        heading={gettext("You Lost")}
      >
        <div class="flex flex-col items-center">
          <div class="mt-2 text-center font-mono text-lg">
            <%= if @game.game_over do %>
              {gettext("You ran out of guesses and your opponent got to the target score first :(")}
            <% else %>
              {gettext("You ran out of guesses :(")}
            <% end %>
          </div>
          <div class="mt-2 text-center font-mono text-lg">
            {gettext("Your score: ")}{@game.score1}
          </div>
          <div class="mt-4 w-full max-w-xs">
            <canvas
              id="score-chart"
              phx-hook="Chart"
              data-config={Jason.encode!(score_chart_config(@game.score1, @game.score2))}
              class="w-full h-48"
            />
          </div>
          <div class="mt-4">
            <%= if @game.game_over do %>
              <.button phx-click="play_again" color="purple">
                {gettext("Play Again")}
              </.button>
            <% else %>
              <.button phx-click="next_round" color="purple">
                {gettext("Next Round")}
              </.button>
            <% end %>
          </div>
        </div>
      </.modal>

      <div class="flex justify-center">
        <div class="text-center">
          <.header size="4xl" class="font-bold">{gettext("JOTTO")}</.header>
        </div>
      </div>

      <%= if @error do %>
        <div class="flex justify-center mt-2 text-red-500 font-semibold">
          {@error}
        </div>
      <% end %>

      <div class="block md:hidden">
        <.live_component
          module={AppWeb.Components.Live.Tabs}
          id="tabs-component"
          tabs={[gettext("Your Guesses"), gettext("Opponent's Guesses")]}
          tab_contents={[player1_your_guesses_tab(assigns), player1_opponent_guesses_tab(assigns)]}
        />
      </div>

      <div class="hidden md:flex justify-evenly m-4">
        {player1_your_guesses_tab(assigns)}
        {player1_opponent_guesses_tab(assigns)}
      </div>

      <%!-- <.drawer>
        <.live_component
          module={AppWeb.Components.Live.Chat}
          id="chat-component"
          game_id={@game.id}
          username={@username_value}
        />
      </.drawer> --%>

      <div class="mt-4">
        <.header size="lg" class="font-semibold">{gettext("Eliminating Alphabet")}</.header>
        <div class="flex flex-wrap justify-between mt-4">
          <%= for codepoint <- ?A..?Z do %>
            <% letter = <<codepoint::utf8>> %>
            <.live_component
              module={AppWeb.Components.Live.LetterToggle}
              id={"letter#{letter}-toggle"}
              letter={letter}
              reset_key={@reset_key}
            />
          <% end %>
        </div>
      </div>
    </div>
    """
  end

  defp render_player2(assigns) do
    ~H"""
    <div class="container mx-auto p-4 text-gray-900 dark:text-gray-100">
      <div class="flex items-center justify-end space-x-3">
        <.button
          type="button"
          icon="stats"
          color="none"
          size="none"
          patch={~p"/jotto/player/#{@game.id}/stats?player_id=#{@game.player2}"}
          aria-label="Check stats for daily Jotto"
        >
        </.button>
        <.button
          type="button"
          icon="help"
          color="none"
          size="none"
          patch={~p"/jotto/player/#{@game.id}/help?player_id=#{@game.player2}"}
          aria-label="Learn how to play Jotto"
        >
        </.button>
        <.button
          type="button"
          icon="settings"
          color="none"
          size="none"
          patch={~p"/jotto/player/#{@game.id}/settings?#{[player_id: @game.player2]}"}
          aria-label="Jotto Settings"
        >
        </.button>
        <.modal
          :if={@live_action == :playsettings}
          id="play-settings-modal"
          show
          backdrop="dynamic"
          on_cancel={JS.patch(~p"/jotto/player/#{@game.id}?player_id=#{@game.player2}")}
          heading={gettext("Settings")}
        >
          <%= if @game.player1_guesses != nil and @game.player1_guesses != [] and @game.score1 != 0 do %>
            <.paragraph class="m-4 text-center">
              {gettext("Settings cannot be changed mid-game.")}
            </.paragraph>
          <% else %>
            <.form for={@settings_changeset} phx-submit="save_settings" id="play-settings-form">
              <div class="m-4">
                <.select
                  id="target_score"
                  options={[
                    {"150 Points", 150},
                    {"200 Points", 200},
                    {"250 Points", 250},
                    {"300 Points", 300}
                  ]}
                  label="Points to Win"
                  selected={assigns.game.target_score}
                />
                <div class="flex items-center justify-center">
                  <.button type="submit" class="m-4">Save</.button>
                </div>
              </div>
            </.form>
          <% end %>
        </.modal>

        <.modal
          :if={@live_action == :playhelp}
          id="play-help-modal"
          show
          backdrop="dynamic"
          on_cancel={JS.patch(~p"/jotto/player/#{@game.id}?player_id=#{@game.player2}")}
          heading={gettext("How to Play Jotto")}
        >
          <div class="p-4 space-y-4 text-gray-500 dark:text-gray-400">
            <section>
              <.header size="lg" class="font-semibold">
                {gettext("Two Player (Play With Friend)")}
              </.header>
              <p>
                {gettext(
                  "In this mode, you'll play against a friend. One of you will choose a secret 5-letter word, and the other will try to guess it."
                )}
              </p>
              <ol class="list-decimal list-inside text-gray-900 dark:text-gray-100">
                <li>
                  <strong>{gettext("Choose a secret word.")}</strong>
                  <span class="text-gray-500 dark:text-gray-400">
                    {gettext("Each player selects a 5-letter word.")}
                  </span>
                </li>
                <li>
                  <strong>{gettext("Take turns guessing.")}</strong>
                  <span class="text-gray-500 dark:text-gray-400">
                    {gettext(
                      "Players will alternate making guesses,receiving feedback on the jots for each guess."
                    )}
                  </span>
                </li>
                <li>
                  <strong>{gettext("Guess the word.")}</strong>
                  <span class="text-gray-500 dark:text-gray-400">
                    {gettext(
                      "A round ends when the first player guesses their opponent's secret word."
                    )}
                  </span>
                </li>
                <li>
                  <strong>{gettext("Play to the target score.")}</strong>
                  <span class="text-gray-500 dark:text-gray-400">
                    {gettext(
                      "Continue playing rounds until someone reaches the target score. The target score can be changed in settings between rounds."
                    )}
                  </span>
                </li>
              </ol>
              <p>
                {gettext("To start, create a room, and send the room link to your friend.")}
              </p>
            </section>
          </div>
        </.modal>
        <.modal
          :if={@live_action == :playstats}
          id="play-stats-modal"
          show
          backdrop="dynamic"
          on_cancel={JS.patch(~p"/jotto/player/#{@game.id}?player_id=#{@game.player2}")}
          heading={gettext("Score")}
        >
          <div class="flex justify-center items-center mt-4 w-full max-w-xs mx-auto">
            <canvas
              id="score-chart"
              phx-hook="Chart"
              data-config={Jason.encode!(score_chart_config(@game.score2, @game.score1))}
              class="w-full h-48"
            />
          </div>
        </.modal>
      </div>

      <.modal
        :if={is_nil(@game.secret2)}
        id="create-player2-game-modal"
        show
        backdrop="static"
        on_cancel={JS.patch(~p"/jotto")}
        heading={gettext("Start Game")}
      >
        <.simple_form :let={f} for={@message_changeset} phx-submit="setup_game">
          <.error :if={@message_changeset.action}>
            {gettext("Oops, something went wrong! Please check the errors below.")}
          </.error>

    <!-- Username Input -- ADD BACK IF CHAT IMPLEMENTED -->
          <%!-- <span class="flex flex-row justify-center items-center p-2 mb-6">
            <label for="email" class="block mb-2 text-sm font-medium text-gray-900 dark:text-white">
              {gettext("Username")}
            </label>
            <.input
              field={f[:username]}
              type="text"
              id="player2_username"
              value={@username_value}
              placeholder={gettext("your_username")}
              required
              class="bg-gray-50 border border-gray-300 text-gray-900 text-sm rounded-lg focus:ring-blue-500 focus:border-blue-500 block w-full p-2.5 dark:bg-gray-700 dark:border-gray-600 dark:placeholder-gray-400 dark:text-white dark:focus:ring-blue-500 dark:focus:border-blue-500 mx-6"
            />
          </span> --%>

    <!-- Secret Word Input -->
          <%= if @error do %>
            <div class="flex justify-center mt-2 text-red-500 font-semibold">
              {@error}
            </div>
          <% end %>
          <div class="flex flex-col md:flex-row justify-center items-center mb-6">
            <label
              for="secret_word"
              class="block mb-2 text-sm font-medium text-gray-900 dark:text-white"
            >
              {gettext("Secret Word")}
            </label>
            <.input
              field={f[:secret_word]}
              type="text"
              id="player2_secret_word"
              placeholder={gettext("Your Secret Word")}
              maxlength="30"
              required
              class="bg-gray-50 border border-gray-300 text-gray-900 text-sm rounded-lg focus:ring-blue-500 focus:border-blue-500 block w-full p-2.5 dark:bg-gray-700 dark:border-gray-600 dark:placeholder-gray-400 dark:text-white dark:focus:ring-blue-500 dark:focus:border-blue-500 sm:mx-2 mx-5"
            />
          </div>

    <!-- Submit Button -->
          <div class="flex flex-row justify-center items-center text-center">
            <.button
              type="submit"
              color="purple"
              class="text-white bg-blue-700 hover:bg-blue-800 focus:ring-4 focus:ring-blue-300 font-medium rounded-lg text-sm px-5 py-2.5 mb-2 dark:bg-blue-600 dark:hover:bg-blue-700 focus:outline-none dark:focus:ring-blue-800"
            >
              {gettext("Play Jotto")}
            </.button>
          </div>
        </.simple_form>
      </.modal>
      <.modal
        :if={@game.player2_win}
        id="player2-winner-modal"
        show
        backdrop="dynamic"
        on_cancel={JS.patch(~p"/jotto/player")}
        heading={gettext("You win!")}
      >
        <div class="flex flex-col items-center">
          <div class="mt-2 text-center font-mono text-lg">
            <%= if @game.game_over do %>
              {gettext("You guessed the secret word and got to the target score first!")}
            <% else %>
              {gettext("You guessed the secret word!")}
            <% end %>
          </div>
          <div class="mt-2 text-center font-mono text-lg">
            {gettext("Your score: ")}{@game.score1}
          </div>
          <div class="mt-4 w-full max-w-xs">
            <canvas
              id="score-chart"
              phx-hook="Chart"
              data-config={Jason.encode!(score_chart_config(@game.score2, @game.score1))}
              class="w-full h-48"
            />
          </div>
          <div class="mt-4">
            <%= if @game.game_over do %>
              <.button phx-click="play_again" color="purple">
                {gettext("Play Again")}
              </.button>
            <% else %>
              <.button phx-click="next_round" color="purple">
                {gettext("Next Round")}
              </.button>
            <% end %>
          </div>
        </div>
      </.modal>

      <.modal
        :if={@game.player1_win}
        id="player2-loser-modal"
        show
        backdrop="dynamic"
        on_cancel={JS.patch(~p"/jotto/player")}
        heading={gettext("You Lost")}
      >
        <div class="flex flex-col items-center">
          <div class="mt-2 text-center font-mono text-lg">
            <%= if @game.game_over do %>
              {gettext("You ran out of guesses and your opponent got to the target score first :(")}
            <% else %>
              {gettext("You ran out of guesses :(")}
            <% end %>
          </div>
          <div class="mt-2 text-center font-mono text-lg">
            {gettext("Your score: ")}{@game.score1}
          </div>
          <div class="mt-4 w-full max-w-xs">
            <canvas
              id="score-chart"
              phx-hook="Chart"
              data-config={Jason.encode!(score_chart_config(@game.score2, @game.score1))}
              class="w-full h-48"
            />
          </div>
          <div class="mt-4">
            <%= if @game.game_over do %>
              <.button phx-click="play_again" color="purple">
                {gettext("Play Again")}
              </.button>
            <% else %>
              <.button phx-click="next_round" color="purple">
                {gettext("Next Round")}
              </.button>
            <% end %>
          </div>
        </div>
      </.modal>

      <div class="flex justify-center">
        <div class="text-center">
          <.header size="4xl" class="font-bold">{gettext("JOTTO")}</.header>
        </div>
      </div>

      <%= if @error do %>
        <div class="flex justify-center mt-2 text-red-500 font-semibold">
          {@error}
        </div>
      <% end %>

      <div class="block md:hidden">
        <.live_component
          module={AppWeb.Components.Live.Tabs}
          id="player2-tabs-component"
          tabs={[gettext("Your Guesses"), gettext("Opponent's Guesses")]}
          tab_contents={[player2_your_guesses_tab(assigns), player2_opponent_guesses_tab(assigns)]}
        />
      </div>

      <div class="hidden md:flex justify-evenly m-4">
        {player2_your_guesses_tab(assigns)}
        {player2_opponent_guesses_tab(assigns)}
      </div>

      <%!-- <.drawer>
        <.live_component
          module={AppWeb.Components.Live.Chat}
          id="chat-component"
          game_id={@game.id}
          username={@username_value}
        />
      </.drawer> --%>

      <div class="mt-4">
        <.header size="lg" class="font-semibold">{gettext("Eliminating Alphabet")}</.header>
        <div class="flex flex-wrap justify-between mt-4">
          <%= for codepoint <- ?A..?Z do %>
            <% letter = <<codepoint::utf8>> %>
            <.live_component
              module={AppWeb.Components.Live.LetterToggle}
              id={"letter#{letter}-toggle"}
              letter={letter}
              reset_key={@reset_key}
            />
          <% end %>
        </div>
      </div>
    </div>
    """
  end

  defp player1_your_guesses_tab(assigns) do
    ~H"""
    <div>
      <.header size="lg" class="font-semibold">{gettext("Opponent's Secret Jotto Letters")}</.header>
      <input
        type="text"
        class="border bg-white dark:bg-gray-800 p-2 mb-4 w-full"
        placeholder={gettext("Enter letters")}
      />
      <table class="w-full border-collapse border border-gray-700 dark:border-gray-300 text-center">
        <thead>
          <tr class="bg-gray-100 dark:bg-gray-700">
            <th class="border p-2">{gettext("Score")}</th>
            <th class="border p-2">{gettext("Your Test Word")}</th>
            <th class="border p-2">{gettext("No. of Jots")}</th>
          </tr>
        </thead>
        <tbody>
          <%= for index <- 0..17 do %>
            <tr class="odd:bg-gray-50 dark:odd:bg-gray-800">
              <td class="border p-2">
                {100 - index * 5}
              </td>
              <td class="border p-2">
                <%= if index < length(@game.player1_guesses) do %>
                  <div class="flex justify-center gap-1">
                    <%= for {letter, i} <- Enum.with_index(Enum.at(@game.player1_guesses, index).word) do %>
                      <.live_component
                        module={AppWeb.Components.Live.LetterToggle}
                        id={"guess-#{index}-#{i}-#{System.unique_integer([:positive])}"}
                        letter={letter}
                        reset_key={0}
                      />
                    <% end %>
                  </div>
                <% else %>
                  <%= if index == length(@game.player1_guesses) && @game.secret2 !== nil && @game.turn == 1 do %>
                    <form id={"jotto1-guess-#{index}"} phx-submit="add_guess" phx-hook="JottoInput">
                      <div class="flex justify-center gap-1">
                        <%= for _i <- 0..4 do %>
                          <input
                            type="text"
                            name="letters[]"
                            maxlength="1"
                            required
                            class="w-10 h-10 text-center border border-gray-400 dark:border-gray-500 rounded bg-white dark:bg-gray-700 text-black dark:text-white focus:outline-none focus:ring-2 focus:ring-blue-400"
                          />
                        <% end %>
                      </div>
                      <input type="hidden" name="score" value={100 - index * 5} />
                    </form>
                  <% else %>
                    <%= if index == length(@game.player1_guesses) && @game.turn != 1 do %>
                      {gettext("Opponent is Guessing...")}
                    <% else %>
                      &nbsp;
                    <% end %>
                  <% end %>
                <% end %>
              </td>
              <td class="border p-2">
                <%= if index < length(@game.player1_guesses) do %>
                  {Enum.at(@game.player1_guesses, index).jots}
                <% else %>
                  &nbsp;
                <% end %>
              </td>
            </tr>
          <% end %>
        </tbody>
      </table>
    </div>
    """
  end

  defp player1_opponent_guesses_tab(assigns) do
    ~H"""
    <div>
      <.header>{gettext("Your Secret Jotto Word")}</.header>
      <input
        type="text"
        class="border bg-white dark:bg-gray-800 p-2 mb-4 w-full"
        placeholder={assigns.game.secret1}
        disabled
      />
      <table class="w-full border-collapse border border-gray-300 text-center">
        <thead>
          <tr class="bg-gray-100 dark:bg-gray-700">
            <th class="border p-2">{gettext("Score")}</th>
            <th class="border p-2">{gettext("Opponent's Test Word")}</th>
            <th class="border p-2">{gettext("No. of Jots")}</th>
          </tr>
        </thead>
        <tbody>
          <%= for index <- 0..17 do %>
            <tr class="odd:bg-gray-50 dark:odd:bg-gray-800">
              <td class="border p-2">
                {100 - index * 5}
              </td>
              <td class="border p-2">
                <%= if index < length(@game.player2_guesses) do %>
                  <div class="flex justify-center gap-1">
                    <%= for {letter, i} <- Enum.with_index(Enum.at(@game.player2_guesses, index).word) do %>
                      <.live_component
                        module={AppWeb.Components.Live.LetterToggle}
                        id={"guess-#{index}-#{i}-#{System.unique_integer([:positive])}"}
                        letter={letter}
                        reset_key={0}
                      />
                    <% end %>
                  </div>
                <% else %>
                  &nbsp;
                <% end %>
              </td>
              <td class="border p-2">
                <%= if index < length(@game.player2_guesses) do %>
                  {Enum.at(@game.player2_guesses, index).jots}
                <% else %>
                  &nbsp;
                <% end %>
              </td>
            </tr>
          <% end %>
        </tbody>
      </table>
    </div>
    """
  end

  defp player2_your_guesses_tab(assigns) do
    ~H"""
    <div>
      <.header size="lg" class="font-semibold">{gettext("Opponent's Secret Jotto Letters")}</.header>
      <input
        type="text"
        class="border bg-white dark:bg-gray-800 p-2 mb-4 w-full"
        placeholder={gettext("Enter letters")}
      />
      <table class="w-full border-collapse border border-gray-700 dark:border-gray-300 text-center">
        <thead>
          <tr class="bg-gray-100 dark:bg-gray-700">
            <th class="border p-2">{gettext("Score")}</th>
            <th class="border p-2">{gettext("Your Test Word")}</th>
            <th class="border p-2">{gettext("No. of Jots")}</th>
          </tr>
        </thead>
        <tbody>
          <%= for index <- 0..17 do %>
            <tr class="odd:bg-gray-50 dark:odd:bg-gray-800">
              <td class="border p-2">
                {100 - index * 5}
              </td>
              <td class="border p-2">
                <%= if index < length(@game.player2_guesses) do %>
                    <div class="flex justify-center gap-1">
                      <%= for {letter, i} <- Enum.with_index(Enum.at(@game.player2_guesses, index).word) do %>
                        <.live_component
                          module={AppWeb.Components.Live.LetterToggle}
                          id={"guess-#{index}-#{i}-#{System.unique_integer([:positive])}"}
                          letter={letter}
                          reset_key={0}
                        />
                      <% end %>
                    </div>
                <% else %>
                  <%= if index == length(@game.player2_guesses) && @game.turn == 2 do %>
                    <form id="jotto-guess" phx-submit="add_guess" phx-hook="JottoInput">
                      <div class="flex justify-center gap-1">
                        <%= for _i <- 0..4 do %>
                          <input
                            type="text"
                            name="letters[]"
                            maxlength="1"
                            required
                            class="w-10 h-10 text-center border border-gray-400 dark:border-gray-500 rounded bg-white dark:bg-gray-700 text-black dark:text-white focus:outline-none focus:ring-2 focus:ring-blue-400"
                          />
                        <% end %>
                      </div>
                      <input type="hidden" name="score" value={100 - index * 5} />
                      <%!-- <input type="hidden" name="jots" value={Enum.at(@guesses, index - 1).jots || 0} /> --%>
                    </form>
                  <% else %>
                    <%= if index == length(@game.player2_guesses) && @game.turn != 2 do %>
                    {gettext("Opponent is Guessing...")}
                    <% else %>
                    &nbsp;
                    <% end %>
                  <% end %>
                <% end %>
              </td>
              <td class="border p-2">
                <%= if index < length(@game.player2_guesses) do %>
                  {Enum.at(@game.player2_guesses, index).jots}
                <% else %>
                  &nbsp;
                <% end %>
              </td>
            </tr>
          <% end %>
        </tbody>
      </table>
    </div>
    """
  end

  defp player2_opponent_guesses_tab(assigns) do
    ~H"""
    <div>
      <.header>{gettext("Your Secret Jotto Word")}</.header>
      <input
        type="text"
        class="border bg-white dark:bg-gray-800 p-2 mb-4 w-full"
        placeholder={assigns.game.secret2}
        disabled
      />
      <table class="w-full border-collapse border border-gray-300 text-center">
        <thead>
          <tr class="bg-gray-100 dark:bg-gray-700">
            <th class="border p-2">{gettext("Score")}</th>
            <th class="border p-2">{gettext("Opponent's Test Word")}</th>
            <th class="border p-2">{gettext("No. of Jots")}</th>
          </tr>
        </thead>
        <tbody>
          <%= for index <- 0..17 do %>
            <tr class="odd:bg-gray-50 dark:odd:bg-gray-800">
              <td class="border p-2">
                {100 - index * 5}
              </td>
              <td class="border p-2">
                <%= if index < length(@game.player1_guesses) do %>
                  <div class="flex justify-center gap-1">
                    <%= for {letter, i} <- Enum.with_index(Enum.at(@game.player1_guesses, index).word) do %>
                      <.live_component
                        module={AppWeb.Components.Live.LetterToggle}
                        id={"guess-#{index}-#{i}-#{System.unique_integer([:positive])}"}
                        letter={letter}
                        reset_key={0}
                      />
                    <% end %>
                  </div>
                <% else %>
                  &nbsp;
                <% end %>
              </td>
              <td class="border p-2">
                <%= if index < length(@game.player1_guesses) do %>
                  {Enum.at(@game.player1_guesses, index).jots}
                <% else %>
                  &nbsp;
                <% end %>
              </td>
            </tr>
          <% end %>
        </tbody>
      </table>
    </div>
    """
  end

  @impl true
  def handle_event(
        "setup_game",
        %{"message" => %{"secret_word" => secret_word}},
        socket
      ) do
    if !App.ETS.valid_word?(secret_word) do
      {:noreply, assign(socket, error: "Secret word is not in the word list.")}
    else
      game = socket.assigns.game

      IO.inspect(game, label: "Game before update")
      IO.inspect(secret_word, label: "Secret word")
      IO.inspect(game.player1, label: "Player 1 ID")
      IO.inspect(game.player2, label: "Player 2 ID")
      IO.inspect(socket.assigns.player_id, label: "Socket Player ID")

      # Capitalize the secret word
      secret_word = String.upcase(secret_word)

      updated_game =
        if game.player1 == socket.assigns.player_id do
          ETS.update_secret1(game, %{secret1: secret_word})
        else
          ETS.update_secret2(game, %{secret2: secret_word})
        end

      # Broadcast the updated game state to all subscribers
      Phoenix.PubSub.broadcast(App.PubSub, "game:#{game.id}", updated_game)

      {:noreply, assign(socket, game: updated_game, error: nil)}
    end
  end

  def handle_event("add_guess", %{"word" => word, "score" => score}, socket) do
    letters = String.graphemes(word)

    handle_event("add_guess", %{"letters" => letters, "score" => score}, socket)
  end

  def handle_event("add_guess", %{"letters" => letters, "score" => score}, socket) do
    word = Enum.join(letters)

    game = socket.assigns.game

    if App.ETS.valid_word?(word) do
      if socket.assigns.player_id == socket.assigns.game.player2 do
        secret_word = socket.assigns.game.secret1
        jots = App.Jotto.JottoLogic.calculate_jots(word, secret_word)

        guess = %{
          word: letters,
          score: score,
          jots: jots
        }

        player2_guesses = game.player2_guesses ++ [guess]

        base_score = game.score2 + jots
        game_won = word == secret_word

        player2_win = game_won

        IO.inspect(player2_win, label: "Player 2 Win")

        final_score =
          if game_won do
            base_score + String.to_integer(score) - 5
          else
            base_score
          end

        game_lost = length(socket.assigns.game.player2_guesses) + 1 >= 18

        round_over = game_won || game_lost
        score2 = final_score
        score1 = game.score1
        player1_guesses = game.player1_guesses
        player1_win = game.player1_win

        IO.inspect(round_over, label: "Round Over")

        game_over =
          if round_over && game.score2 >= game.target_score do
            true
          else
            false
          end

        IO.inspect(game_over, label: "Game Over")

        updated_game =
          ETS.update_game(game, %{
            player1_guesses: player1_guesses,
            player2_guesses: player2_guesses,
            score1: score1,
            score2: score2,
            round_over: round_over,
            game_over: game_over,
            player1_win: player1_win,
            player2_win: player2_win,
            turn: 1
          })

        Phoenix.PubSub.broadcast(App.PubSub, "game:#{game.id}", updated_game)
        {:noreply, assign(socket, game: updated_game, error: nil)}
      else
        secret_word = socket.assigns.game.secret2
        jots = App.Jotto.JottoLogic.calculate_jots(word, secret_word)

        guess = %{
          word: letters,
          score: score,
          jots: jots
        }

        player1_guesses = game.player1_guesses ++ [guess]

        base_score = game.score1 + jots
        game_won = word == secret_word

        player1_win = game_won

        final_score =
          if game_won do
            base_score + String.to_integer(score) - 5
          else
            base_score
          end

        game_lost = length(socket.assigns.game.player2_guesses) + 1 >= 18

        round_over = game_won || game_lost
        score1 = final_score
        score2 = game.score2
        player2_guesses = game.player2_guesses
        player2_win = game.player2_win

        IO.inspect(round_over, label: "Round Over")

        game_over =
          if round_over && score1 >= game.target_score do
            true
          else
            false
          end

        IO.inspect(game_over, label: "Game Over")

        updated_game =
          ETS.update_game(game, %{
            player1_guesses: player1_guesses,
            player2_guesses: player2_guesses,
            score1: score1,
            score2: score2,
            round_over: round_over,
            game_over: game_over,
            player1_win: player1_win,
            player2_win: player2_win,
            turn: 2
          })

        Phoenix.PubSub.broadcast(App.PubSub, "game:#{game.id}", updated_game)
        {:noreply, assign(socket, game: updated_game, error: nil)}
      end

      {:noreply, socket}
    else
      {:noreply,
       assign(socket,
         error: gettext("Invalid guess: ") <> word <> gettext(" is not in the word list.")
       )}
    end
  end

  def handle_event("update_alphabet", %{"alphabet" => alphabet}, socket) do
    {:noreply, assign(socket, eliminating_alphabet: alphabet)}
  end

  def handle_event("save_settings", %{"target_score" => score}, socket) do
    game = socket.assigns.game

    updated_game = App.ETS.update_target_score(game, %{"target_score" => score})

    Phoenix.PubSub.broadcast(App.PubSub, "game:#{game.id}", updated_game)

    {:noreply,
     socket
     |> put_flash(:info, "Settings updated")
     |> assign(:game, updated_game)
     |> push_patch(to: ~p"/jotto/player/#{updated_game.id}?player_id=#{socket.assigns.player_id}")}
  end

  def handle_event("next_round", _params, socket) do
    reset_key = System.unique_integer([:positive])

    updated_game1 = ETS.update_secret1(socket.assigns.game, %{secret1: nil})

    updated_game2 = ETS.update_secret2(updated_game1, %{secret2: nil})

    updated_game =
      ETS.update_game(updated_game2, %{
        player1_guesses: [],
        player2_guesses: [],
        score1: updated_game2.score1,
        score2: updated_game2.score2,
        round_over: false,
        game_over: false,
        player1_win: false,
        player2_win: false,
        turn: 1
      })

    Phoenix.PubSub.broadcast(App.PubSub, "game:#{updated_game.id}", updated_game)

    {:noreply,
     assign(socket,
       reset_key: reset_key,
       game: updated_game
     )}
  end

  def handle_event("play_again", _params, socket) do
    reset_key = System.unique_integer([:positive])

    updated_game1 = ETS.update_secret1(socket.assigns.game, %{secret1: nil})

    updated_game2 = ETS.update_secret2(updated_game1, %{secret2: nil})

    updated_game =
      ETS.update_game(updated_game2, %{
        player1_guesses: [],
        player2_guesses: [],
        score1: 0,
        score2: 0,
        round_over: false,
        game_over: false,
        player1_win: false,
        player2_win: false,
        turn: 1
      })

    Phoenix.PubSub.broadcast(App.PubSub, "game:#{updated_game.id}", updated_game)

    {:noreply,
     assign(socket,
       reset_key: reset_key,
       game: updated_game
     )}
  end

  def handle_event(event, params, socket) do
    AppWeb.LiveHelper.handle_event(event, params, socket)
  end

  @impl true
  def handle_params(params, _uri, socket) do
    case socket.assigns.live_action do
      :new ->
        game = ETS.create_jotto_game()
        Phoenix.PubSub.subscribe(App.PubSub, "game:#{game.id}")

        {:noreply, push_patch(socket, to: ~p"/jotto/player/#{game.id}?player_id=#{game.player1}")}

      :play ->
        IO.inspect(params, label: "Received params in :play")

        case ETS.get_game(:jotto_mult, Map.get(params, "game_id")) do
          nil ->
            IO.inspect("Game not found, redirecting to home page")
            {:noreply, redirect(socket, to: ~p"/")}

          game ->
            Phoenix.PubSub.subscribe(App.PubSub, "game:#{game.id}")
            IO.inspect(game, label: "Fetched game from ETS")
            player_id = Map.get(params, "player_id") |> maybe_to_integer()
            # socket = assign(socket, :player_id, player_id)
            IO.inspect(player_id, label: "Player ID")

            if is_nil(player_id) && is_nil(game.player2) do
              IO.puts("No player ID and player2 is nil, joining game")
              game = ETS.join_game(game)
              IO.inspect(game, label: "Game after joining")

              Phoenix.PubSub.broadcast(App.PubSub, "game:#{game.id}", game)
              IO.inspect("Broadcasted game update")

              {:noreply,
               push_patch(socket,
                 to: ~p"/jotto/player/#{game.id}?player_id=#{game.player2}"
               )}
            else
              IO.inspect("Subscribing to game updates")
              Phoenix.PubSub.subscribe(App.PubSub, "game:#{game.id}")

              {:noreply,
               socket
               |> assign(:game, game)
               |> assign(:player_id, player_id)}
            end
        end

      _ ->
        {:noreply, socket}
    end
  end

  @impl true
  def handle_info(%App.Jotto.JottoMult{} = game, socket) do
    IO.inspect(game, label: "Received game update via PubSub")
    {:noreply, assign(socket, game: game)}
  end

  def handle_info(%{game: _game} = game, socket) do
    IO.inspect(game, label: "Received game update via PubSub")
    {:noreply, assign(socket, game: game)}
  end

  def handle_info(message, socket) do
    AppWeb.LiveHelper.handle_info(message, socket)
  end

  defp score_chart_config(your_score, opponent_score) do
    %{
      type: "bar",
      data: %{
        labels: [gettext("You"), gettext("Opponent")],
        datasets: [
          %{
            label: gettext("Scores"),
            data: [your_score, opponent_score],
            backgroundColor: ["#8b5cf6", "#8b5cf6"]
          }
        ]
      },
      options: %{
        responsive: true,
        scales: %{
          y: %{
            beginAtZero: true,
            ticks: %{
              precision: 0,
              stepSize: 1,
              color: "#808080"
            }
          },
          x: %{
            ticks: %{
              autoSkip: false,
              color: "#808080"
            }
          }
        },
        plugins: %{
          legend: %{display: false}
        }
      }
    }
  end

  defp maybe_to_integer(nil), do: nil
  defp maybe_to_integer(value), do: String.to_integer(value)
end
