defmodule App.Jotto.WordValidator do
  @words_path "priv/words.json"
  @external_resource @words_path

  @words File.read!(@words_path)
         |> Jason.decode!()
         |> MapSet.new()

  def valid_word?(guess) do
    MapSet.member?(@words, String.downcase(guess))
  end

  def choose_word do
    @words
    |> Enum.random()
    |> String.upcase()
  end
end
