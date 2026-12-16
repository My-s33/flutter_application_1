# Café Ghyouf ☕

A Flutter café application developed as part of Assignment 3 – Navigation and State Management.

## Project Overview

Café Ghyouf is a simple café application that allows users to browse products, view product details, manage favorites, and navigate between different screens.

## Features

- **Home Screen:** Main screen with navigation shortcuts.
- **Profile Screen:** Displays user profile information.
- **Catalog Screen:** Displays café products using ListView and GridView.
- **Registration Screen:** Provides the registration interface.
- **Favorites Screen:** Displays products added to favorites.
- **Detail Screen:** Shows product information and allows users to delete items.
- **Navigation Drawer:** Provides navigation between the main screens.
- **Bottom Navigation Bar:** Allows quick navigation between sections.
- **Dark and Light Theme:** Supports theme switching.
- **Favorites Counter:** Displays the number of favorite items using a Badge.

## Navigation Structure

The application includes the following screens:

1. Home
2. Profile
3. Catalog
4. Registration
5. Favorites
6. Product Details

Navigation between the main screens is handled using the BottomNavigationBar and AppDrawer.

Product details are opened using `Navigator.push()` and `MaterialPageRoute`.

The application uses `Navigator.pop()` to return to the previous screen and pass results when needed.

## Navigation Map

- Home → Profile, Catalog, Registration, Favorites
- Drawer / Bottom Navigation Bar → Profile, Catalog, Registration, Favorites
- Catalog → Product Details (`Navigator.push`)
- Favorites → Product Details (`Navigator.push`)
- Product Details → Delete Dialog → returns `true` / `false` to the previous list

## State Management

### Version 1 – Lifted State

In the first version, the favorites state is managed by a parent StatefulWidget.

The parent passes the data and callback functions to child screens.

### Version 2 – ChangeNotifier

In the second version, favorites management is moved into a separate `FavoritesModel` class that extends `ChangeNotifier`.

The application uses `ListenableBuilder` to listen for changes and update the interface automatically.

This approach makes state management more organized and allows multiple screens to share the same favorites data.

## What Changed and Why

In Version 1, the parent widget owned the favorites list and passed data and callbacks down through several widgets.

In Version 2, `FavoritesModel` holds the list and calls `notifyListeners()` after each change.

This removes the need for passing callbacks through several widgets, and the screens and favorites badge stay in sync automatically.

## Product Details and Dialog

The Detail Screen receives a product object through its constructor.

When the user selects Delete Item, an AlertDialog asks for confirmation.

- Cancel returns `false`.
- Delete returns `true`.

The result is returned to the previous screen using `Navigator.pop()`, and the favorites list is updated when deletion is confirmed.

## Screenshots

### Home Screen

![Home Screen](screenshots/Home%20Screen.png)

### Navigation Drawer

![Navigation Drawer](screenshots/Navigation%20Drawer.png)

### Bottom Navigation Bar

![Bottom Navigation Bar](screenshots/Bottom%20Navigation%20Bar.png)

### Favorites Screen

![Favorites Screen](screenshots/Favorites%20Screen.png)

### Product Details

![Product Details](screenshots/Product%20Details.png)

### Delete Confirmation Dialog

![Delete Confirmation Dialog](screenshots/Delete%20Confirmation%20Dialog.png)

## Technologies Used

- Flutter
- Dart
- Material Design 3
- ChangeNotifier
- ListenableBuilder
- Navigator
- Git and GitHub

## How to Run

1. Clone or download the repository.
2. Open the project in VS Code or Android Studio.
3. Run:

```bash
flutter pub get
```

4. Start an emulator or connect a device.
5. Run:

```bash
flutter run
```

## Git Tags

The project includes the following Git tags:

- `a3-lifted-state`
- `a3-changenotifier`

These tags identify the two state-management versions of the assignment.

## Author

Café Ghyouf – Flutter Assignment 3