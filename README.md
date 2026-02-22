# Daily Planner (iOS SwiftUI)

A SwiftUI iOS app inspired by your paper planner layout.

## Features implemented
- App name: **Daily Planner**
- Multi-tab interface:
  - Overview
  - Individual tabs for Top Priorities, Calls & Emails, Personal To-Do, Daily To-Do List, Daily Schedules, Appointments
  - Wellness tab for food, water, health, finance, notes, day rating
- Pop-up input using sheet-based entry in each individual section tab
- Horizontal date scroller (day/month/year context) to jump to previous/next dates
- Date-specific daily data storage
- Incomplete task **rollover** option to next day
- Overview screen displaying all sections and summary blocks:
  - Top priority
  - To-do lists
  - Calls & emails
  - Personal to-do
  - Health & fitness
  - Water tracker
  - Food tracker
  - Daily schedules
  - Notes
  - Appointments
  - Notes for tomorrow
  - Expense tracker
  - Money deposited for future
  - Daily productivity, mood, and health rating

## How to run
1. Open Xcode and create a new **iOS App** project named `Daily Planner`.
2. Replace generated Swift files with files from the `DailyPlanner/` folder in this repo.
3. Build and run on iOS Simulator (iOS 17+ recommended).

## Persistence
Data is persisted using `UserDefaults` with JSON encoding per date.
