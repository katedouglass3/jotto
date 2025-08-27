defmodule AppWeb.Components.UI.ModalTest do
  use AppWeb.ComponentCase

  import Phoenix.LiveViewTest
  import AppWeb.Components.UI.Modal

  # test "renders large dynamic modal correctly" do
  #   assigns = %{}

  #   html = rendered_to_string(
  #     ~H"""
  #     <.modal id="confirm-modal" backdrop="dynamic" placement="top-center" show={false} phx-click-away="close-modal">
  #       <.modal_header id="confirm-modal" title="Title" />
  #       <div class="p-4 md:p-5 space-y-4">
  #         <p class="text-base leading-relaxed text-gray-500 dark:text-gray-400">
  #           This is a modal. It can be used to display information or to confirm actions.
  #         </p>
  #         <p class="text-base leading-relaxed text-gray-500 dark:text-gray-400">
  #           It can also be used to display forms or other content. You can customize the content of the modal by passing in different parameters.
  #         </p>
  #       </div>
  #       <div class="flex items-center p-4 md:p-5 border-t border-gray-200 rounded-b dark:border-gray-600">
  #         <button
  #           type="button"
  #           class="text-white bg-blue-700 hover:bg-blue-800 focus:ring-4 focus:outline-none focus:ring-blue-300 font-medium rounded-lg text-sm px-5 py-2.5 text-center dark:bg-blue-600 dark:hover:bg-blue-700 dark:focus:ring-blue-800"
  #           phx-click="close-modal"
  #         >
  #           Confirm
  #         </button>
  #         <button
  #           type="button"
  #           class="py-2.5 px-5 ms-3 text-sm font-medium text-gray-900 focus:outline-none bg-white rounded-lg border border-gray-200 hover:bg-gray-100 hover:text-blue-700 focus:z-10 focus:ring-4 focus:ring-gray-100 dark:focus:ring-gray-700 dark:bg-gray-800 dark:text-gray-400 dark:border-gray-600 dark:hover:text-white dark:hover:bg-gray-700"
  #           phx-click="close-modal"
  #         >
  #           Deny
  #         </button>
  #       </div>
  #     </.modal>
  #     """
  #   )

  #   assert html =~ "<button"
  #   assert html =~ "Title"
  #   assert html =~ "Confirm"
  #   assert html =~ "confirm-modal"
  #   assert html =~ "max-w-2xl"
  #   refute html =~ "dynamic"
  # end

  # test "renders small static modal correctly" do
  #   assigns = %{}

  #   html = rendered_to_string(
  #     ~H"""
  #     <.modal id="confirm-modal" backdrop="static" placement="center-left" small show={true}>
  #       <.modal_header id="confirm-modal" title="Title" />
  #       <div class="p-4 md:p-5 space-y-4">
  #         <p class="text-base leading-relaxed text-gray-500 dark:text-gray-400">
  #           This is a modal. It can be used to display information or to confirm actions.
  #         </p>
  #         <p class="text-base leading-relaxed text-gray-500 dark:text-gray-400">
  #           It can also be used to display forms or other content. You can customize the content of the modal by passing in different parameters.
  #         </p>
  #       </div>
  #       <div class="flex items-center p-4 md:p-5 border-t border-gray-200 rounded-b dark:border-gray-600">
  #         <button
  #           type="button"
  #           class="text-white bg-blue-700 hover:bg-blue-800 focus:ring-4 focus:outline-none focus:ring-blue-300 font-medium rounded-lg text-sm px-5 py-2.5 text-center dark:bg-blue-600 dark:hover:bg-blue-700 dark:focus:ring-blue-800"
  #           phx-click="close-modal"
  #         >
  #           Confirm
  #         </button>
  #         <button
  #           type="button"
  #           class="py-2.5 px-5 ms-3 text-sm font-medium text-gray-900 focus:outline-none bg-white rounded-lg border border-gray-200 hover:bg-gray-100 hover:text-blue-700 focus:z-10 focus:ring-4 focus:ring-gray-100 dark:focus:ring-gray-700 dark:bg-gray-800 dark:text-gray-400 dark:border-gray-600 dark:hover:text-white dark:hover:bg-gray-700"
  #           phx-click="close-modal"
  #         >
  #           Deny
  #         </button>
  #       </div>
  #     </.modal>
  #     """
  #   )
  #   assert html =~ "confirm-modal"
  #   assert html =~ "It can also"
  #   assert html =~ "Confirm"
  #   assert html =~ "max-w-md"

  # end

  # test "renders different position modals correctly" do
  #   assigns = %{}

  #   html = rendered_to_string(
  #     ~H"""
  #     <.modal id="center-right-modal" backdrop="static" placement="center-right" small show={true}>My Modal.
  #     </.modal>
  #     <.modal id="top-left-modal" backdrop="static" placement="top-left" small show={true}>My Modal.
  #     </.modal>
  #     <.modal id="center-modal" backdrop="static" placement="center" small show={true}>My Modal.
  #     </.modal>
  #     <.modal id="top-right-modal" backdrop="static" placement="top-right" small show={true}>My Modal.
  #     </.modal>
  #     <.modal id="top-left-modal" backdrop="static" placement="top-left" small show={true}>My Modal.
  #     </.modal>
  #     <.modal id="bottom-center-modal" backdrop="static" placement="bottom-center" small show={true}>My Modal.
  #     </.modal>
  #     <.modal id="bottom-right-modal" backdrop="static" placement="bottom-right" small show={true}>My Modal.
  #     </.modal>
  #     <.modal id="bottom-left-modal" backdrop="static" placement="bottom-left" small show={true}>My Modal.
  #     </.modal>
  #     <.modal id="center-modal" backdrop="static" placement="center" small show={true}>My Modal.
  #     </.modal>
  #     <.modal id="top-right-modal" backdrop="static" placement="top-right" small show={true}>My Modal.
  #     </.modal>
  #     <.modal id="unspecified-modal" backdrop="static" placement="hi" small show={true}>My Modal.
  #     </.modal>
  #     """
  #   )
  #   assert html =~ "items-center"
  #   assert html =~ "items-end"
  #   assert html =~ "items-start"
  #   assert html =~ "justify-center"
  #   assert html =~ "justify-end"
  #   assert html =~ "justify-start"

  # end
end
