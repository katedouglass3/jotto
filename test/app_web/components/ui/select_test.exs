defmodule AppWeb.Components.UI.SelectTest do
  use AppWeb.ComponentCase

  import AppWeb.Components.UI.Select

  test "select" do
    assigns = %{}

    html =
      rendered_to_string(
        ~H"""
        <.select
          id="target_score"
          options={[
            {"150 Points", 150},
            {"200 Points", 200},
            {"250 Points", 250},
            {"300 Points", 300}
          ]}
          label="Points to Win"
          selected={150}
        />
        """
      )

    assert html =~ "block semi-bold mb-2 text-sm font-medium text-gray-900"
    assert html =~ "bg-gray-50 border border-gray-300"
  end
end
