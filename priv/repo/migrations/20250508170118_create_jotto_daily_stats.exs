defmodule App.Repo.Migrations.CreateJottoDailyStats do
  use Ecto.Migration

  def change do
    create table(:jotto_daily_stats) do
      add :date, :date, null: false
      add :score, :integer, null: false
      add :won, :boolean, default: false
      add :user_id, references(:users, on_delete: :delete_all), null: false

      timestamps()
    end

    create unique_index(:jotto_daily_stats, [:user_id, :date], name: :unique_user_daily_play)

  end
end
