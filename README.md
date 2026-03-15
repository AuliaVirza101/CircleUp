<p align="center">
  <h1 align="center">🎯 CircleUp</h1>
  <p align="center">
    <strong>Micro-Accountability Community App</strong>
    <br />
    <em>Achieve your goals together — with AI as your personal coach.</em>
  </p>
</p>

<p align="center">
  <img src="https://img.shields.io/badge/Flutter-02569B?style=for-the-badge&logo=flutter&logoColor=white" />
  <img src="https://img.shields.io/badge/Firebase-FFCA28?style=for-the-badge&logo=firebase&logoColor=black" />
  <img src="https://img.shields.io/badge/Gemini_AI-4285F4?style=for-the-badge&logo=google&logoColor=white" />
  <img src="https://img.shields.io/badge/Riverpod-0553B1?style=for-the-badge&logo=dart&logoColor=white" />
</p>

---

## 📖 About

**CircleUp** is a micro-accountability community app that helps people achieve their goals by forming small, supportive circles of 3–5 members. Unlike traditional habit trackers, CircleUp combines **AI-powered goal coaching** with **social accountability** to create a humane, motivating experience.

### 🚀 Key Features

- **🧠 Smart Goal Decomposer** — Input a big goal, and Gemini AI breaks it down into realistic weekly milestones
- **👥 Accountability Circle** — Small groups of 3–5 people who hold each other accountable
- **📊 AI Weekly Reflection** — Personal insights like "You're most productive on Tuesday mornings"
- **🔥 Humane Streak System** — Includes grace days; missing one day doesn't destroy your progress
- **🎉 Celebration Feed** — Mini social feed within your circle to celebrate small wins together

---

## 🏗️ Tech Stack

| Layer | Technology |
|-------|-----------|
| **Frontend** | Flutter (iOS, Android, Web) |
| **State Management** | Riverpod (`flutter_riverpod`) |
| **Backend** | Firebase (Auth, Firestore, FCM) |
| **AI** | Gemini API |
| **Local Database** | Isar Database |
| **Architecture** | Clean Architecture + Feature-First |

---

## 📁 Project Structure

```
CircleUp/
├── lib/
│   ├── core/              # Shared utilities, themes, constants
│   ├── features/          # Feature modules (auth, circle, goals, etc.)
│   │   ├── data/          # Repositories, data sources, models
│   │   ├── domain/        # Entities, use cases
│   │   └── presentation/  # UI, widgets, providers
│   └── main.dart
├── test/                  # Unit & widget tests
├── android/
├── ios/
├── web/
└── pubspec.yaml
```

---

## 🚀 Getting Started

### Prerequisites

- [Flutter SDK](https://docs.flutter.dev/get-started/install) (3.x+)
- [Firebase CLI](https://firebase.google.com/docs/cli)
- A Gemini API key

### Installation

```bash
# Clone the repository
git clone https://github.com/YOUR_USERNAME/CircleUp.git
cd CircleUp

# Install dependencies
flutter pub get

# Run the app
flutter run
```

### Environment Setup

Create a `.env` file in the root directory:

```env
GEMINI_API_KEY=your_gemini_api_key_here
```

---

## 🎯 Target Users

| Segment | Use Case |
|---------|----------|
| 🎓 Students | Thesis completion, learning new skills |
| 💼 Young Professionals | Career growth, side projects |
| 🎨 Content Creators | Consistent uploads, audience building |
| 💪 Fitness Enthusiasts | Workout routines, health goals |
| 📚 Learning Communities | Certifications, study groups |

---

## 🤝 Contributing

Contributions are welcome! Please feel free to submit a Pull Request.

1. Fork the project
2. Create your feature branch (`git checkout -b feature/AmazingFeature`)
3. Commit your changes (`git commit -m 'Add some AmazingFeature'`)
4. Push to the branch (`git push origin feature/AmazingFeature`)
5. Open a Pull Request

---

## 📄 License

This project is licensed under the MIT License — see the [LICENSE](LICENSE) file for details.

---

<p align="center">
  Made with ❤️ and ☕
</p>
