# Habby Flutter Starter Design

## Goal

Create the first Flutter project foundation for Habby so future AI-agent sessions can build from a clear product philosophy, local-first technical direction, and feature-first structure.

## Scope

This starter does not implement the full MVP. It creates a clean Flutter app shell, captures the proposal in project docs, adds lightweight agent guidance, and prepares the initial feature folders for the MVP areas.

## Architecture

The app will use a feature-first Flutter structure under `lib/features`. Shared design primitives and routing live under `lib/app` and `lib/shared`.

The first executable UI is a calm Habby home shell showing the main layout hierarchy from the proposal: date/currency, Big 3, central Habby, habits, trash can, and navigation. This gives the next development session a visible product direction without locking complex behavior too early.

## Initial File Structure

- `docs/product/proposal-v1.md`: condensed product proposal source of truth.
- `CLAUDE.md`: agent collaboration rules and product constraints.
- `README.md`: project overview and local setup notes.
- `lib/main.dart`: app entry point.
- `lib/app/habby_app.dart`: root Material app.
- `lib/features/home/presentation/home_screen.dart`: first home screen shell.
- `lib/shared/theme/habby_theme.dart`: initial colors and typography.
- `lib/features/*`: folders for Big 3, habits, trash, market, onboarding, and Habby character.

## Design Principles

- Habby is the protagonist of the home screen.
- Stress-reducing copy and flows are preferred over productivity pressure.
- Big 3 should never imply ranked priority.
- Trash is a positive release action, not a punishment.
- The MVP stays local-first; no server assumptions are introduced.

## Data and State

This starter keeps state in static demo values. Drift and Riverpod dependencies can be added in the next task when the first real behavior is implemented with tests.

## Testing

The starter keeps the generated Flutter widget test and updates it to verify that the Habby app shell renders the key home labels. Verification should run `flutter test` and `flutter analyze`.

## Known Constraints

Flutter is not initially installed in the local environment, so setup includes installing the Flutter SDK before project creation. GitHub CLI auth is currently invalid; pushing to GitHub requires re-authentication after local setup.
