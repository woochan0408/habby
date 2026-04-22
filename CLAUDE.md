# Habby Agent Guide

## Product North Star

Habby is a gentle local-first Flutter app for clearing thoughts, growing tiny habits, and growing together with a small character named Habby.

The app should feel like a quiet companion, not a productivity manager.

## Core Rules

- Never add pressure, punishment, comparison, or public competition.
- Keep Big 3 as three equal focus blocks. Do not introduce ranking unless the product direction changes.
- Treat trash as release. Copy should frame it as giving thoughts to Habby or letting time clear them.
- Habby is the emotional center of the main screen.
- Prefer small, complete habit tools over generic checkboxes.
- Keep MVP local-first. Do not introduce backend, auth, sync, or paid currency without an explicit product decision.

## Technical Direction

- Framework: Flutter and Dart.
- State management target: Riverpod.
- Local DB target: Drift over SQLite.
- Notifications target: flutter_local_notifications.
- Structure: feature-first under `lib/features`.

## MVP Feature Areas

- `big3`: brainstorming and today's three equal focus blocks.
- `habits`: five default mini tools and custom habit support.
- `trash`: todo, emotion, and worry release flows.
- `habby`: character state, growth, and decoration.
- `market`: local-only item purchase and equipment.
- `onboarding`: gentle skippable first-run flow.

## Development Style

- Keep changes small and verifiable.
- Add tests for real behavior before implementing it.
- Preserve the calm visual tone: roomy layout, flat shapes, line-illustration feel, and friendly Korean copy.
- Avoid premature architecture. Add Drift, Riverpod, and routing when the first real feature needs them.

