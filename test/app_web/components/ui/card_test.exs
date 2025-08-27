defmodule AppWeb.Components.UI.CardTest do
  use AppWeb.ComponentCase

  import AppWeb.Components.UI.Card

  test "card no patch" do
    assigns = %{}

    html =
      rendered_to_string(
        ~H"""
        <.card>
          <.card_heading title="Card Heading" badge="Badge" />
        </.card>
        """
      )

    assert html =~ "p-6 bg-white border"
    assert html =~ "text-2xl font-bold tracking-tight"
    assert html =~ "Card Heading"
  end

  test "card with patch" do
    assigns = %{}

    html =
      rendered_to_string(
        ~H"""
        <.card patch="/some/path">
          <.card_heading title="Card Heading"/>
        </.card>
        """
      )

    assert html =~ "p-6 bg-white border"
    assert html =~ "text-2xl font-bold tracking-tight"
    assert html =~ "Card Heading"
  end
end
