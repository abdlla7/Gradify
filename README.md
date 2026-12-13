# Gradify

[![Flutter CI](https://github.com/abdlla7/Gradify/actions/workflows/flutter.yml/badge.svg)](https://github.com/abdlla7/Gradify/actions/workflows/flutter.yml)
![Flutter](https://img.shields.io/badge/Flutter-3.x-02569B?logo=flutter&logoColor=white)
![Backend](https://img.shields.io/badge/Backend-Supabase-3ECF8E?logo=supabase&logoColor=white)

A student productivity Flutter application backed by **Supabase** and local persistence (`shared_preferences`), combining study utilities in one place.

---

## Features

- **Authentication:** Email/password Sign-Up & Sign-In flows backed by Supabase Auth and `users` table profile storage.
- **Study & Productivity Tools:**
  - **To-Do List** (`todolist.dart`) with local JSON persistence via `SharedPreferences`.
  - **Study Timer** (`timer.dart`), **Notes** (`note.dart`), **Calendar** (`calendar.dart`), **Calculator** (`calculator.dart`), and **Search** (`Search.dart`).
- **Environment-Based Secrets:** Supabase credentials are injected via `--dart-define` through `EnvConfig` rather than committed in source code.

---

## Getting Started

1. **Install dependencies:**
   ```bash
   flutter pub get
   ```
2. **Run with your Supabase credentials:**
   ```bash
   flutter run \
     --dart-define=SUPABASE_URL=https://your-project.supabase.co \
     --dart-define=SUPABASE_ANON_KEY=your-anon-key
   ```
3. **Run static analysis & tests:**
   ```bash
   flutter analyze
   flutter test
   ```
