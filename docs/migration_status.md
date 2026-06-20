# Migration Status

## Current Phase

Phase 1: foundation setup.

This v2 workspace starts as a clean Flutter project. The first migration slice creates the architecture skeleton and app startup flow before old screens are moved over.

## SDK Policy

Use the latest stable Flutter and Dart SDK available for development.

The local project was generated with Dart `3.9.2`, so the current minimum SDK remains `>=3.9.2 <4.0.0` until the local Flutter SDK is upgraded and dependency resolution is refreshed. Do not use experimental language features or beta SDK assumptions in app code.

## Completed

- Created Stacked-oriented folders under `lib/app`, `lib/core`, `lib/services`, and `lib/ui`.
- Added architecture dependencies to `pubspec.yaml`.
- Added secure token storage boundary.
- Added API client boundary.
- Added authentication service boundary.
- Added manual route and service locator scaffolding.
- Replaced the generated counter screen with startup/front/login shell views.

## Next

- Run `flutter pub get` after confirming the local Flutter SDK is healthy.
- Replace the manual locator/router with generated Stacked files if desired.
- Start Phase 2 by wiring real login API behavior and bringing over the original login UI.
- Then migrate student/instructor home flows one at a time.

