# Listenly — Implementation Plan

## 1. Goal
- **App name:** Listenly
- **Package ID:** `com.example.listenly`
- **Statement:** An offline-first English listening practice mobile app that helps learners build everyday comprehension and speaking confidence across **24 real-life listening lessons**, **5 short stories**, **multi-level smart quizzes**, **audio pronunciation**, and **daily progress tracking**.
- **Outcome:** Opening Listenly presents a clean Material 3 dashboard with one-tap audio playback (`flutter_tts`), speed controls (`0.8×`, `1.0×`, `1.2×`), optional transcript hiding, instant MCQ feedback with explanations, vocabulary pronunciation cards, score/streak tracking, and personalized improvement tips.

## 2. Screens & Bottom Navigation
| Tab / Screen | Purpose |
|---|---|
| **Home** (`home_screen.dart`) | Listenly AI Practice Assistant dashboard: greeting, daily goal, streak card, quick level pills, featured daily lesson, and smart listening tip |
| **Topics** (`topics_screen.dart`) | Searchable, level-filterable catalog of all **24 listening lessons** (Beginner, Intermediate, Advanced) |
| **Stories** (`stories_screen.dart`) | **StoryListen** 5-day short story library with audio player, tappable new-word cards, and story comprehension quizzes |
| **Quiz** (`quiz_screen.dart`) | **Smart Listening Quiz**: choose Beginner, Intermediate, Advanced, or Mixed for a randomized audio-first 5-question quiz with live scoring |
| **Progress** (`progress_screen.dart`) | Overall accuracy, total score, streaks, per-level progress bars, daily listening checklist, learned words counter, personalized AI tips, and full score history |
| **Lesson Detail** (`lesson_detail_screen.dart`) | Reusable screen with audio player, transcript toggle, vocabulary cards (tap to hear), and instant-feedback MCQ quiz |

## 3. All 24 Topics + 5 Stories Mapped by Level
- **Beginner (8 topics + 2 stories):** Daily Conversation, Self-Introduction, At the Restaurant, Asking for Directions, Weather Report, Classroom Conversation, Healthy Lifestyle, Following Instructions + *The Lost Blue Sketchbook*, *The Puppy at Gate Three*
- **Intermediate (8 topics + 2 stories):** At the Railway Station, Shopping Conversation, Telephone Conversation, Hospital Conversation, Time Management, College Life, Real-Life Communication, Story Listening + *Grandmother’s Secret Recipe*, *The Borrowed Bicycle*
- **Advanced (8 topics + 1 story):** Job Interview, Travel Announcement, News Listening, Motivational Speech, Technology and Communication, Environmental Awareness, English Pronunciation, Understanding Emotions + *Lantern at the Old Lighthouse*

## 4. Data Model & Offline Persistence
- **100% offline-first** — no login, no backend required.
- **Audio:** On-device text-to-speech via `flutter_tts` (`0.8×`, `1.0×`, `1.2×` playback rates, individual vocabulary word pronunciation).
- **Persistence:** `shared_preferences` storing JSON state (`lessonScores`, `storyScores`, `learnedWords`, `dailyChecklist`, `totalAnswered`, `totalCorrect`, `currentStreak`, `bestStreak`, `darkMode`).

## 5. Theme & Architecture (`Source-Code/lib/`)
- Material 3 light & dark themes built with `ColorScheme.fromSeed(seedColor: Color(0xFF4F46E5))` (indigo primary + teal secondary).
- Folder structure:
  - `lib/main.dart`
  - `lib/theme/app_theme.dart`
  - `lib/models/lesson.dart`
  - `lib/data/lessons_data_a.dart` (Topics 1–12)
  - `lib/data/lessons_data_b.dart` (Topics 13–24)
  - `lib/data/stories_data.dart` (5 stories + 20 vocab words)
  - `lib/services/audio_service.dart`
  - `lib/services/storage_service.dart`
  - `lib/widgets/audio_player_card.dart`
  - `lib/widgets/quiz_question_card.dart`
  - `lib/screens/home_screen.dart`
  - `lib/screens/topics_screen.dart`
  - `lib/screens/lesson_detail_screen.dart`
  - `lib/screens/stories_screen.dart`
  - `lib/screens/quiz_screen.dart`
  - `lib/screens/progress_screen.dart`

## 6. Milestones & APK Build Path
- **M1:** Project skeleton, Material 3 theme, models, offline persistence
- **M2:** All 24 lessons + 5 stories data modules + unit tests
- **M3:** Audio service + reusable audio & MCQ widgets
- **M4:** Home dashboard + Topics library + Lesson detail screen
- **M5:** Stories module + Smart Listening Quiz + Progress & AI tips screen
- **M6:** Complete offline PWA preview (`web-preview/`) + GitHub Actions APK builder + Windows `build_apk.ps1`

> **Environment Note:** Flutter, Dart, Java JDK, Gradle, and the Android SDK are currently **not installed** on this Windows machine. Use either the included `.github/workflows/build-apk.yml` (cloud APK build with zero local installs) or install Flutter + JDK 17 + Android SDK and run `.\build_apk.ps1` to generate `apk/listenly-1.0.0.apk`.
