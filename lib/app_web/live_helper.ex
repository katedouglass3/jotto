defmodule AppWeb.LiveHelper do
  use AppWeb, :live_view

  def handle_event("logout", _params, %{assigns: %{user_id: user_id}} = socket) do
    user = App.Account.get_user!(user_id)
    Phoenix.PubSub.broadcast(App.PubSub, "user:#{user.id}", :logout)
    {:noreply, socket}
  end

  def handle_info(%Phoenix.Socket.Broadcast{topic: "user:" <> user_id, event: "logout", payload: _}, socket) do
    IO.inspect("Logout event received for user #{user_id}", label: "Logout event")
    {:noreply, push_event(socket, "logout", %{})}
  end

  # def handle_info(:logout, socket) do
  #   Phoenix.PubSub.broadcast(App.PubSub, "user:#{socket.assigns.user.id}", :logout)
  #   {:noreply, push_event(socket, "logout", %{})}
  # end
end
