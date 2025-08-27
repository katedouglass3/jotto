defmodule AppWeb.Components.Live.LetterToggle do
  @moduledoc """
  Custom Component to be used in the Jotto game.

  It supports a given letter that gets circled or striked out.
  It cycles through the following states on each click:
  - default: letter is shown
  - circle: letter is circled
  - strike: letter is striked out
  """
  use AppWeb, :live_component

  def render(assigns) do
    ~H"""
    <span
      id={@id}
      phx-click="toggle_letter"
      phx-value-letter={@letter}
      phx-value-state={@state}
      class={["cursor-pointer px-1.5 m-1 text-gray-900 dark:text-gray-100", letter_style(@state)]}
      phx-target={@myself}
    >
      {@letter}
    </span>
    """
  end

  def update(assigns, socket) do
    prev_reset_key = Map.get(socket.assigns, :reset_key)

    socket =
      socket
      |> assign_new(:letter, fn -> "A" end)
      |> assign_new(:state, fn -> :normal end)
      |> assign_new(:reset_key, fn -> 0 end)

    # Reset if the reset_key changed
    socket =
      if Map.get(assigns, :reset_key) != prev_reset_key do
        assign(socket, assigns)
        |> assign(:state, :normal)
      else
        assign(socket, assigns)
      end

    {:ok, socket}
  end

  def handle_event("toggle_letter", %{"letter" => _letter, "state" => state}, socket) do
    new_state =
      case String.to_atom(state) do
        :normal -> :strikethrough
        :strikethrough -> :circled
        :circled -> :normal
      end

    {:noreply, assign(socket, :state, new_state)}
  end

  def letter_style(:normal), do: "flex items-center justify-center w-6 h-6"

  def letter_style(:strikethrough),
    do: "line-through text-red-500 dark:text-red-400 flex items-center justify-center w-6 h-6"

  def letter_style(:circled),
    do:
      "rounded-full border-2 border-green-500 dark:border-green-400 text-green-500 dark:text-green-400 flex items-center justify-center w-6 h-6"
end
