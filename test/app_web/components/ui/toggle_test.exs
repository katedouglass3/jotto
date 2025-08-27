defmodule AppWeb.Components.UI.ToggleTest do
  use AppWeb.ComponentCase

  import AppWeb.Components.UI.Toggle

  test "default unchecked toggle" do
    assigns = %{}

    html =
      rendered_to_string(
        ~H"""
        <.toggle label="Click Me" />
        """
      )

    assert html =~ "Click Me"
    refute html =~ " checked"
  end

  test "default checked toggle" do
    assigns = %{}

    html =
      rendered_to_string(
        ~H"""
        <.toggle checked={true} label="Click Me" />
        """
      )

    assert html =~ "Click Me"
    assert html =~ " checked"
  end
end
