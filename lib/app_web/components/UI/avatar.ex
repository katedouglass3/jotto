defmodule AppWeb.Components.UI.Avatar do
  use Phoenix.Component

  @doc """
  Renders a button.

  ## Examples

      <.button>Send!</.button>
      <.button phx-click="go" class="ml-2">Send!</.button>
  """
  attr :color, :string,
    default: "default",
    values: ~w(default green red yellow purple)

  attr :class, :string, default: nil
  attr :src, :string, default: nil
  attr :alt, :string, default: nil
  attr :rest, :global, include: ~w(disabled form name value)

  slot :inner_block, required: true

  def avatar(assigns) do
    ~H"""
    <img
      class={[
        "h-20 w-20 mr-2 rounded-full border-2",
        @color == "default" && "border-sky-500",
        @color == "green" && "border-green-500",
        @color == "red" && "border-red-500",
        @color == "yellow" && "border-yellow-500",
        @color == "purple" && "border-purple-500",
        @class
      ]}
      src={@src}
      alt={@alt}
      {@rest}
    />
    """
  end
end
