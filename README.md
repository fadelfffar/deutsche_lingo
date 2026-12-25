# 🇩🇪 Deutsche Lingo

A modern Flutter quiz application designed for practicing German language skills, specifically tailored for international students and expats navigating university life, bureaucracy, job search, housing, and daily life in Germany.

---

## ✨ Features

- 📝 **20 Authentic German Scenario-Based Questions** across 5 core categories:
  - 🎓 **Universität & Einschreibung** (University enrollment, *Prüfungsamt*, *Matrikelnummer*, lectures, scholarships)
  - 🏛️ **Bürokratie & Visum** (*Aufenthaltstitel*, *Anmeldung* at Bürgeramt, Behörde appointments)
  - 💼 **Arbeit & Jobsuche** (Part-time jobs, *Lebenslauf*, *Vorstellungsgespräch*, *Praktikum*, contracts)
  - 🏠 **Wohnen & Alltag** (*WG-Zimmer*, *Warmmiete*, *Girokonto*, health insurance, *Deutschlandticket*)
  - 🤝 **Soziales & Begrüßung** (German greetings, language learning phrases)
- 🌐 **Toggleable English Translations** for all questions, options, and explanations.
- 🔊 **German Text-to-Speech (TTS)**: Automatic native audio playback (`de-DE`) of the correct phrase after answering (powered by `flutter_tts`).
- 🗣️ **Phonetic Pronunciation Guides** (e.g., *Ish bin In-for-MA-tik-shto0-dent*).
- ✅ **Instant Interactive Feedback** with detailed explanations and auto-advancement.
- 📊 **Progress Bar & Dynamic Score Tracking** with a full results breakdown.

---

## 🏗️ Project Structure

```
lib/
├── main.dart                    # App entry point (LingoApp → ExamScreen)
├── exam_screen.dart             # Main Quiz UI: question card, answer options, feedback
├── result_screen.dart           # Final score summary and grade calculation
├── question_repository.dart     # German Question model & singleton repository (20 German scenarios)
├── audio_service.dart           # German Text-to-Speech service (de-DE)
└── second_question_screen.dart  # Additional quiz views

test/
├── question_repository_test.dart# Unit tests for German question data & TTS phrases
└── widget_test.dart             # Flutter widget test suite
```

---

## 🚀 Getting Started

### Prerequisites

- [Flutter SDK](https://docs.flutter.dev/get-started/install) (Dart SDK `^3.9.2`)
- Android Studio / VS Code with Flutter extension
- Android/iOS emulator or connected device

### Installation & Run

```bash
# Clone the repository
git clone https://github.com/fadelfffar/deutsche_lingo.git
cd deutsche_lingo

# Install dependencies
flutter pub get

# Run the app
flutter run
```

### Run Tests

```bash
flutter test
```

---

## 📦 Core Dependencies

| Package | Purpose |
|---|---|
| `flutter_tts` | German Text-to-speech audio synthesis (`de-DE`) |
| `flutter_bloc` & `equatable` | State management infrastructure |
| `supabase_flutter` | Backend integration |
| `rive` | Interactive UI animations |
| `webview_flutter` | Web views |

---

## 📄 License

This project is open-source under the MIT License.
