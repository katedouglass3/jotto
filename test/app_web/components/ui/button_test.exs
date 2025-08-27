defmodule AppWeb.Components.UI.ButtonTest do
  use AppWeb.ComponentCase

  import AppWeb.Components.UI.Button

  test "default button" do
    assigns = %{}

    html =
      rendered_to_string(
        ~H"""
        <.button></.button>
        """
      )

    assert html =~ "text-white bg-blue-700"
    assert html =~ "</button>"
  end

  test "alternative button" do
    assigns = %{}

    html =
      rendered_to_string(
        ~H"""
        <.button color="alternative" type="submit" size="xl">Test</.button>
        """
      )
    assert html =~ "Test"
    assert html =~ "text-gray-900 bg-white border"
    assert html =~ "px-6 py-3.5 text-base"
  end

  test "xs dark submit button" do
    assigns = %{}

    html =
      rendered_to_string(
        ~H"""
        <.button style="menu" patch="\some\route" color="dark" size = "xs">Click</.button>
        """
      )
  end

  test "yellow button" do
    assigns = %{}

    html =
      rendered_to_string(
        ~H"""
        <.button type="button" color="yellow" size = "lg">Click</.button>
        """
      )
  end

  test "dark button" do
    assigns = %{}

    html =
      rendered_to_string(
        ~H"""
        <.button type="button" color="dark" size = "xs">Click</.button>
        """
      )
  end

  test "light button" do
    assigns = %{}

    html =
      rendered_to_string(
        ~H"""
        <.button type="button" color="light" size = "sm">Click</.button>
        """
      )
  end

  test "green button" do
    assigns = %{}

    html =
      rendered_to_string(
        ~H"""
        <.button type="button" color="green" size = "sm">Click</.button>
        """
      )
  end

  test "user-menu button" do
    assigns = %{}

    html =
      rendered_to_string(
        ~H"""
        <.button style="user-menu">Click</.button>
        """
      )
  end

  test "xs icon button" do
    assigns = %{}

    html =
      rendered_to_string(
        ~H"""
        <.button icon="x" size="xs">Click</.button>
        """
      )
  end

  test "sm icon button" do
    assigns = %{}

    html =
      rendered_to_string(
        ~H"""
        <.button icon="x" size="sm">Click</.button>
        """
      )
  end

  test "md icon button" do
    assigns = %{}

    html =
      rendered_to_string(
        ~H"""
        <.button icon="x" size="md">Click</.button>
        """
      )
  end

  test "lg icon button" do
    assigns = %{}

    html =
      rendered_to_string(
        ~H"""
        <.button icon="x" size="lg">Click</.button>
        """
      )
  end

  test "xl icon button" do
    assigns = %{}

    html =
      rendered_to_string(
        ~H"""
        <.button icon="x" color="alternative" size="xl">Click</.button>
        """
      )
  end

  test "menu no path" do
    assigns = %{}

    html =
      rendered_to_string(
        ~H"""
        <.button style="menu">Click</.button>
        """
      )
  end
end
