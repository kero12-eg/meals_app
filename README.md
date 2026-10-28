# Meals App 🍽️

A Flutter mobile app for creating and browsing a personal collection of meals. Each meal can include a title, image URL, rating, preparation time, and description. Saved meals are stored locally on the device using SQLite.

## Screenshots

| Home | Add Meal |
|---|---|
| ![Home screen](screenshots/home-screen.jpg) | ![Add meal screen](screenshots/add-meal.jpg) |

| Onboarding | Meal Details |
|---|---|
| ![Onboarding screen](screenshots/onboarding-next.jpg) | ![Meal details screen](screenshots/meal-details.jpg) |

## Features

- **Onboarding flow:** Introductory carousel with Next and Skip actions.
- **First-run state:** `SharedPreferences` remembers whether onboarding has been completed.
- **Meal collection:** Displays saved meals in a two-column grid.
- **Add a meal:** Form fields for title, image URL, rating, time, and description, with required-field validation.
- **Meal details:** Tap a meal card to view its image, title, time, rating, and description.
- **Local persistence:** SQLite stores meal records on the device.
- **Navigation:** Named routes are managed with `go_router`.
- **Responsive sizing:** `flutter_screenutil` is used for screen-based layout measurements.

## Tech Stack

- Flutter and Dart
- SQLite with `sqflite` and `path`
- `shared_preferences`
- `go_router`
- `flutter_screenutil`
- `carousel_slider` and `dots_indicator`
- `google_fonts` (Inter typography)

## Getting Started

### Requirements

- Flutter SDK compatible with the Dart SDK constraint in `pubspec.yaml` (`^3.11.4`)
- Android Studio or another configured Flutter development environment

### Run locally

1. Clone this repository.
2. Open the project directory in a terminal.
3. Fetch dependencies:

   ```bash
   flutter pub get
   ```

4. Connect an emulator or device, then run:

   ```bash
   flutter run
   ```

> Keep the project's `assets/images/` directory in place. It is declared in `pubspec.yaml` and contains image assets used by the app. Meal photos are loaded from the image URLs entered in the form, so an internet connection is needed to load those remote images.

## Project Structure

```text
lib/
├── Core/
│   ├── DB/                 # SQLite helper and meal data model
│   ├── Networking/         # Networking-related files
│   ├── Routing/            # App route definitions and GoRouter setup
│   └── Styling/            # Theme, colors, text styles, and spacing
├── Feature/
│   ├── AddMealScreen/      # Add-meal form and reusable form widgets
│   ├── DetailsScreen/      # Meal details screen
│   ├── MainScreen/         # Saved meals grid
│   └── OnBoardingScreen/   # Onboarding flow and carousel widgets
└── main.dart               # App entry point
```

## Data Storage

Meal records are stored locally in a SQLite table named `tasks`. The current form saves the meal title, image URL, rating, time, and description. This is local device storage; the project code provided does not implement cloud synchronization.

## Screenshots Folder

The `screenshots/` directory contains app captures used by this README. These are separate from the runtime assets under `assets/images/`.
