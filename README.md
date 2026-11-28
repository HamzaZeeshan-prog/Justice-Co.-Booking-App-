# Justice & Co. Booking App (Task 1)

A Flutter mobile prototype for **Justice & Co. Law Associates**. Task 1 creates the foundation of the appointment-booking app: a JSON-backed lawyer list and navigation to a selected lawyer's profile.

## Completed in this task

- Flutter project structure and Material 3 theme
- `Lawyer` Dart model
- `assets/data/lawyers.json` with five sample lawyers
- Home screen showing a `ListView` of lawyer cards
- Navigation using `Navigator.push` and `MaterialPageRoute`
- Detail screen receiving and displaying the selected `Lawyer` object
- Placeholder **Start Booking** button for Task 2

## Project structure

```text
lib/
  main.dart
  models/lawyer.dart
  services/lawyer_repository.dart
  screens/home_screen.dart
  screens/lawyer_detail_screen.dart
assets/data/lawyers.json
test/widget_test.dart
```

## Prerequisites

- Flutter SDK (stable channel)
- Android Studio emulator, a physical Android device, or Chrome for web testing
- VS Code with Flutter and Dart extensions (recommended)

## Run locally

```bash
git clone <your-github-repository-url>
cd justice_co_booking
flutter create .
flutter pub get
flutter run
```

To confirm your Flutter installation first:

```bash
flutter doctor
```

## Test

```bash
flutter test
```

## Navigation flow

1. `HomeScreen` requests lawyers from `LawyerRepository`.
2. The repository loads and parses `assets/data/lawyers.json`.
3. The screen renders one `LawyerCard` per lawyer.
4. On a card tap, `Navigator.push` opens `LawyerDetailScreen(lawyer: lawyer)`.
5. The detail screen uses that passed object to display the correct name, specialty, bio, and experience.

## Task 1 verification checklist

- [ ] App builds without errors
- [ ] At least 5 lawyer cards appear
- [ ] Each card opens its corresponding lawyer profile
- [ ] The profile shows lawyer name and specialty
- [ ] Back button returns to the lawyer list

## Next task

Task 2 will add date/time-slot selection, booking state management, and a booking confirmation screen.

