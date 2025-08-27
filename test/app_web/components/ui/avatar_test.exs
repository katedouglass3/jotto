defmodule AppWeb.Components.UI.AvatarTest do
  use AppWeb.ComponentCase

  import AppWeb.Components.UI.Avatar

  test "default avatar" do
    assigns = %{}

    html =
      rendered_to_string(
        ~H"""
        <.avatar></.avatar>
        """
      )

    assert html =~ "border-sky-500"
    assert html =~ "h-20 w-20 mr-2 rounded-full border-2"
    assert html =~ "<img"
  end

  test "colored avatar" do
    assigns = %{}

    html =
      rendered_to_string(
        ~H"""
        <.avatar
            image="my_pic.jpg"
            alt="alt text"
            color="red"
        >
        </.avatar>
        """
      )

    assert html =~ "border-red-500"
    assert html =~ "h-20 w-20 mr-2 rounded-full border-2"
    assert html =~""
    assert html =~"alt text"
    assert html =~ "<img"
  end
end
