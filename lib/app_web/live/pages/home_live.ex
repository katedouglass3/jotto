defmodule AppWeb.Live.Pages.HomePage do
  use AppWeb, :live_component
  alias App.Account

  @impl true
  def render(assigns) do
    ~H"""
    <div class="my-8 mx-auto max-w-lg">
      <.card class="shadow-lg rounded-lg p-6 bg-white">
        <div class="mx-auto my-auto max-w-sm space-y-8">
          <div class="flex items-center justify-end space-x-3">
            <.button
              type="button"
              icon="help"
              color="none"
              size="none"
              patch={~p"/jotto/helpsolo"}
              aria-label="Learn how to play Jotto"
            >
            </.button>
            <.modal
              :if={@live_action == :helpsolo}
              id="help-modal"
              show
              backdrop="dynamic"
              on_cancel={JS.patch(~p"/jotto")}
              heading={gettext("How to Play Jotto")}
            >
              <div class="flex justify-center items-center pb-4">
                <.dropdown id="help-topic-select" align="right">
                  <:button class="bg-gray-50 border border-gray-300 text-gray-900 text-sm rounded-lg px-4 py-2 dark:bg-gray-700 dark:border-gray-600 dark:text-white">
                    {case "solo" do
                      "solo" -> "Solo Player"
                      "two-player" -> "Two Player"
                      _ -> "Select Topic"
                    end}
                  </:button>

                  <:item patch={~p"/jotto/helpsolo"}>{gettext("Solo Player")}</:item>
                  <:item patch={~p"/jotto/helptwo"}>{gettext("Two Player")}</:item>
                </.dropdown>
              </div>
              <div class="p-4 space-y-4 text-gray-500 dark:text-gray-400">
                <section>
                  <.header size="lg" class="font-semibold">
                    {gettext("Solo Player (Daily & Practice)")}
                  </.header>
                  <.paragraph>
                    {gettext(
                      "In Jotto, you'll be guessing a secret 5-letter word. After each guess, you'll receive a score indicating how many letters in your guess match the secret word, regardless of their position."
                    )}
                  </.paragraph>
                  <ol class="list-decimal list-inside text-gray-900 dark:text-gray-100">
                    <li>
                      <strong>{gettext("Guess a 5-letter word.")}</strong>
                      <span class="text-gray-500 dark:text-gray-400">
                        {gettext("Type in your guess and submit it.")}
                      </span>
                    </li>
                    <li>
                      <strong>{gettext("Analyze the score.")}</strong>
                      <span class="text-gray-500 dark:text-gray-400">
                        {gettext(
                          "The score will tell you how many letters you have correct. For example, a score of 3 means 3 of your letters are in the secret word, but not necessarily in the correct positions."
                        )}
                      </span>
                    </li>
                    <li>
                      <strong>{gettext("Refine your guesses.")}</strong>
                      <span class="text-gray-500 dark:text-gray-400">
                        {gettext(
                          "Use the score information to make better guesses. Try to figure out which letters are correct and where they belong."
                        )}
                      </span>
                    </li>
                    <li>
                      <strong>{gettext("Win the game.")}</strong>
                      <span class="text-gray-500 dark:text-gray-400">
                        {gettext(
                          "Guess the correct 5-letter word within the allowed number of tries."
                        )}
                      </span>
                    </li>
                    <li>
                      <strong>{gettext("Daily Jotto:")}</strong>
                      <span class="text-gray-500 dark:text-gray-400">
                        {gettext("One new word per day, compete with other players.")}
                      </span>
                    </li>
                    <li>
                      <strong>{gettext("Practice:")}</strong>
                      <span class="text-gray-500 dark:text-gray-400">
                        {gettext("Play unlimited games, and hone your skills.")}
                      </span>
                    </li>
                  </ol>
                </section>
              </div>
            </.modal>
            <.modal
              :if={@live_action == :helptwo}
              id="help-modal"
              show
              backdrop="dynamic"
              on_cancel={JS.patch(~p"/jotto")}
              heading={gettext("How to Play Jotto")}
            >
              <div class="flex justify-center items-center pb-4">
                <.dropdown id="help-topic-select" align="right">
                  <:button class="bg-gray-50 border border-gray-300 text-gray-900 text-sm rounded-lg px-4 py-2 dark:bg-gray-700 dark:border-gray-600 dark:text-white">
                    {case "two-player" do
                      "solo" -> "Solo Player"
                      "two-player" -> "Two Player"
                      _ -> "Select Topic"
                    end}
                  </:button>

                  <:item patch={~p"/jotto/helpsolo"}>{gettext("Solo Player")}</:item>
                  <:item patch={~p"/jotto/helptwo"}>{gettext("Two Player")}</:item>
                </.dropdown>
              </div>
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
          </div>
          <.card_heading title={gettext("Welcome to Jotto!")} />
          <div class="text-center">
            <.button
              color="pink"
              class="w-full py-2 text-lg font-semibold block"
              navigate={~p"/jotto/daily"}
            >
              {gettext("Daily Jotto")}
            </.button>
          </div>
          <div class="text-center">
            <.button
              color="red"
              class="w-full py-2 text-lg font-semibold block"
              navigate={~p"/jotto/practice"}
            >
              {gettext("Practice")}
            </.button>
          </div>
          <div class="text-center">
            <.button
              color="purple"
              class="w-full py-2 text-lg font-semibold block"
              navigate={~p"/jotto/player"}
            >
              {gettext("Play With Friend")}
            </.button>
          </div>
          <div class="text-center pt-4 border-t border-gray-200">
            <.button
              color="default"
              navigate={~p"/users/log_in?redirect_to=/jotto"}
              class="w-full py-2 text-lg font-semibold block"
            >
              {gettext("Login or Signup")}
            </.button>
          </div>
        </div>
      </.card>
    </div>
    """
  end

  def mount(_params, _session, socket) do
    # Fetch user by ID if you're not assigning the full user earlier
    user = Account.get_user!(socket.assigns.user_id)

    username_value =
      case user do
        nil -> ""
        user -> user.username
      end

    socket =
      socket
      |> assign(username_value: username_value)

    {:ok, socket}
  end

  def handle_params(_params, _uri, socket), do: {:noreply, socket}

  @impl true
  def handle_event(_event, _params, socket), do: {:noreply, socket}
end
