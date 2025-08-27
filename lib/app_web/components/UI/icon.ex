defmodule AppWeb.Components.UI.Icon do
  use Phoenix.Component

  @doc """
  Renders a [Flowbite icon](https://flowbite.com/icons/).

  Size and colors of the icons can be customized by setting classes.

  ## Examples

      <.icon name="3-dots" />
      <.icon name="refresh" class="ml-1 w-3 h-3 animate-spin" />
  """
  attr :name, :string, required: true
  attr :class, :string, default: nil

  def icon(%{name: "x"} = assigns) do
    ~H"""
    <svg
      class="w-3 h-3"
      aria-hidden="true"
      xmlns="http://www.w3.org/2000/svg"
      fill="none"
      viewBox="0 0 14 14"
    >
      <path
        stroke="currentColor"
        stroke-linecap="round"
        stroke-linejoin="round"
        stroke-width="2"
        d="m1 1 6 6m0 0 6 6M7 7l6-6M7 7l-6 6"
      />
    </svg>
    """
  end

  def icon(%{name: "3-dots"} = assigns) do
    ~H"""
    <svg class={@class} fill="currentColor" viewbox="0 0 20 20" aria-hidden="true">
      <path d="M6 10a2 2 0 11-4 0 2 2 0 014 0zM12 10a2 2 0 11-4 0 2 2 0 014 0zM16 12a2 2 0 100-4 2 2 0 000 4z" />
    </svg>
    """
  end

  def icon(%{name: "chevron"} = assigns) do
    ~H"""
    <svg class={@class} fill="none" viewbox="0 0 10 6" aria-hidden="true">
      <path
        stroke="currentColor"
        stroke-linecap="round"
        stroke-linejoin="round"
        stroke-width="2"
        d="m1 1 4 4 4-4"
      />
    </svg>
    """
  end

  def icon(%{name: "chevron-double-left"} = assigns) do
    ~H"""
    <svg class={@class} fill="none" viewbox="0 0 24 24" aria-hidden="true">
      <path
        stroke="currentColor"
        stroke-linecap="round"
        stroke-linejoin="round"
        stroke-width="2"
        d="m17 16-4-4 4-4m-6 8-4-4 4-4"
      />
    </svg>
    """
  end

  def icon(%{name: "chevron-double-right"} = assigns) do
    ~H"""
    <svg class={@class} fill="none" viewbox="0 0 24 24" aria-hidden="true">
      <path
        stroke="currentColor"
        stroke-linecap="round"
        stroke-linejoin="round"
        stroke-width="2"
        d="m7 16 4-4-4-4m6 8 4-4-4-4"
      />
    </svg>
    """
  end

  def icon(%{name: "close"} = assigns) do
    ~H"""
    <svg class={@class} fill="none" viewbox="0 0 14 14" aria-hidden="true">
      <path
        stroke="currentColor"
        stroke-linecap="round"
        stroke-linejoin="round"
        stroke-width="2"
        d="m1 1 6 6m0 0 6 6M7 7l6-6M7 7l-6 6"
      />
    </svg>
    """
  end

  def icon(%{name: "edit"} = assigns) do
    ~H"""
    <svg class={@class} fill="currentColor" viewbox="0 0 24 24" aria-hidden="true">
      <path
        fill-rule="evenodd"
        d="M11.32 6.176H5c-1.105 0-2 .949-2 2.118v10.588C3 20.052 3.895 21 5 21h11c1.105 0 2-.948 2-2.118v-7.75l-3.914 4.144A2.46 2.46 0 0 1 12.81 16l-2.681.568c-1.75.37-3.292-1.263-2.942-3.115l.536-2.839c.097-.512.335-.983.684-1.352l2.914-3.086Z"
        clip-rule="evenodd"
      />
      <path
        fill-rule="evenodd"
        d="M19.846 4.318a2.148 2.148 0 0 0-.437-.692 2.014 2.014 0 0 0-.654-.463 1.92 1.92 0 0 0-1.544 0 2.014 2.014 0 0 0-.654.463l-.546.578 2.852 3.02.546-.579a2.14 2.14 0 0 0 .437-.692 2.244 2.244 0 0 0 0-1.635ZM17.45 8.721 14.597 5.7 9.82 10.76a.54.54 0 0 0-.137.27l-.536 2.84c-.07.37.239.696.588.622l2.682-.567a.492.492 0 0 0 .255-.145l4.778-5.06Z"
        clip-rule="evenodd"
      />
    </svg>
    """
  end

  def icon(%{name: "exclamation-circle"} = assigns) do
    ~H"""
    <svg class={@class} fill="none" viewbox="0 0 20 20" aria-hidden="true">
      <path
        stroke="currentColor"
        stroke-linecap="round"
        stroke-linejoin="round"
        stroke-width="2"
        d="M10 11V6m0 8h.01M19 10a9 9 0 1 1-18 0 9 9 0 0 1 18 0Z"
      />
    </svg>
    """
  end

  def icon(%{name: "info-circle"} = assigns) do
    ~H"""
    <svg class={@class} fill="currentColor" viewbox="0 0 20 20" aria-hidden="true">
      <path d="M10 .5a9.5 9.5 0 1 0 9.5 9.5A9.51 9.51 0 0 0 10 .5ZM9.5 4a1.5 1.5 0 1 1 0 3 1.5 1.5 0 0 1 0-3ZM12 15H8a1 1 0 0 1 0-2h1v-3H8a1 1 0 0 1 0-2h2a1 1 0 0 1 1 1v4h1a1 1 0 0 1 0 2Z" />
    </svg>
    """
  end

  def icon(%{name: "link"} = assigns) do
    ~H"""
    <svg class={@class} fill="none" viewbox="0 0 24 24" aria-hidden="true">
      <path
        stroke="currentColor"
        stroke-linecap="round"
        stroke-linejoin="round"
        stroke-width="2"
        d="M13.213 9.787a3.391 3.391 0 0 0-4.795 0l-3.425 3.426a3.39 3.39 0 0 0 4.795 4.794l.321-.304m-.321-4.49a3.39 3.39 0 0 0 4.795 0l3.424-3.426a3.39 3.39 0 0 0-4.794-4.795l-1.028.961"
      />
    </svg>
    """
  end

  def icon(%{name: "plus"} = assigns) do
    ~H"""
    <svg class={@class} fill="currentColor" viewbox="0 0 20 20" aria-hidden="true">
      <path
        clip-rule="evenodd"
        fill-rule="evenodd"
        d="M10 3a1 1 0 011 1v5h5a1 1 0 110 2h-5v5a1 1 0 11-2 0v-5H4a1 1 0 110-2h5V4a1 1 0 011-1z"
      />
    </svg>
    """
  end

  def icon(%{name: "refresh"} = assigns) do
    ~H"""
    <svg class={@class} fill="none" viewbox="0 0 24 24" aria-hidden="true">
      <path
        stroke="currentColor"
        stroke-linecap="round"
        stroke-linejoin="round"
        stroke-width="2"
        d="M17.651 7.65a7.131 7.131 0 0 0-12.68 3.15M18.001 4v4h-4m-7.652 8.35a7.13 7.13 0 0 0 12.68-3.15M6 20v-4h4"
      />
    </svg>
    """
  end

  def icon(%{name: "user-circle"} = assigns) do
    ~H"""
    <svg class={@class} fill="currentColor" viewbox="0 0 24 24" aria-hidden="true">
      <path
        fill-rule="evenodd"
        d="M12 20a7.966 7.966 0 0 1-5.002-1.756l.002.001v-.683c0-1.794 1.492-3.25 3.333-3.25h3.334c1.84 0 3.333 1.456 3.333 3.25v.683A7.966 7.966 0 0 1 12 20ZM2 12C2 6.477 6.477 2 12 2s10 4.477 10 10c0 5.5-4.44 9.963-9.932 10h-.138C6.438 21.962 2 17.5 2 12Zm10-5c-1.84 0-3.333 1.455-3.333 3.25S10.159 13.5 12 13.5c1.84 0 3.333-1.455 3.333-3.25S13.841 7 12 7Z"
        clip-rule="evenodd"
      />
    </svg>
    """
  end

  def icon(%{name: "youtube"} = assigns) do
    ~H"""
    <svg class={@class} fill="currentColor" viewbox="0 0 24 24" aria-hidden="true">
      <path
        fill-rule="evenodd"
        d="M21.7 8.037a4.26 4.26 0 0 0-.789-1.964 2.84 2.84 0 0 0-1.984-.839c-2.767-.2-6.926-.2-6.926-.2s-4.157 0-6.928.2a2.836 2.836 0 0 0-1.983.839 4.225 4.225 0 0 0-.79 1.965 30.146 30.146 0 0 0-.2 3.206v1.5a30.12 30.12 0 0 0 .2 3.206c.094.712.364 1.39.784 1.972.604.536 1.38.837 2.187.848 1.583.151 6.731.2 6.731.2s4.161 0 6.928-.2a2.844 2.844 0 0 0 1.985-.84 4.27 4.27 0 0 0 .787-1.965 30.12 30.12 0 0 0 .2-3.206v-1.516a30.672 30.672 0 0 0-.202-3.206Zm-11.692 6.554v-5.62l5.4 2.819-5.4 2.801Z"
        clip-rule="evenodd"
      />
    </svg>
    """
  end

  def icon(%{name: "hero-" <> _} = assigns) do
    ~H"""
    <span class={[@name, @class]} />
    """
  end

  def icon(%{name: "settings"} = assigns) do
    ~H"""
    <svg
      aria-hidden="true"
      xmlns="http://www.w3.org/2000/svg"
      height="32"
      viewBox="0 0 32 32"
      width="32"
      class="game-icon text-gray-800 dark:text-white hover:text-gray-500 dark:hover:text-gray-400"
      data-testid="icon-settings"
    >
      <path
        fill="currentColor"
        d="M26.8666 17.3372C26.918 16.9086 26.9523 16.4629 26.9523 16C26.9523 15.5371 26.918 15.0914 26.8494 14.6628L29.7466 12.3999C30.0038 12.1942 30.0724 11.8171 29.9181 11.5256L27.1752 6.77693C27.0037 6.46836 26.6437 6.3655 26.3351 6.46836L22.9236 7.83982C22.2036 7.29123 21.4493 6.84551 20.6093 6.50264L20.095 2.86827C20.0436 2.52541 19.7521 2.2854 19.4093 2.2854H13.9234C13.5806 2.2854 13.3063 2.52541 13.2548 2.86827L12.7405 6.50264C11.9005 6.84551 11.1291 7.30838 10.4262 7.83982L7.01469 6.46836C6.70611 6.34835 6.3461 6.46836 6.17467 6.77693L3.43175 11.5256C3.26031 11.8342 3.32889 12.1942 3.60318 12.3999L6.50039 14.6628C6.43182 15.0914 6.38039 15.5543 6.38039 16C6.38039 16.4457 6.41467 16.9086 6.48325 17.3372L3.58603 19.6001C3.32889 19.8058 3.26031 20.183 3.4146 20.4744L6.15752 25.2231C6.32896 25.5317 6.68896 25.6345 6.99754 25.5317L10.4091 24.1602C11.1291 24.7088 11.8834 25.1545 12.7234 25.4974L13.2377 29.1317C13.3063 29.4746 13.5806 29.7146 13.9234 29.7146H19.4093C19.7521 29.7146 20.0436 29.4746 20.0779 29.1317L20.5921 25.4974C21.4322 25.1545 22.2036 24.6916 22.9065 24.1602L26.318 25.5317C26.6266 25.6517 26.9866 25.5317 27.158 25.2231L29.9009 20.4744C30.0724 20.1658 30.0038 19.8058 29.7295 19.6001L26.8666 17.3372V17.3372ZM16.6663 21.143C13.8377 21.143 11.5234 18.8286 11.5234 16C11.5234 13.1714 13.8377 10.857 16.6663 10.857C19.495 10.857 21.8093 13.1714 21.8093 16C21.8093 18.8286 19.495 21.143 16.6663 21.143Z"
      >
      </path>
    </svg>
    """
  end

  def icon(%{name: "help"} = assigns) do
    ~H"""
    <svg
      aria-hidden="true"
      xmlns="http://www.w3.org/2000/svg"
      height="32"
      viewBox="0 0 32 32"
      width="32"
      class="game-icon text-gray-800 dark:text-white hover:text-gray-500 dark:hover:text-gray-400"
      data-testid="icon-help"
    >
      <path
        fill="currentColor"
        d="M15 24H17.6667V21.3333H15V24ZM16.3333 2.66666C8.97333 2.66666 3 8.63999 3 16C3 23.36 8.97333 29.3333 16.3333 29.3333C23.6933 29.3333 29.6667 23.36 29.6667 16C29.6667 8.63999 23.6933 2.66666 16.3333 2.66666ZM16.3333 26.6667C10.4533 26.6667 5.66667 21.88 5.66667 16C5.66667 10.12 10.4533 5.33332 16.3333 5.33332C22.2133 5.33332 27 10.12 27 16C27 21.88 22.2133 26.6667 16.3333 26.6667ZM16.3333 7.99999C13.3867 7.99999 11 10.3867 11 13.3333H13.6667C13.6667 11.8667 14.8667 10.6667 16.3333 10.6667C17.8 10.6667 19 11.8667 19 13.3333C19 16 15 15.6667 15 20H17.6667C17.6667 17 21.6667 16.6667 21.6667 13.3333C21.6667 10.3867 19.28 7.99999 16.3333 7.99999Z"
      >
      </path>
    </svg>
    """
  end

  def icon(%{name: "stats"} = assigns) do
    ~H"""
    <svg
      aria-hidden="true"
      xmlns="http://www.w3.org/2000/svg"
      height="24"
      viewBox="4 4 24 24"
      width="28"
      class="game-icon text-gray-800 dark:text-white hover:text-gray-500 dark:hover:text-gray-400"
      data-testid="icon-stats"
    >
      <path
        fill="currentColor"
        d="M21.3332 14.6667V4H10.6665V12H2.6665V28H29.3332V14.6667H21.3332ZM13.3332 6.66667H18.6665V25.3333H13.3332V6.66667ZM5.33317 14.6667H10.6665V25.3333H5.33317V14.6667ZM26.6665 25.3333H21.3332V17.3333H26.6665V25.3333Z"
      >
      </path>
    </svg>
    """
  end

  def icon(%{name: "jotto_logo"} = assigns) do
    ~H"""
    <svg width="150" height="70" viewBox="0 0 300 100" xmlns="http://www.w3.org/2000/svg">
      <defs>
        <style>
          .square {
            fill: var(--square-color, #eee);
          }
          .letter {
            fill: var(--letter-color, #111);
            font-size: 30px;
            font-family: sans-serif;
            font-weight: bold;
          }
          .dark .square {
            fill: var(--square-color, #212937);
          }
          .dark .letter {
            fill: var(--letter-color, #fff);
          }
        </style>
      </defs>

      <rect class="square" x="0" y="0" width="50" height="50" />
      <text class="letter" x="25" y="25" dominant-baseline="middle" text-anchor="middle">J</text>

      <rect class="square" x="50" y="20" width="50" height="50" />
      <text class="letter" x="75" y="45" dominant-baseline="middle" text-anchor="middle">O</text>

      <rect class="square" x="100" y="0" width="50" height="50" />
      <text class="letter" x="125" y="25" dominant-baseline="middle" text-anchor="middle">T</text>

      <rect class="square" x="150" y="20" width="50" height="50" />
      <text class="letter" x="175" y="45" dominant-baseline="middle" text-anchor="middle">?</text>

      <rect class="square" x="200" y="0" width="50" height="50" />
      <text class="letter" x="225" y="25" dominant-baseline="middle" text-anchor="middle">O</text>
    </svg>
    """
  end

  def icon(%{name: "flag"} = assigns) do
    ~H"""
    <svg
      class="w-6 h-6 text-red-600"
      aria-hidden="true"
      xmlns="http://www.w3.org/2000/svg"
      width="24"
      height="24"
      fill="currentColor"
      viewBox="0 0 24 24"
    >
      <path d="M13.09 3.294c1.924.95 3.422 1.69 5.472.692a1 1 0 0 1 1.438.9v9.54a1 1 0 0 1-.562.9c-2.981 1.45-5.382.24-7.25-.701a38.739 38.739 0 0 0-.622-.31c-1.033-.497-1.887-.812-2.756-.77-.76.036-1.672.357-2.81 1.396V21a1 1 0 1 1-2 0V4.971a1 1 0 0 1 .297-.71c1.522-1.506 2.967-2.185 4.417-2.255 1.407-.068 2.653.453 3.72.967.225.108.443.216.655.32Z" />
    </svg>
    """
  end

  def icon(%{name: "mine"} = assigns) do
    ~H"""
    <svg
      class="w-6 h-6 text-red-600"
      aria-hidden="true"
      xmlns="http://www.w3.org/2000/svg"
      width="24"
      height="24"
      fill="currentColor"
      viewBox="0 0 24 24"
    >
      <circle cx="12" cy="12" r="5" fill="currentColor" />
      <path d="M12 1v3M12 20v3M4.22 4.22l2.12 2.12M17.66 17.66l2.12 2.12M1 12h3M20 12h3M4.22 19.78l2.12-2.12M17.66 6.34l2.12-2.12" stroke="currentColor" stroke-width="2" stroke-linecap="round" />
    </svg>
    """
  end
end
