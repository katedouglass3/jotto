defmodule AppWeb.Components.Live.Tabs do
  use AppWeb, :live_component

  def render(assigns) do
    ~H"""
    <div id="tabs-root">
      <div class="mb-4 border-b border-gray-200 dark:border-gray-700">
        <ul
          class="flex justify-between -mb-px text-sm font-medium text-center"
          id="tabs-component"
          role="tablist"
        >
          <%= for {tab, index} <- Enum.with_index(@tabs) do %>
            <li class="me-2" role="presentation">
              <button
                class={"inline-block p-4 border-b-2 rounded-t-lg #{if @active_tab == index, do: "border-blue-500 text-blue-500", else: "hover:text-gray-600 hover:border-gray-300 dark:hover:text-gray-300"}"}
                id={"tab-#{index}"}
                phx-click="switch_tab"
                phx-value-index={index}
                type="button"
                role="tab"
                phx-target={@myself}
                aria-controls={"tab-content-#{index}"}
                aria-selected={@active_tab == index}
              >
                <%= tab %>
              </button>
            </li>
          <% end %>
        </ul>
      </div>
      <div id="default-tab-content">
        <%= for {content, index} <- Enum.with_index(@tab_contents) do %>
          <div
            class={"p-4 rounded-lg #{if @active_tab == index, do: "", else: "hidden"}"}
            id={"tab-content-#{index}"}
            role="tabpanel"
            aria-labelledby={"tab-#{index}"}
          >
            <%= content %>
          </div>
        <% end %>
      </div>
    </div>
    """
  end

  def update(assigns, socket) do
    socket =
      socket
      |> assign_new(:tabs, fn -> assigns[:tabs] || [] end)
      |> assign_new(:tab_contents, fn -> assigns[:tab_contents] || [] end)
      |> assign_new(:active_tab, fn -> assigns[:active_tab] || 0 end)
      |> assign(assigns)

    {:ok, socket}
  end

  def handle_event("switch_tab", %{"index" => index}, socket) do
    {:noreply, assign(socket, active_tab: String.to_integer(index))}
  end
end
