defmodule AppWeb.Live.Pages.PracticePageTest do
  use AppWeb.ConnCase, async: true

  import Phoenix.LiveViewTest

  test "renders practice page", %{conn: conn} do
    {:ok, _view, html} = live(conn, ~p"/jotto/practice")

    assert html =~ "Jotto"
    assert html =~ "Test Word"
    assert html =~ "Eliminating Alphabet"
  end

  test "renders practice help modal", %{conn: conn} do
    {:ok, _view, html} = live(conn, ~p"/jotto/practice/help")

    assert html =~ "How to Play Jotto"
    assert html =~ "Practice Mode"
    assert html =~ "Analyze the score"
  end

  test "renders practice stats modal", %{conn: conn} do
    {:ok, _view, html} = live(conn, ~p"/jotto/practice/stats")

    assert html =~ "Stats"
    assert html =~ "95+"
    assert html =~ "45"
  end
end
