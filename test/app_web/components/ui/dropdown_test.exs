defmodule AppWeb.Components.UI.DropdownTest do
  use AppWeb.ComponentCase

  import AppWeb.Components.UI.Dropdown

  test "default dropdown" do
    assigns = %{}

    html =
      rendered_to_string(
        ~H"""
        <.dropdown id="dID" wrapper_classes="wrapperClass">
          <:button class="sampleClass">Button Text</:button>
          <:item patch={"patch-path"}>PatchContent</:item>
          <:item navigate={"navigate-path"}>NavigateContent</:item>
          <:item href={"url"} method="DELETE" target="_blank">HrefContent</:item>
          <:item push={"event"}>PushEventContent</:item>
        </.dropdown>
        """
      )

    assert html =~ "sampleClass"
    assert html =~ "wrapperClass"
    assert html =~ "aria-expanded=\"false"
    assert html =~ "id=\"dID"
    assert html =~ "phx-keyup=\"open-dropdown"
    assert html =~ "id=\"dID-menu"
    assert html =~ "right-0 origin-top-right"
    assert html =~ "PatchContent"
    assert html =~ "NavigateContent"
    assert html =~ "HrefContent"
    assert html =~ "PushEventContent"
  end

  test "dropdown with header and left align" do
    assigns = %{}

    html =
      rendered_to_string(
        ~H"""
        <.dropdown id="dID" align="left">
          <:button>Button Text</:button>
          <:header>Header</:header>
          <:item patch={"patch-path"}>PatchContent</:item>
          <:item navigate={"navigate-path"}>NavigateContent</:item>
          <:item href={"url"} method="DELETE" target="_blank">HrefContent</:item>
          <:item push={"event"}>PushEventContent</:item>
        </.dropdown>
        """
      )

    assert html =~ "left-0 origin-top-left"
    assert html =~ "Header"
  end
end
