# Jotto Final Project

The project is deployed here (https://eg.bucknell.edu/csci379-25s-n/).

The video stepping through the project and many of its components can be found here (https://drive.google.com/file/d/12hJSKq1kZdb6HdgECtfhVlcn-1bFIuV0/view?usp=drive_link)

## Must Haves
  * Live View Based Authentication is present and the daily jotto game is protected.
  * The two player game has live view real time event sending and page updates
  * I have made the following 5 components: Letter Toggle, Tabs, Copy Field, Card, and a Jotto Input
  * Transition animations are present for all modals, my menu dropdown in my navbar, and the dropdown in the help modal on the main page.
  * Dark mode and mobile first philosophy is present/utilized throughout
  * The User is an existing 1:n associative schema that I am using. The daily jotto uses an n:m associative schema and belongs to user

## Additional Choices
  * Internationalization: Everything is translated to Spanish except for the word base - words must be 5 letters and therefore you cannot translate easily mid game
  * JSON ETS Database: the 5 letter word database is a JSON file that is loaded into an ETS database
  * Embedded Schemas: the two player jotto game utilizes an embedded schema
  * Displaying fancy charts: every page has a stats modal that uses a charts.js chart

## Further Explanation of Custom Components
  * The letter toggle component is my favorite because I made that one completely from scratch. It is also the most relevant to the game play.
  * The copy field component is very cool and utilized an existing flowbite component.
  * The jotto input is also very important to the game play. The component itself is tacked onto the input component. It utilizes hooks to transition between letters and then between words.
  * The tabs component is a pretty common component that I implemented based on existing tailwind. It works well into the mobile first development of the two player game play.
  * The card component is another basic component that I implemented. I think it does a lot visually for the main page as well as the user pages.
