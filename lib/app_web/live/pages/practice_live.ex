defmodule AppWeb.Live.Pages.PracticePage do
  use AppWeb, :live_view

 def mount(_params, _session, socket) do
    {:ok,
     assign(socket,
       guesses: [],
       jots: [],
       error: nil,
       secret_word: App.ETS.random_word(),
       game_lost: false,
       game_won: false,
       score: 0,
       reset_key: 0,
       past_scores: []
     )}
  end

  def render(assigns) do
    ~H"""
    <div class="container mx-auto p-4 text-gray-900 dark:text-gray-100">
      <div class="flex items-center justify-end space-x-3">
        <.button
          type="button"
          icon="stats"
          color="none"
          size="none"
          patch={~p"/jotto/practice/stats"}
          aria-label="Check stats for daily Jotto"
        >
        </.button>
        <.button
          type="button"
          icon="help"
          color="none"
          size="none"
          patch={~p"/jotto/practice/help"}
          aria-label="Learn how to play Jotto"
        >
        </.button>
        <.modal
          :if={@live_action == :practicehelp}
          id="practice-help-modal"
          show
          backdrop="dynamic"
          on_cancel={JS.patch(~p"/jotto/practice")}
          heading={gettext("How to Play Jotto")}
        >
          <div class="p-4 space-y-4 text-gray-500 dark:text-gray-400">
            <section>
              <.header size="lg" class="font-semibold">
                {gettext("Practice Mode")}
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
          :if={@live_action == :practicestats}
          id="stats-modal"
          show
          backdrop="dynamic"
          on_cancel={JS.patch(~p"/jotto/practice")}
          heading={gettext("Stats")}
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
        backdrop="dynamic"
        on_cancel={JS.patch(~p"/jotto/practice")}
        heading={gettext("You win!")}
      >
        <div class="flex flex-col items-center">
          <div class="mt-2 text-center font-mono text-lg">
            {gettext("You guessed the secret word!")}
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
          <div class="mt-4">
            <.button phx-click="play_again" color="purple">
              {gettext("Play Again")}
            </.button>
          </div>
        </div>
      </.modal>

      <.modal
        :if={@game_lost == true}
        id="loser-modal"
        show
        backdrop="dynamic"
        on_cancel={JS.patch(~p"/jotto/practice")}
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
          <div class="mt-4">
            <.button phx-click="play_again" color="purple">
              {gettext("Play Again")}
            </.button>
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
                    {Enum.at(@guesses, index).score}
                  <% else %>
                    {100 - index * 5}
                  <% end %>
                </td>
                <td class="border p-2">
                  <%= if index < length(@guesses) do %>
                    <div class="flex justify-center gap-1">
                      <%= for {letter, i} <- Enum.with_index(Enum.at(@guesses, index).word) do %>
                        <.live_component
                          module={AppWeb.Components.Live.LetterToggle}
                          id={"guess-#{index}-#{i}"}
                          letter={letter}
                          reset_key={0}
                        />
                      <% end %>
                    </div>
                  <% else %>
                    <%= if index == length(@guesses) do %>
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
                    {Enum.at(@guesses, index).jots}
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
        word: letters,
        score: score,
        jots: jots
      }

      base_score = socket.assigns.score + jots
      game_won = word == secret_word

      final_score =
        if game_won do
          base_score + String.to_integer(score) - 5
        else
          base_score
        end

      game_lost = length(socket.assigns.guesses) + 1 >= 18

      # Update past_scores only if game ends
      socket =
        if game_lost || game_won do
          update(socket, :past_scores, fn scores -> scores ++ [final_score] end)
        else
          socket
        end

      {:noreply,
       assign(socket,
         guesses: socket.assigns.guesses ++ [guess],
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

  def handle_event("play_again", _params, socket) do
    reset_key = System.unique_integer([:positive])

    {:noreply,
     assign(socket,
       guesses: [],
       jots: [],
       error: nil,
       secret_word: App.ETS.random_word(),
       game_lost: false,
       game_won: false,
       score: 0,
       reset_key: reset_key
     )}
  end

  def handle_info(:clear_reset_flag, socket) do
    {:noreply, assign(socket, reset: false)}
  end

  def handle_params(_params, _uri, socket), do: {:noreply, socket}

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
