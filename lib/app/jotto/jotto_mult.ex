defmodule App.Jotto.JottoMult do
  use Ecto.Schema
  import Ecto.Changeset

  embedded_schema do
    field :player1, :integer
    field :player2, :integer
    field :secret1, :string
    field :secret2, :string
    field :player1_guesses, {:array, :map}, default: []
    field :player2_guesses, {:array, :map}, default: []
    field :score1, :integer, default: 0
    field :score2, :integer, default: 0
    field :player1_win, :boolean, default: false
    field :player2_win, :boolean, default: false
    field :round_over, :boolean, default: false
    field :game_over, :boolean, default: false
    field :turn, :integer, default: 1
    field :target_score, :integer, default: 150
  end

  def build_game do
    %App.Jotto.JottoMult{}
    |> cast(%{}, [])
    |> put_change(:id, Ecto.UUID.generate())
    |> put_change(:player1, System.unique_integer([:positive]))
    |> apply_action!(:built)
  end

  def join_game(game) do
    game
    |> cast(%{}, [])
    |> put_change(:player2, System.unique_integer([:positive]))
    |> apply_action!(:joined)
  end

  def update_secret1(game, attrs) do
    game
    |> cast(attrs, ~w(secret1)a)
    |> apply_action!(:updated)
  end

  def update_secret2(game, attrs) do
    game
    |> cast(attrs, ~w(secret2)a)
    |> apply_action!(:updated)
  end

  def update_game(game, attrs) do
    game
    |> cast(attrs, ~w(player1_guesses player2_guesses score1 score2 round_over game_over player1_win player2_win turn)a)
    |> validate_required([:player1_guesses, :player2_guesses, :score1, :score2, :round_over, :game_over, :player1_win, :player2_win, :turn])
    |> apply_action!(:updated)
  end

  def update_target_score(game, attrs) do
    game
    |> cast(attrs, ~w(target_score)a)
    |> validate_required([:target_score])
    |> apply_action!(:updated)
  end

  def new_round(game) do
    game
    |> cast(%{}, [])
    |> put_change(:secret1, nil)
    |> put_change(:secret2, nil)
    |> put_change(:player1_guesses, [])
    |> put_change(:player2_guesses, [])
    |> put_change(:round_over, false)
    |> put_change(:turn, 1)
    |> apply_action!(:new_round)
  end
end
