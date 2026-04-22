# Habby Flutter Starter Implementation Plan

> **For agentic workers:** REQUIRED SUB-SKILL: Use superpowers:subagent-driven-development (recommended) or superpowers:executing-plans to implement this plan task-by-task. Steps use checkbox (`- [ ]`) syntax for tracking.

**Goal:** Build the first local Flutter foundation for Habby.

**Architecture:** Generate a standard Flutter app, then keep the first custom code small: app root, shared theme, and a home screen shell that reflects the proposal. Product docs and agent guidance live at the repository root and under `docs`.

**Tech Stack:** Flutter, Dart, Material 3, local-first MVP direction with future Drift and Riverpod.

---

### Task 1: Environment And Repository Setup

**Files:**
- Modify: `.git/config`
- Create: generated Flutter project files

- [x] Install Flutter with Homebrew using `brew install --cask flutter`.
- [x] Initialize local Git repository on `main`.
- [x] Add `origin` remote as `https://github.com/woochan0408/habby.git`.
- [x] Generate Flutter project in the repository root with `flutter create --project-name habby --org com.woochan0408 --platforms=ios,android .`.
- [x] Run `flutter --version` and `flutter doctor -v` to record environment status.

### Task 2: Product And Agent Documentation

**Files:**
- Create: `docs/product/proposal-v1.md`
- Create: `docs/superpowers/specs/2026-04-22-habby-flutter-starter-design.md`
- Create: `docs/superpowers/plans/2026-04-22-habby-flutter-starter.md`
- Create: `CLAUDE.md`
- Create: `README.md`

- [x] Save condensed proposal content in `docs/product/proposal-v1.md`.
- [x] Save starter design in `docs/superpowers/specs/2026-04-22-habby-flutter-starter-design.md`.
- [x] Save this implementation plan in `docs/superpowers/plans/2026-04-22-habby-flutter-starter.md`.
- [x] Add `CLAUDE.md` with Habby product rules and AI-agent coding guidance.
- [x] Add `README.md` with overview and setup commands.

### Task 3: App Shell

**Files:**
- Modify: `lib/main.dart`
- Create: `lib/app/habby_app.dart`
- Create: `lib/shared/theme/habby_theme.dart`
- Create: `lib/features/home/presentation/home_screen.dart`
- Create: initial feature directories
- Modify: `test/widget_test.dart`

- [x] Update `lib/main.dart` to run `HabbyApp`.
- [x] Create `HabbyApp` as a Material 3 root.
- [x] Create `HabbyTheme` with a warm, calm, non-monochrome palette.
- [x] Create `HomeScreen` with the proposal's home hierarchy.
- [x] Update widget test to assert the home shell renders key labels.

### Task 4: Verification

**Files:**
- No direct file changes

- [x] Run `dart format .`.
- [x] Run `flutter analyze`.
- [x] Run `flutter test`.
- [x] Run `git status --short`.
