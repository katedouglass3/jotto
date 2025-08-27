defmodule App.Jotto.JottoLogic do
  @moduledoc """
  Core game logic for Jotto.
  """

  @doc """
  Calculates the number of shared letters (jots) between two words.
  Both inputs should be 5-letter strings.
  """
  def calculate_jots(word1, word2) do
    word1_letters = String.graphemes(String.downcase(word1))
    word2_letters = String.graphemes(String.downcase(word2))

    # Count frequency of each letter in both words
    freq1 = frequencies(word1_letters)
    freq2 = frequencies(word2_letters)

    # Count overlaps using minimum of shared frequencies
    jots =
      Map.keys(freq1)
      |> Enum.reduce(0, fn letter, acc ->
        acc + min(Map.get(freq1, letter, 0), Map.get(freq2, letter, 0))
      end)

    # If frequency is 5 but words are not the same, return 10
    if jots == 5 and word1 != word2 do
      10
    else
      jots
    end
  end

  defp frequencies(letters) do
    Enum.frequencies(letters)
  end
end
