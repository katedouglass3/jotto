defmodule App.Jotto.ChooseWord do
  @words_path "priv/words.json"
  @external_resource @words_path

  @words File.read!(@words_path)
         |> Jason.decode!()
         |> MapSet.new()

  def choose_word do
    @words
    |> Enum.random()
    |> String.upcase()
  end

  def choose_word(seed) do
    seed
    |> :erlang.phash2(MapSet.size(@words)) # use seed to index into the set
    |> pick_word_by_index()
    |> String.upcase()
  end

  defp pick_word_by_index(index) do
    @words
    |> Enum.sort()        # make the order stable
    |> Enum.at(index)
  end

  def valid_word?(word) do
    MapSet.member?(@words, String.downcase(word))
  end
end
