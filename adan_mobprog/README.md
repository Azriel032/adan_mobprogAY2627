# Adan Facebook

## Lab Activity 2: Discussion

The feed uses one list of post data to build each post card. Each entry supplies its author, content, like count, date, and whether it has an image. This keeps the ten posts consistent and makes it clear which posts show an image or a placeholder.

The notifications screen follows the same approach: a list of notification data builds twenty rows with the notification widget. The list is scrollable, so all rows remain accessible on a phone screen.

The enhancements add a title that follows the selected page, Home, Notifications, and Profile navigation items, the Adan Facebook app name, and a teal and cream palette in `constants.dart`. The main challenge was keeping repeated feed and notification layouts consistent while showing different values. Small data lists and reusable widgets addressed this without adding extra packages or unrelated features.
