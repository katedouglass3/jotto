defmodule App.NotificationTest do
  use App.DataCase

  alias App.Notification

  describe "messages" do
    alias App.Notification.Message

    @invalid_attrs %{message: nil, email: nil, subject: nil}

    setup do
      valid_attrs = %{message: "some message", email: "email@gmail.com", subject: "some subject"}
      {:ok, message} = Notification.create_message(valid_attrs)
      {:ok, message: message}
    end

    test "list_messages/0 returns all messages", %{message: message} do
      assert Notification.list_messages() == [message]
    end

    test "get_message!/1 returns the message with given id", %{message: message} do
      assert Notification.get_message!(message.id) == message
    end

    test "create_message/1 with valid data creates a message" do
      valid_attrs = %{message: "another message", email: "another_email@gmail.com", subject: "another subject"}

      assert {:ok, %Message{} = message} = Notification.create_message(valid_attrs)
      assert message.message == "another message"
      assert message.email == "another_email@gmail.com"
      assert message.subject == "another subject"
    end

    test "create_message/1 with invalid data returns error changeset" do
      assert {:error, %Ecto.Changeset{}} = Notification.create_message(@invalid_attrs)
    end

    test "delete_message/1 deletes the message", %{message: message} do
      assert {:ok, %Message{}} = Notification.delete_message(message)
      assert_raise Ecto.NoResultsError, fn -> Notification.get_message!(message.id) end
    end

  end
end
