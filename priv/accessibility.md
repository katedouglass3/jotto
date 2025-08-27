## Accessibility

### Have Sufficient Contrast between Background and Foreground Colors

Low contrast between background and foreground colors makes text hard to read and can make the content of the page inaccessible for those with poor eyesight, color blindess, or visual impairments. According to accessibility guidelines, text should have a contrast ratio of at least 4.5:1 (or 3:1 for large-scale text).

In order to ensure there is sufficient contrast between text and background, set the text colors and background colors so that the text is at least 4.5x darker than the background. Below is an example of poor contrast followed by the fixed code in light mode:

```heex
<!-- Inorrect: Poor Contrast (4:1 ratio) -->
<p class="bg-gray-200 text-gray-800">Unreadable text</p>
<!-- Correct: Improved Contrast (4.5:1 ratio)-->
<p class="bg-gray-200 text-gray-900">Readable text</p>
```

In dark mode, the same rules and contrast ratios apply. The text color should be 4.5x lighter that the background color. Below is the above example adapted to include dark mode:

```heex
<p class="bg-gray-200 text-gray-900 dark:bg-gray-800 dark:text-gray-100"">Readable text in light and dark mode</p>
```

#### Sample from my code
In testing the accessibility of my code in lighthouse, I found that my table on my planets_live page had poor contrast in the head of the table in dark mode. Below is my improved code that passes all contrast accessibility standards.

```heex
<table class="w-full text-sm text-left rtl:text-right text-gray-500 dark:text-gray-400">
  <thead class="text-xs text-gray-700 uppercase bg-gray-50 dark:bg-gray-700 dark:text-gray-100">
    <tr>
      <th scope="col" phx-click="sort_by_id" class="px-6 py-3">{gettext("ID")}</th>
      <th scope="col" phx-click="sort_by_name" class="px-6 py-3">
        {gettext("Planet Name")}
        <%= if @sort_order == :asc and @sort_by == :name do %>
          ▲
        <% else %>
          <%= if @sort_order == :desc and @sort_by == :name do %>
            ▼
          <% end %>
        <% end %>
      </th>
      <th scope="col" phx-click="sort_by_distance" class="px-6 py-3">
        {gettext("Distance")}
        <%= if @sort_order == :asc and @sort_by == :distance do %>
          ▲
        <% else %>
          <%= if @sort_order == :desc and @sort_by == :distance do %>
            ▼
          <% end %>
        <% end %>
      </th>
      <th scope="col" phx-click="sort_by_orbital_period" class="px-6 py-3">
        {gettext("Orbital Period")}
        <%= if @sort_order == :asc and @sort_by == :orbital_period do %>
          ▲
        <% else %>
          <%= if @sort_order == :desc and @sort_by == :orbital_period do %>
            ▼
          <% end %>
        <% end %>
      </th>
    </tr>
  </thead>
  <tbody>
    <%= for planet <- @planets do %>
      <tr class="bg-white border-b dark:bg-gray-800 dark:border-gray-700 border-gray-200 hover:bg-gray-50 dark:hover:bg-gray-600">
        <td class="px-6 py-4">{planet.id}</td>
        <td class="px-6 py-4">{planet.name}</td>
        <td class="px-6 py-4">{planet.distance}</td>
        <td class="px-6 py-4">{planet.orbital_period}</td>
      </tr>
    <% end %>
  </tbody>
</table>
```

### Image Elements Should Have [alt] Attributes
Any non-decorative images on a website should have alt text. Alt text is important for a few reasons, the first being it allows people who use screen readers to get the same information out of an image as someone looking at it. Alt text is also what appears if an image fails to load and is used for SEO purposes.

The descriptions should be short, yet detailed enough so people can understand the importance or function of the image within the context of the page. To give an image alt text, include the alt tag followed by the desired alt text as shown below:

```heex
<img src="nike_logo.png" alt="Black Nike Swoosh Logo">
```

If an image is decorative, the alt text should be left empty so that screen readers know to ignore the image. Here is an example of a decorative image:

```heex
<!-- Discern -->
<p class="bg-gray-200 text-gray-800">Unreadable text</p>
<!-- Correct: Improved Contrast (4.5:1 ratio)-->
<img src="decorative_img.png" alt="">
```

#### Sample from my code
Below is an example of an image on my home page and its alt text.

```heex
<img
  class="rounded-3xl border-2 border-sky-500 shadow-md"
  src={~p"/images/puppies/smittyshayne.jpg"}
  alt={gettext("A larger yellow lab golden mix and a smaller black lab golden mix curled up together on a gray dog bed in a kitchen.")}
  width="275"
  height="auto"
  style="margin: 10px; margin-top: 40px; align-self: flex-start"
/>
```

### Links Have a Discernible Name
All links (including images, buttons, and icons that are used as links) must have discernible names that provide the location or purpose of the link. Screen readers will default to reading the entire full URL if no discernible name is specified, making the navigation to the link relatively inaccessible.

