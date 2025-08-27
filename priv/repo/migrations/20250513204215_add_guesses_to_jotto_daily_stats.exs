defmodule App.Repo.Migrations.AddGuessesToJottoDailyStats do
  use Ecto.Migration

  def change do
    alter table(:jotto_daily_stats) do
      add :guesses, {:array, :map}, default: []
    end
  end
end
