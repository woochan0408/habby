# Habby Proposal v1

## One-Line Definition

Habby is an app for clearing thoughts, growing tiny habits, and growing together with Habby.

## Target User

People who want to organize a busy mind and gently design their day.

## Core Philosophy

- Zero stress: the app never pressures the user.
- Tiny habits: every routine should feel small enough to start.
- Designing the day: repeated small rituals shape the day.
- Value of consistency: some rewards should only come from showing up over time.

## Personas

### Lee Ji-eun, 22, University Student

Ji-eun studies social science in Seoul while balancing part-time work. Assignments, group projects, and shifts keep her mind crowded. She has tried todo apps and diaries, but large lists and daily writing expectations became stressful.

She wants to choose what matters today, feel small wins, and record her day in a gentle, pretty UI.

### Kim Do-hyun, 26, Job Seeker

Do-hyun lives alone in Seoul and is preparing for new graduate recruitment. He has endless resumes, aptitude tests, NCS prep, and interviews. Todo tools and productivity challenges make him compare himself to others and feel worse.

He wants to pick only two or three real focus items, prevent burnout with small routines, and unload thoughts without a long diary.

## UI Concept

The main screen uses an idle-character layout where Habby is the emotional center.

- Top: date and passion currency.
- Upper middle: Today's Big 3 blocks.
- Center: Habby character, growth, decoration, and mood.
- Lower middle: today's habits and trash can.
- Bottom: navigation bar.

Design should prioritize emotional attachment over information density. The visual language is minimal, spacious, flat, and based on line illustration.

## MVP Features

- Big 3: brainstorm freely, choose three blocks, move the rest to trash todo.
- Five default habit tools:
  - One-line intention.
  - Five-minute meditation.
  - Twenty-five-minute reading.
  - Three gratitudes.
  - Three-line diary.
- Custom habits with a generic UI.
- Trash can with todo, emotion, and worry categories.
- Habby character with one base character and three light growth stages.
- Passion currency.
- Local market for decoration items.
- Gentle onboarding with skippable steps.

## Technical Direction

- Flutter and Dart for iOS and Android.
- Local-first MVP with no backend.
- Drift for SQLite persistence.
- Riverpod for state management.
- flutter_local_notifications for local reminders.
- Feature-first folder structure.

## Deferred Decisions

- Initial decoration item categories.
- Passion reward balancing.
- Success metrics.
- Development milestones.
- Phase 2 account, sync, backup, paid currency, and online market features.