For typical links or buttons, discernible names can be specified using the inner blocks of the html tags.
```heex
<!-- Discernible Link -->
<a href="some_link.com">Discernible Name</a>
<!-- Discernible Link for a Button -->
<button href={"some_link.com"}>Discernible Name</button>
```

For images and icons that don't have alternative visual text, you can specify a discernible name using the aria-label tag as shown below.

```heex
<button href="some_link.com" aria-label="Discernible Text">{some_icon}</button>
```

#### Sample from my code
A page for my final project has icons that patch to links in order to open a modal. I had to add an aria-label to ensure these links are discernible for screen readers.

```heex
<.button
  type="button"
  icon="stats"
  color="none"
  size="none"
  patch={~p"/jotto/stats"}
  aria-label="Check stats for daily Jotto"
>
</.button>
<.button
  type="button"
  icon="help"
  color="none"
  size="none"
  patch={~p"/jotto/help"}
  aria-label="Learn how to play Jotto"
>
</.button>
<.button
  type="button"
  icon="settings"
  color="none"
  size="none"
  patch={~p"/jotto/settings"}
  aria-label="Jotto Settings"
>
</.button>
```

### List Items are Contained Within Parent Elements
All ```<li>``` elements must be contained in a ```<ul>``` or ```<ol>```. This is an important standard for improving upon hte navigation of the page for a screen reader. When users come to a list, the screen reader notifies them and tells them how many items are in the list. When there is no parent wrapper, the screen reader cannot inform the user they have reached a list, making the page harder to navigate.

A proper list is shown below using ```<ul>``` tags and ```<li>``` tags.

```heex
<ul>
  <li>Coffee</li>
  <li>Tea</li>
  <li>Milk</li>
</ul>
```

#### Sample from my code
My bio page has an example of a list with the correct format using ```<ul>``` and ```<li>``` tags.

```heex
<h2 class="ml-2 text-2xl font-bold text-gray-900 md:text-3xl lg:text-4xl">
  Best Restaurant Deals:
</h2>
<ul class="list-disc ml-8 space-y-1">
  <li>Applebee's Half-Priced Apps</li>
  <li>Buffalo Wild Wings BOGO wings Tuesdays and Thursdays</li>
  <li>Texas Roadhouse's Rolls</li>
  <li>Sushihanna's Miso Soup</li>
  <li>Wendy's 4 for 4</li>
  <li>McDonald's Dollar Menu</li>
</ul>
```

### ```<html>``` Element has a ```<lang>``` Attribute
The root html element on your page should specify the primary language of the content of the page. Screen readers have different sound libraries for each language and use the lang attribute to determine which sound library to use. If the lang attribute is not set, screen readers default to the user's default language which can cause mispronunciations and/or strange accents.

The lang attribute is set inside the html tag as shown below.
```heex
<html lang="en">
  <!--document head and body-->
</html>
```

For pages that may have multiple languages within the same page, you can specify the language of an element within the main body as shown below.
```heex
<p>Hello in English <span lang="es"> y hola en español </span></p>
```

#### Sample from my code
I set the lang attribute in my root html layout which is shown below. This layout is used across the website on everypage, meaning every page has the ```lang="en"``` attribute.

```heex
<!DOCTYPE html>
<html lang="en" class="[scrollbar-gutter:stable]">
  <head>
    <meta charset="utf-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1" />
    <meta name="csrf-token" content={get_csrf_token()} />
    <.live_title default="App" suffix=" · Phoenix Framework">
      {assigns[:page_title]}
    </.live_title>
    <link phx-track-static rel="stylesheet" href={~p"/assets/app.css"} />
    <script defer phx-track-static type="text/javascript" src={~p"/assets/app.js"}>
    </script>
  </head>
  <body class="bg-gray-100 dark:bg-gray-900">
    <ul class="relative z-10 flex items-center gap-4 px-4 sm:px-6 lg:px-8 justify-end">
      <%= if @current_user do %>
        <li class="text-[0.8125rem] leading-6 text-gray-900 dark:text-gray-300">
          {@current_user.email}
        </li>
        <li>
          <.link
            href={~p"/users/settings"}
            class="text-[0.8125rem] leading-6 text-gray-900 dark:text-gray-300 font-semibold hover:text-gray-700 dark:hover:text-gray-500"
          >
            {gettext("Settings")}
          </.link>
        </li>
        <li>
          <.link
            id="logout-button"
            href={~p"/users/log_out"}
            method="DELETE"
            class="text-[0.8125rem] leading-6 text-gray-900 dark:text-gray-300 font-semibold hover:text-gray-700 dark:hover:text-gray-500"
            phx-hook="LogoutButton"
          >
            {gettext("Logout")}
          </.link>
        </li>
      <% else %>
        <li>
          <.link
            href={~p"/users/register"}
            class="text-[0.8125rem] leading-6 text-gray-900 dark:text-gray-300 font-semibold hover:text-gray-700 dark:hover:text-gray-500"
          >
            {gettext("Register")}
          </.link>
        </li>
        <li>
          <.link
            href={~p"/users/log_in"}
            class="text-[0.8125rem] leading-6 text-gray-900 dark:text-gray-300 font-semibold hover:text-gray-700 dark:hover:text-gray-500"
          >
            {gettext("Log in")}
          </.link>
        </li>
      <% end %>
    </ul>
    {@inner_content}
  </body>
</html>
```

