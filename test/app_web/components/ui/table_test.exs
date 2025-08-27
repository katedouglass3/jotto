defmodule AppWeb.Components.TableTest do
  use AppWeb.ComponentCase

  import AppWeb.Components.UI.Table

  test "table" do
    users = [
      %{id: 1, username: "user1"},
      %{id: 2, username: "user2"},
      %{id: 3, username: "user3"}
    ]

    assigns = %{users: users}

    html =
      rendered_to_string(
        ~H"""
        <.table rows={@users} title_column action_column>
        <:col :let={user} label="id"><%= user.id %></:col>
        <:col :let={user} label="username"><%= user.username %></:col>
        <:col :let={_user} label="" class="custom">Actions</:col>
        </.table>
        """
      )

    assert html =~ "w-full text-sm text-left text-gray-500"
    assert html =~ "font-medium text-gray-900"
  end

  test "empty table" do
    assigns = %{users: []}

    html =
      rendered_to_string(
        ~H"""
        <.table rows={@users} title_column action_column>
        <:col :let={user} label="id"><%= user.id %></:col>
        <:col :let={user} label="username"><%= user.username %></:col>
        <:col :let={_user} label="" class="custom">Actions</:col>
        </.table>
        """
      )
    end
end
