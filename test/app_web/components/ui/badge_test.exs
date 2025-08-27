defmodule AppWeb.Components.UI.BadgeTest do
  use AppWeb.ComponentCase

  import AppWeb.Components.UI.Badge

  test "default badge" do
    assigns = %{}

    html =
      rendered_to_string(
        ~H"""
        <.badge>Test Badge</.badge>
        """
      )

    assert html =~ "text-xs"
    assert html =~ "bg-blue-100 text-blue-800 dark:bg-blue-900 dark:text-blue-300"
    assert html =~ "font-medium me-2 px-2.5 py-0.5 rounded-sm"
    assert html =~ "Test Badge"
    assert html =~ "</span>"
  end

  test "red badge" do
    assigns = %{}

    html =
      rendered_to_string(
        ~H"""
        <.badge color="red">Test Badge</.badge>
        """
      )
      assert html =~ "text-xs"
      assert html =~ "bg-red-100 text-red-800 dark:bg-red-900 dark:text-red-300"
      assert html =~ "font-medium me-2 px-2.5 py-0.5 rounded-sm"
      assert html =~ "Test Badge"
      assert html =~ "</span>"
  end

  test "large purple badge" do
    assigns = %{}

    html =
      rendered_to_string(
        ~H"""
        <.badge color="purple" large>Test Badge</.badge>
        """
      )

      assert html =~ "text-sm"
      assert html =~ "bg-purple-100 text-purple-800 dark:bg-purple-900 dark:text-purple-300"
      assert html =~ "font-medium me-2 px-2.5 py-0.5 rounded-sm"
      assert html =~ "Test Badge"
      assert html =~ "</span>"
  end
end
