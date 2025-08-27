defmodule App.DailyJottoStats do
  @moduledoc """
  The Itedaily jotto stats context.
  """

  import Ecto.Query, warn: false

  def get_today_stat(user_id) do
    today = Date.utc_today()

    App.Repo.get_by(App.Jotto.JottoDailyStat, user_id: user_id, date: today)
    |> tap(fn result ->
      IO.inspect(result, label: "Today's stat for user #{user_id}")
    end)
  end

  def maybe_create_stat(user_id) do
    today = Date.utc_today()

    case get_today_stat(user_id) do
      nil ->
        %App.Jotto.JottoDailyStat{}
        |> App.Jotto.JottoDailyStat.changeset(%{user_id: user_id, date: today, score: 0, guesses: []})
        |> App.Repo.insert()
      stat ->
        {:ok, stat}
    end
  end

  def update_stat(user_id, attrs) do
    today = Date.utc_today()

    case get_today_stat(user_id) do
      nil ->
        %App.Jotto.JottoDailyStat{}
        |> App.Jotto.JottoDailyStat.changeset(Map.merge(attrs, %{user_id: user_id, date: today}))
        |> App.Repo.insert()

      stat ->
        App.Jotto.JottoDailyStat.changeset(stat, attrs)
        |> App.Repo.update()
    end
  end

  def add_guess(user_id, guess) do
    # First ensure the stat exists
    {:ok, stat} = maybe_create_stat(user_id)

    # Add the new guess to the existing guesses
    current_guesses = stat.guesses || []
    updated_guesses = current_guesses ++ [guess]

    # Update the stat with the new guesses
    App.Jotto.JottoDailyStat.changeset(stat, %{guesses: updated_guesses})
    |> App.Repo.update()
  end

  def get_past_scores(user_id) do
    App.Jotto.JottoDailyStat
    |> where([s], s.user_id == ^user_id and not is_nil(s.score))
    |> select([s], s.score)
    |> App.Repo.all()
  end
end
