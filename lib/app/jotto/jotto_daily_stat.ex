defmodule App.Jotto.JottoDailyStat do
  use Ecto.Schema
  import Ecto.Changeset

  schema "jotto_daily_stats" do
    field :date, :date
    field :score, :integer
    field :won, :boolean, default: false
    field :guesses, {:array, :map}, default: []

    belongs_to :user, App.Accounts.User

    timestamps()
  end

  def changeset(stat, attrs) do
    stat
    |> cast(attrs, [:date, :score, :won, :user_id, :guesses])
    |> validate_required([:date, :score, :user_id])
    |> unique_constraint([:user_id, :date], name: :unique_user_daily_play)
  end
end