### Touch Targets Have Sufficient Size and Spacing
Any touch targets such as buttons or links should be 24px by 24px large or leave sufficient space in order to be easily activated without accidentally activating an adjacent target. This is especially relevant for people using touch screens, people using devices in shaking environments, and for people with mobility impairments.

Button sizes and margins can be set using tailwind CSS styling within the class attribute as shown below.

```heex
<!-- Too Small Button -->
<button class="p-1">Click Me</button>
<!-- Adequate Size Button -->
<button class="p-6">Click Me</button>
```

Links can also be made larger by setting font size or padding.

```heex
<!-- Links can be made larger too -->
<a href="#" class="inline-block text-lg p-3">Learn More</a>
```

#### Sample from my code
A page for my project has three icon buttons placed in a close vicinity of each other. I ensured each button was sufficiently large as discussed in more detail below as well as added some spacing between each button using ```space-x-3```.

```heex
<div class="flex items-center justify-end space-x-3">
  <.button
    type="button"
    icon="stats"
    color="none"
    size="none"
    patch={~p"/jotto/stats"}
    aria-label="Check stats for daily Jotto"
  >
  </.button>
  <.button
    type="button"
    icon="help"
    color="none"
    size="none"
    patch={~p"/jotto/help"}
    aria-label="Learn how to play Jotto"
  >
  </.button>
  <.button
    type="button"
    icon="settings"
    color="none"
    size="none"
    patch={~p"/jotto/settings"}
    aria-label="Jotto Settings"
  >
  </.button>
  <!-- Additional Code -->
```

The icons that are listed above are shown below. All of the icons are 32px by 32px as shown in the height, width, and viewbox of each svg file and therefore are sufficiently large.

```heex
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
```


### Heading Elements in Sequentially-Descending Order
All headings on a page should be meaningful and in sequentially-descending order. One way someone using a screen reader navigates a page is by moving through the headers. When accessing a header, the screen reader reads the heading level and then the text. When headings are out of order, the navigation of the page becomes confusing and inaccessible. Additionally, heading tags should only be assigned to text that should actually be a header. If there is no additional text to expand upon, the text is likely not a header.

Each page should have a main header which uses the ```<h1>``` tag. Then, your typical headings should use with the ```<h2>``` tag. Any subheadings of a heading should increase in number. There are up to 6 levels of headings available (```<h1>``` to ```<h6>```).
```heex
<h1>Main Page Topic</h1>
   <h2>Sub Topic 1</h2>
      <h3>Sub Topic of Sub Topic 1</h3>
        <p>Text about the h3 header</p>
      <h3>Another Sub Topic of Sub Topic 1</h3>
        <p>Text about the other h3 header</p>
   <h2>Sub Topic 2</h2>
      <p>Text about sub topic 2</p>
```
#### Sample from my code
Below is a snippet of code from my original home page. The page has a main header as well as two level 2 headers.

```heex
<h1 class="text-4xl font-extrabold text-gray-900 md:text-5xl lg:text-6xl dark:text-gray-100">Kate Douglass</h1>

<div class="text-gray-900 dark:text-gray-100">
  <div class="grid grid-cols-2">
    <div class="flex flex-col space-y-10 mx-4">
      <h2>About Me</h2>
      <p>
        My name is Kate Douglass and I am a Computer Sceince & Engineering Major graduating from Bucknell in 2025. At Bucknell, I am president of the Association for Computing and Machinery - Women, a captain of the women's club basketball team, and a member of the women's club soccer team.
      </p>
      <p>
        Outside of Bucknell, one of my passions is raising Seeing Eye puppies. My family and I are currently raising our 8th and 9th puppy. This has been one of the most reqarding organizations I have been apart of since I joined over 8 years ago.
      </p>
    </div>
    <div class="ml-4 bg-sky-500/50 border-2 border-sky-500 rounded-md outline-2 drop-shadow-lg">
      <h2 class="ml-2 text-2xl font-bold text-gray-900 md:text-3xl lg:text-4xl">
        Best Restaurant Deals:
      </h2>
      <ul class="list-disc ml-8 space-y-1">
        <li>Applebee's Half-Priced Apps</li>
        <li>Buffalo Wild Wings BOGO wings Tuesdays and Thursdays</li>
        <li>Texas Roadhouse's Rolls</li>
        <li>Sushihanna's Miso Soup</li>
        <li>Wendy's 4 for 4</li>
        <li>McDonald's Dollar Menu</li>
      </ul>
    </div>
  </div>
</div>
```
