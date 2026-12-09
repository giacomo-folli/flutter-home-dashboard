# Flutter Home Dashboard

A small Flutter project for exploring basic app UI and state management.

## What it is

This is a simple smart-home dashboard prototype. It focuses on composing a single screen with reusable widgets, local UI state, and a few common Flutter packages.

## Features

- Smart-home dashboard with a welcome card and device grid
- Toggle devices on/off with local state updates
- Online device count derived from enabled devices
- Simple UI components: welcome card, device tile, and menu bottom sheet
- Notification feedback when a device is toggled (`flutter_notie`)
- Custom font styling via `google_fonts`

## Project structure

```text
lib/
  main.dart                  # App entry point
  pages/home_page.dart       # Main dashboard screen and local state
  components/
    welcome_card.dart        # Welcome/header card
    smart_device_box.dart    # Device tile with on/off switch
    menu_drawer.dart         # Menu content shown in a bottom sheet
  icons/                     # Device icon assets
test/
  widget_test.dart           # Widget test scaffold
```

## Getting started

### Prerequisites

- [Flutter SDK](https://docs.flutter.dev/get-started/install) compatible with Dart `^3.7.2`

### Run locally

Create a local `.env` from the template and replace its placeholder values with
your Supabase project URL and anon key:

```bash
cp .env.example .env
```

`.env` is ignored by git and should not be committed.

```bash
flutter pub get
flutter run
```

### Run tests

```bash
flutter test
```

## Notes

This repository is intended as a learning/exploration project, not a production smart-home app.
