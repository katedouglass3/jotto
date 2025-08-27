defmodule AppWeb.Live.Pages.HomePageTest do
  use AppWeb.ConnCase, async: true

  import Phoenix.LiveViewTest

  test "renders home page with navigation buttons", %{conn: conn} do
    {:ok, _view, html} = live(conn, ~p"/jotto")

    assert html =~ "Welcome to Jotto!"
    assert html =~ "Daily Jotto"
    assert html =~ "Practice"
    assert html =~ "Play With Friend"
    assert html =~ "Login or Signup"
  end

  test "renders home page with solo help", %{conn: conn} do
    {:ok, _view, html} = live(conn, ~p"/jotto/helpsolo")

    assert html =~ "How to Play Jotto"
    assert html =~ "Two Player"
  end

  test "renders home page with 2 player help", %{conn: conn} do
    {:ok, _view, html} = live(conn, ~p"/jotto/helptwo")

    assert html =~ "How to Play Jotto"
    assert html =~ "Solo Player"
    assert html =~ "Practice"
  end
end
