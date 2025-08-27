defmodule AppWeb.Components.UI.Select do
  use Phoenix.Component

  @doc "Renders a select dropdown"
  attr :id, :string, required: true
  attr :options, :list, required: true
  attr :selected, :string, default: nil
  attr :label, :string, default: "Select an option"

  def select(assigns) do
    ~H"""
    <div class="justify-left pt-5" >
      <label for={@id} class="block semi-bold mb-2 text-sm font-medium text-gray-900 dark:text-white">
        {@label}
      </label>
      <select
        id={@id}
        name={@id}
        class="bg-gray-50 border border-gray-300 text-gray-900 text-sm rounded-lg
        focus:ring-blue-500 focus:border-blue-500 block w-full p-2.5
        dark:bg-gray-700 dark:border-gray-600 dark:placeholder-gray-400 dark:text-white
        dark:focus:ring-blue-500 dark:focus:border-blue-500"
      >
        <%= for {label, value} <- @options do %>
          <option value={value} selected={@selected == value}>{label}</option>
        <% end %>
      </select>
    </div>
    """
  end
end
