defmodule AppWeb.Components.UI.Card do
  use Phoenix.Component

  import AppWeb.Components.UI.Badge

  attr :patch, :string, default: nil, doc: "Clicking the card patches the current live view."
  attr :class, :string, default: "", doc: "Additional classes for the card element."
  attr :rest, :global
  slot :inner_block, required: true

  def card(assigns) do
    ~H"""
    <.link
      :if={@patch}
      patch={@patch}
      class={[
        "block p-6 bg-white border border-gray-200 rounded-lg shadow-sm hover:bg-gray-100 dark:bg-gray-800 dark:border-gray-700 dark:hover:bg-gray-700",
        @class
      ]}
      {@rest}
    >
      {render_slot(@inner_block)}
    </.link>

    <div
      :if={!@patch}
      class={[
        "p-6 bg-white border border-gray-200 rounded-lg shadow-sm dark:bg-gray-800 dark:border-gray-700",
        @class
      ]}
      {@rest}
    >
      {render_slot(@inner_block)}
    </div>
    """
  end

  @doc """
  Renders a card heading.

  ## Examples

      <.card_heading title="Title" badge="Badge" />
  """
  attr :title, :string, required: true
  attr :badge, :string, default: nil, doc: "Green badge on right side."

  def card_heading(assigns) do
    ~H"""
    <div :if={@badge} class="flex justify-between items-center mb-2">
      <h2 class="text-2xl font-bold tracking-tight text-gray-900 dark:text-white">
        {@title}
      </h2>
      <.badge color="green">{@badge}</.badge>
    </div>
    <h2 :if={!@badge} class="mb-2 text-2xl font-bold tracking-tight text-center text-gray-900 dark:text-white">
      {@title}
    </h2>
    """
  end
end
