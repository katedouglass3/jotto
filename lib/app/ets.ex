defmodule App.ETS do
  use GenServer

  # alias App.Minesweeper
  # alias App.Planets.Planet
  alias App.Jotto.JottoMult

  require Logger

  @name __MODULE__
  @words_path Path.join([:code.priv_dir(:app), "words.json"])

  def start_link(_) do
    # Start the GenServer
    GenServer.start_link(@name, [], name: @name)
  end

  @doc """
  Create and populate in-memory data tables.
  """
  def init(_) do
    # :ets.new(:planets, [:ordered_set, :named_table, :public, {:read_concurrency, true}])

    require Logger

    # case YamlElixir.read_from_file(Path.join([:code.priv_dir(:app), "planets.yaml"])) do
    #   {:ok, raw_planets} ->
    #     # Build list of {id, %Planet{}} tuples using Planet.build/1
    #     planet_tuples =
    #       Enum.map(raw_planets, fn attrs ->
    #         planet = Planet.build(attrs)
    #         {planet.id, planet}
    #       end)

    #     :ets.insert(:planets, planet_tuples)

    #     Logger.info("Planet table created and populated with #{length(planet_tuples)} planets.")

    #   {:error, reason} ->
    #     Logger.error("Failed to read planets.yaml: #{inspect(reason)}")
    # end

    # :ets.new(:minesweeper, [:ordered_set, :named_table, :public, {:read_concurrency, true}])
    :ets.new(:jotto_mult, [:ordered_set, :named_table, :public, {:read_concurrency, true}])
    :ets.new(:jotto_words, [:set, :named_table, :public, {:read_concurrency, true}])
    load_jotto_words()
    {:ok, []}
  end

  defp load_jotto_words do
    case File.read(@words_path) do
      {:ok, content} ->
        words = Jason.decode!(content)

        Enum.each(words, fn word ->
          :ets.insert(:jotto_words, {String.downcase(word)})
        end)

        Logger.info("Loaded #{length(words)} Jotto words into ETS.")

      {:error, reason} ->
        Logger.error("Failed to read words.json: #{inspect(reason)}")
    end
  end

  # def create_minesweeper_game do
  #   uuid = UUID.uuid4()
  #   game = %Minesweeper{Minesweeper.build_game() | id: uuid}
  #   :ets.insert(:minesweeper, {uuid, game})
  #   game
  # end

  def valid_word?(word) do
    word = String.downcase(word)
    :ets.lookup(:jotto_words, String.downcase(word)) != []
  end

  def random_word do
    :ets.tab2list(:jotto_words)
    |> Enum.random()
    |> elem(0)
    |> String.upcase()
  end

  def seeded_word(seed) do
    words =
      :ets.tab2list(:jotto_words)
      |> Enum.sort()

    index = :erlang.phash2(seed, length(words))
    words
    |> Enum.at(index)
    |> elem(0)
    |> String.upcase()
  end


  def create_jotto_game do
    game = JottoMult.build_game()
    :ets.insert(:jotto_mult, {game.id, game})
    game
  end

  def join_game(game) do
    game = JottoMult.join_game(game)
    :ets.insert(:jotto_mult, {game.id, game})
    game
  end

  def update_secret1(game, attrs) do
    game = JottoMult.update_secret1(game, attrs)
    :ets.insert(:jotto_mult, {game.id, game})
    game
  end

  def update_secret2(game, attrs) do
    game = JottoMult.update_secret2(game, attrs)
    :ets.insert(:jotto_mult, {game.id, game})
    game
  end

  def update_game(game, attrs) do
    game = JottoMult.update_game(game, attrs)
    :ets.insert(:jotto_mult, {game.id, game})
    game
  end

  def update_target_score(game, attrs) do
    game = JottoMult.update_target_score(game, attrs)
    :ets.insert(:jotto_mult, {game.id, game})
    game
  end

  # def update_jot_calculation(game, attrs) do
  #   game = JottoMult.update_jot_calculation(game, attrs)
  #   :ets.insert(:jotto_mult, {game.id, game})
  #   game
  # end

  # def set_state(id, game) do
  #   # :ets.insert(:minesweeper, {id, game})
  # end

  def get_game(table, id) do
    case :ets.lookup(table, id) do
      [{_id, game}] -> game
      _ -> nil
    end
  end

  def get_jotto_game(id) do
    case :ets.lookup(:jotto_mult, id) do
      [{_slug, game}] -> game
      _ -> nil
    end
  end
end
