# defmodule AppWeb.MessageControllerTest do
#   use AppWeb.ConnCase

#   import App.NotificationFixtures

#   @create_attrs %{message: "some message", email: "valid@example.com", subject: "some subject"}
#   @invalid_attrs %{message: nil, email: nil, subject: nil}

#   describe "index" do
#     test "lists all messages", %{conn: conn} do
#       conn = get(conn, ~p"/messages")
#       assert html_response(conn, 200) =~ "Listing Messages"
#     end
#   end

#   describe "new message" do
#     # test "renders form", %{conn: conn} do
#     #   conn = get(conn, ~p"/messages/new")
#     #   assert html_response(conn, 200) =~ "New Message"
#     # end
#   end

#   describe "create message" do
#     test "redirects to show when data is valid", %{conn: conn} do
#       conn = post(conn, ~p"/messages", message: @create_attrs)
#       assert %{id: id} = redirected_params(conn)
#       assert redirected_to(conn) == ~p"/messages/#{id}"
#       conn = get(conn, ~p"/messages/#{id}")
#       assert html_response(conn, 200) =~ "Message #{id}"
#     end

#     # test "renders errors when data is invalid", %{conn: conn} do
#     #   conn = post(conn, ~p"/messages", message: @invalid_attrs)
#     #   assert html_response(conn, 200) =~ "New"
#     # end
#   end

#   describe "delete message" do
#     setup [:create_message]

#     test "deletes chosen message", %{conn: conn, message: message} do
#       conn = delete(conn, ~p"/messages/#{message}")
#       assert redirected_to(conn) == ~p"/messages"

#       assert_error_sent 404, fn ->
#         get(conn, ~p"/messages/#{message}")
#       end
#     end
#   end

#   defp create_message(_) do
#     message = message_fixture()
#     %{message: message}
#   end
# end

# defmodule App.NotificationFixtures do
#   def message_fixture(attrs \\ %{}) do
#     {:ok, message} =
#       attrs
#       |> Enum.into(%{
#         message: "some message",
#         subject: "some subject",
#         email: "valid@example.com"
#       })
#       |> App.Notification.create_message()

#     message
#   end
# end
