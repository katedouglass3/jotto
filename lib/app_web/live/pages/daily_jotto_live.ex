defmodule AppWeb.Live.Pages.DailyJottoPage do
  use AppWeb, :live_view

  alias App.Account
  alias App.DailyJottoStats

  def mount(_params, _session, socket) do
    user = Account.get_user!(socket.assigns.user_id)
    today_stat = DailyJottoStats.get_today_stat(user.id)
    secret_word = get_daily_word()

    # Load saved stats or initialize defaults
    {saved_guesses, current_score, game_won, game_lost} = case today_stat do
      nil ->
        {[], 0, false, false}
      stat ->
        guesses = stat.guesses || []
        # Check if last guess matched the secret word
        won = stat.won || false
        lost = length(guesses) >= 18 && !won
        {guesses, stat.score || 0, won, lost}
    end

    past_scores = DailyJottoStats.get_past_scores(user.id)

    # Check if user can play today (only if they haven't won or lost yet)
    already_played = game_won || game_lost

    {:ok,
     socket
     |> assign(
       already_played: already_played,
       guesses: saved_guesses,
       jots: [],
       error: nil,
       timezone: "Etc/UTC",
       secret_word: secret_word,
       game_lost: game_lost,
       game_won: game_won,
       score: current_score,
       reset_key: 0,
       past_scores: past_scores,
       current_user: user
     )}
  end

  def render(assigns) do
    ~H"""
    <div class="container mx-auto p-4 text-gray-900 dark:text-gray-100">
    <%!-- <div id="timezone-hook" phx-hook="TimeZone"></div> --%>
    <div class="flex items-center justify-end space-x-3">
        <.button
          type="button"
          icon="stats"
          color="none"
          size="none"
          patch={~p"/jotto/daily/stats"}
          aria-label="Check stats for daily Jotto"
        >
        </.button>
        <.button
          type="button"
          icon="help"
          color="none"
          size="none"
          patch={~p"/jotto/daily/help"}
          aria-label="Learn how to play Jotto"
        >
        </.button>
        <.modal
          :if={@live_action == :dailyhelp}
          id="daily-help-modal"
          show
          backdrop="dynamic"
          on_cancel={JS.patch(~p"/jotto/daily")}
          heading={gettext("How to Play Jotto")}
        >
          <div class="p-4 space-y-4 text-gray-500 dark:text-gray-400">
            <section>
              <.header size="lg" class="font-semibold">
                {gettext("Daily Jotto")}
              </.header>
              <.paragraph>
                {gettext(
                  "In the Daily Jotto, you'll be guessing a secret 5-letter word. After each guess, you'll receive the number of jots indicating how many letters in your guess match the secret word, regardless of their position."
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
                  <strong>{gettext("Return Tomorrow.")}</strong>
                  <span class="text-gray-500 dark:text-gray-400">
                    {gettext("One new word per day. The word resets at midnight UTC.")}
                  </span>
                </li>
              </ol>
            </section>
          </div>
        </.modal>
        <.modal
          :if={@live_action == :dailystats}
          id="daily-stats-modal"
          show
          backdrop="dynamic"
          on_cancel={JS.patch(~p"/jotto/daily")}
          heading={gettext("Daily Stats")}
        >
            <div class="flex justify-center items-center mt-4 w-full max-w-xs mx-auto">
            <canvas
              id="score-chart"
              phx-hook="Chart"
              data-config={Jason.encode!(score_chart_config(@past_scores))}
              class="w-full h-48"
            />
            </div>
        </.modal>
      </div>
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

      <.modal
        :if={@game_won == true}
        id="winner-modal"
        show
        backdrop="static"
        on_cancel={JS.patch(~p"/jotto/daily")}
        heading={gettext("You win!")}
      >
        <div class="flex flex-col items-center">
          <div class="mt-2 text-center font-mono text-lg">
            {gettext("You guessed the secret word!")}
          </div>
          <div class="mt-2 text-center font-mono text-lg">
            <%= gettext("Secret word: ") %><%= @secret_word %>
          </div>
          <div class="mt-2 text-center font-mono text-lg">
          <%= gettext("Your score: ") %><%= @score %>
          </div>
          <div class="mt-4 w-full max-w-xs">
            <canvas
              id="score-chart"
              phx-hook="Chart"
              data-config={Jason.encode!(score_chart_config(@past_scores))}
              class="w-full h-48"
            />
          </div>
        </div>
      </.modal>

      <.modal
        :if={@game_lost == true}
        id="loser-modal"
        show
        backdrop="static"
        on_cancel={JS.patch(~p"/jotto/daily")}
        heading={gettext("You Lost")}
      >
        <div class="flex flex-col items-center">
          <.header size="lg" class="font-semibold">{gettext("You ran out of guesses :(")}</.header>
          <div class="mt-2 text-center font-mono text-lg">
            <%= gettext("The secret word was: ") %><%= @secret_word %>
          </div>
          <div class="mt-2 text-center font-mono text-lg">
            <%= gettext("Your score: ") %><%= @score %>
          </div>
          <div class="mt-4 w-full max-w-xs">
            <canvas
              id="score-chart"
              phx-hook="Chart"
              data-config={Jason.encode!(score_chart_config(@past_scores))}
              class="w-full h-48"
            />
          </div>
        </div>
      </.modal>

      <%!-- <div class="mt-2 text-center font-mono text-lg">
        {@secret_word}
      </div> --%>

      <div class="max-w-2xl mx-auto mt-4">
        <table class="w-full border-collapse border border-gray-700 dark:border-gray-300 text-center">
          <thead>
            <tr class="bg-gray-100 dark:bg-gray-700">
              <th class="border p-2">{gettext("Score")}</th>
              <th class="border p-2">{gettext("Test Word")}</th>
              <th class="border p-2">{gettext("No. of Jots")}</th>
            </tr>
          </thead>
          <tbody>
            <%= for index <- 0..17 do %>
              <tr class="odd:bg-gray-50 dark:odd:bg-gray-800">
                <td class="border p-2">
                  <%= if index < length(@guesses) do %>
                    {Enum.at(@guesses, index)["score"]}
                  <% else %>
                    {100 - index * 5}
                  <% end %>
                </td>
                <td class="border p-2">
                  <%= if index < length(@guesses) do %>
                    <div class="flex justify-center gap-1">
                      <%= for {letter, i} <- Enum.with_index(Enum.at(@guesses, index)["word"]) do %>
                        <.live_component
                          module={AppWeb.Components.Live.LetterToggle}
                          id={"guess-#{index}-#{i}"}
                          letter={letter}
                          reset_key={0}
                        />
                      <% end %>
                    </div>
                  <% else %>
                    <%= if index == length(@guesses) and not (@game_won or @game_lost) do %>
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
                      &nbsp;
                    <% end %>
                  <% end %>
                </td>
                <td class="border p-2">
                  <%= if index < length(@guesses) do %>
                    {Enum.at(@guesses, index)["jots"]}
                  <% else %>
                    &nbsp;
                  <% end %>
                </td>
              </tr>
            <% end %>
          </tbody>
        </table>
      </div>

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

  def handle_event("add_guess", _params, %{assigns: %{game_won: true}} = socket) do
    {:noreply, assign(socket, error: gettext("You've already won today's game. Come back tomorrow!"))}
  end

  def handle_event("add_guess", _params, %{assigns: %{game_lost: true}} = socket) do
    {:noreply, assign(socket, error: gettext("You've already lost today's game. Come back tomorrow!"))}
  end

  def handle_event("add_guess", %{"word" => word, "score" => score}, socket) do
    letters = String.graphemes(word)

    handle_event("add_guess", %{"letters" => letters, "score" => score}, socket)
  end

  def handle_event("add_guess", %{"letters" => letters, "score" => score}, socket) do
    word = Enum.join(letters)

    if App.ETS.valid_word?(word) do
      secret_word = socket.assigns.secret_word
      jots = App.Jotto.JottoLogic.calculate_jots(word, secret_word)

      guess = %{
        "word" => letters,
        "score" => score,
        "jots" => jots
      }

      # First update the socket with the new guess
      updated_guesses = socket.assigns.guesses ++ [guess]

      base_score = socket.assigns.score + jots
      game_won = word == secret_word

      final_score =
        if game_won do
          base_score + String.to_integer(score) - 5
        else
          base_score
        end

      game_lost = length(updated_guesses) >= 18

      # Save the guess to the database
      {:ok, _updated_stat} = DailyJottoStats.add_guess(socket.assigns.current_user.id, guess)

      # Then update the game status in the database if needed
      socket =
        if game_lost || game_won do
          case DailyJottoStats.update_stat(socket.assigns.current_user.id, %{
                 score: final_score,
                 won: game_won
               }) do
            {:ok, _stat} ->
              # Fetch updated scores for the chart
              updated_scores = DailyJottoStats.get_past_scores(socket.assigns.current_user.id)
              assign(socket, past_scores: updated_scores)

            {:error, _} ->
              assign(socket, error: gettext("Could not save your game result."))
          end
        else
          socket
        end

      {:noreply,
       assign(socket,
         guesses: updated_guesses,
         error: nil,
         game_won: game_won,
         game_lost: game_lost,
         score: final_score
       )}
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

  def handle_info(:clear_reset_flag, socket) do
    {:noreply, assign(socket, reset: false)}
  end

  def handle_params(_params, _uri, socket), do: {:noreply, socket}

  def get_daily_word do
    :crypto.hash(:sha256, Date.to_iso8601(Date.utc_today()))
    |> Base.encode16()
    |> String.slice(0, 5) # use as seed/key
    |> then(&App.ETS.seeded_word/1)
  end

  defp score_chart_config(scores) do
    %{
      type: "bar",
      data: %{
        labels: ["95+", "85–94", "75–84", "65–74", "55–64", "45–54", "<45"],
        datasets: [
          %{
            label: gettext("Number of Games"),
            data: bucket_scores(scores),
            backgroundColor: "#4f46e5"
          }
        ]
      },
      options: %{
        indexAxis: "y",
        responsive: true,
        scales: %{
          x: %{
            beginAtZero: true,
            ticks: %{
              precision: 0,
              stepSize: 1,
              color: "#808080"
            }
          },
          y: %{
            ticks: %{
              autoSkip: false, # Ensures all bucket labels on the y-axis are shown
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

  defp bucket_scores(scores) do
    Enum.reduce(scores, [0, 0, 0, 0, 0, 0, 0], fn score, acc ->
      index =
        cond do
          score >= 95 -> 0
          score >= 85 -> 1
          score >= 75 -> 2
          score >= 65 -> 3
          score >= 55 -> 4
          score >= 45 -> 5
          true -> 6
        end

      List.update_at(acc, index, &(&1 + 1))
    end)
  end
end
