defmodule AppWeb.Components.UI.IconTest do
  use AppWeb.ComponentCase

  import AppWeb.Components.UI.Icon

  test "x icon" do
    assigns = %{}

    html =
      rendered_to_string(
        ~H"""
        <.icon name="x" />
        """
      )

    assert html =~ "m1 1 6 6m0 0 6 6M7 7l6-6M7 7l-6 6"
  end

  test "3-dots icon" do
    assigns = %{}

    html =
      rendered_to_string(
        ~H"""
        <.icon name="3-dots" />
        """
      )

    assert html =~ "M6 10a2 2 0 11-4 0 2 2 0 014"
  end

  test "chevron icon" do
    assigns = %{}

    html =
      rendered_to_string(
        ~H"""
        <.icon name="chevron" />
        """
      )

    assert html =~ "m1 1 4 4 4-4"
  end

  test "chevron-double-left icon" do
    assigns = %{}

    html =
      rendered_to_string(
        ~H"""
        <.icon name="chevron-double-left" />
        """
      )

    assert html =~ "m17 16-4-4 4-4m-6 8-4-4 4-4"
  end

  test "chevron-double-right icon" do
    assigns = %{}

    html =
      rendered_to_string(
        ~H"""
        <.icon name="chevron-double-right" />
        """
      )

    assert html =~ "m7 16 4-4-4-4m6 8 4-4-4-4"
  end

  test "close icon" do
    assigns = %{}

    html =
      rendered_to_string(
        ~H"""
        <.icon name="close" />
        """
      )

    assert html =~ "m1 1 6 6m0 0 6 6M7 7l6-6M7 7l-6 6"
  end

  test "edit icon" do
    assigns = %{}

    html =
      rendered_to_string(
        ~H"""
        <.icon name="edit" />
        """
      )

    assert html =~ "M19.846 4.318a2.148 2.148 0"
  end

  test "exclamation-circle icon" do
    assigns = %{}

    html =
      rendered_to_string(
        ~H"""
        <.icon name="exclamation-circle" />
        """
      )

    assert html =~ "M10 11V6m0 8h.01M19 10a9 9 0 1 1-18 0 9 9 0 0 1 18 0Z"
  end

  test "info-circle icon" do
    assigns = %{}

    html =
      rendered_to_string(
        ~H"""
        <.icon name="info-circle" />
        """
      )

    assert html =~ "M10 .5a9.5 9.5 0 1 0 9.5"
  end

  test "link icon" do
    assigns = %{}

    html =
      rendered_to_string(
        ~H"""
        <.icon name="link" />
        """
      )

    assert html =~ "M13.213 9.787a3.391 3.391"
  end

  test "plus icon" do
    assigns = %{}

    html =
      rendered_to_string(
        ~H"""
        <.icon name="plus" />
        """
      )

    assert html =~ "M10 3a1 1 0 011 1v5h5a1 1"
  end

  test "refresh icon" do
    assigns = %{}

    html =
      rendered_to_string(
        ~H"""
        <.icon name="refresh" />
        """
      )

    assert html =~ "M17.651 7.65a7.131 7.131 0"
  end

  test "user-circle icon" do
    assigns = %{}

    html =
      rendered_to_string(
        ~H"""
        <.icon name="user-circle" />
        """
      )

    assert html =~ "M12 20a7.966 7.966 0 0"
  end

  test "youtube icon" do
    assigns = %{}

    html =
      rendered_to_string(
        ~H"""
        <.icon name="youtube" />
        """
      )

    assert html =~ "M21.7 8.037a4.26 4.26 0 0"
  end

  test "settings icon" do
    assigns = %{}

    html =
      rendered_to_string(
        ~H"""
        <.icon name="settings" />
        """
      )

    assert html =~ "M26.8666 17.3372C26.918"
  end

  test "help icon" do
    assigns = %{}

    html =
      rendered_to_string(
        ~H"""
        <.icon name="help" />
        """
      )

    assert html =~ "M15 24H17.6667V21.3333H15V24ZM16.3333"
  end

  test "stats icon" do
    assigns = %{}

    html =
      rendered_to_string(
        ~H"""
        <.icon name="stats" />
        """
      )

    assert html =~ "M21.3332 14.6667V4H10.6665V12H2.6665V28H29.3332V14.6667H21.3332ZM13.3332 6.66667H18.6665V25.3333H13.3332V6.66667ZM5.33317 14.6667H10.6665V25.3333H5.33317V14.6667ZM26.6665 25.3333H21.3332V17.3333H26.6665V25.3333Z"
  end

  test "jotto_logo icon" do
    assigns = %{}

    html =
      rendered_to_string(
        ~H"""
        <.icon name="jotto_logo" />
        """
      )

    assert html =~ "0 0 300 100"
  end

  test "flag icon" do
    assigns = %{}

    html =
      rendered_to_string(
        ~H"""
        <.icon name="flag" />
        """
      )

    assert html =~ "M13.09 3.294c1.924.95"
  end

  test "mine icon" do
    assigns = %{}

    html =
      rendered_to_string(
        ~H"""
        <.icon name="mine" />
        """
      )

    assert html =~ "M12 1v3M12"
  end
end
