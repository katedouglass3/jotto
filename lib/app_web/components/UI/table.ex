defmodule AppWeb.Components.UI.Table do
  use Phoenix.Component
  use Gettext, backend: AppWeb.Gettext

  @doc """
  Renders a simple table.

  ## Examples

      <.table rows={@users} title_column action_column>
        <:col :let={user} label="id"><%= user.id %></:col>
        <:col :let={user} label="username"><%= user.username %></:col>
        <:col :let={user} label="" class="custom">Actions</:col>
      </.table>
  """
  attr :title_column, :boolean,
    default: true,
    doc: "If true, styles the first column as a title column"

  attr :action_column, :boolean,
    default: false,
    doc: "If true, styles the last column as an action column"

  attr :no_entry_text, :string, default: "No entries present."
  attr :rows, :list, required: true

  slot :action, doc: "the slot for showing user actions in the last table column"

  slot :col, required: true do
    attr :class, :string
    attr :hclass, :string
    attr :label, :string
  end

  def table(assigns) do
    ~H"""
    <div class="overflow-x-auto sm:rounded-lg">
      <table class="w-full text-sm text-left text-gray-500 dark:text-gray-400 bg-white dark:bg-gray-800">
        <thead class="text-xs text-gray-700 uppercase bg-gray-100 dark:bg-gray-700 dark:text-gray-400">
          <tr>
            <th
              :for={{col, idx} <- Enum.with_index(@col)}
              scope="col"
              class={["px-4 py-3", Map.get(col, :hclass)]}
            >
              {col[:label]}
              <span :if={@action_column && idx == Enum.count(@col) - 1} class="sr-only">Actions</span>
            </th>
            <th :if={@action != []} class="relative p-0 pb-4">
              <span class="sr-only">{gettext("Actions")}</span>
            </th>
          </tr>
        </thead>
        <tbody class="divide-y divide-gray-300 dark:divide-gray-700">
          <tr :for={row <- @rows}>
            <td
              :for={{col, idx} <- Enum.with_index(@col)}
              class={[
                "px-4 py-3",
                @title_column && idx == 0 &&
                  "font-medium text-gray-900 whitespace-nowrap dark:text-white",
                @action_column && idx == Enum.count(@col) - 1 &&
                  "items-center justify-end w-0 whitespace-nowrap space-x-3",
                Map.get(col, :class)
              ]}
              {if @title_column && idx == 0, do: [scope: "row"], else: []}
            >
              {render_slot(col, row)}
            </td>
          </tr>

          <tr :if={Enum.count(@rows) == 0}>
            <td colspan={Enum.count(@col)} class="px-4 py-3">
              {@no_entry_text}
            </td>
          </tr>
        </tbody>
      </table>
    </div>
    """
  end
end
