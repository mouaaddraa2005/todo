# 📝 Todo App — Flutter

A dynamic and fully functional Todo mobile application built with Flutter, featuring a clean UI, dark mode support, REST API integration, smooth animations, and a clean architecture with a controller layer.

---

## 📱 Features

- Add new Todo items
- View all existing items
- Delete Todo items (swipe left)
- Mark Todo items as completed (swipe right or checkbox)
- Dark mode support (toggle in Mine screen)
- Smooth page transition animations
- Pull to refresh
- Error handling with retry support
- Loading states and user feedback
- Empty title validation (can't add empty tasks)

---

## 🛠 Tech Stack

| Technology | Version | Purpose |
|---|---|---|
| Flutter | 3.x | Mobile framework |
| Dart | ≥ 3.9.0 | Programming language |
| Provider | 6.1.2 | State management |
| HTTP | 1.2.0 | REST API calls |
| Table Calendar | 3.2.0 | Calendar view |
| Circle Nav Bar | 2.2.0 | Bottom navigation |
| Poppins (local font) | — | Typography |

---

## 🏗 Architecture

The app follows a clean layered architecture:

```
UI (screens)
    ↕
Controller (business logic)
    ↕
Service (HTTP calls)
    ↕
Model (data structure)
```

| Layer | File | Responsibility |
|---|---|---|
| UI | screens/ | Display data, handle user input |
| Controller | task_controller.dart | Business logic, connects UI to Service |
| Service | api_service.dart | HTTP calls only |
| Model | todo.dart | Data structure only |

---

## 📁 Folder Structure

```
lib/
├── models/
│   └── todo.dart                # Todo data model + TodoList provider
├── controllers/
│   └── task_controller.dart     # Business logic layer
├── providers/
│   └── theme_provider.dart      # Dark/light mode state
├── screens/
│   ├── home.dart                # Main scaffold with bottom nav bar
│   ├── tasks_screen.dart        # Tasks list screen
│   ├── add_task_sheet.dart      # Bottom sheet to add a task
│   ├── calendar.dart            # Calendar screen
│   └── mine.dart                # Stats + dark mode toggle screen
├── services/
│   └── api_service.dart         # All API calls (CRUD) with timeout
└── main.dart                    # App entry point + providers setup

assets/
├── fonts/
│   └── Poppins-Regular.ttf
└── img.webp                     # Empty state illustration
```

---

## ⚙️ Installation & Setup

### Prerequisites
- Flutter SDK installed → [flutter.dev](https://flutter.dev/docs/get-started/install)
- Android device or emulator

### Steps

1. **Clone the repository**
```bash
git clone https://github.com/your-username/todo.git
cd todo
```

2. **Install dependencies**
```bash
flutter pub get
```

3. **Run the app**
```bash
flutter run
```

4. **Build release APK**
```bash
flutter build apk --split-per-abi --release
```
APK will be at: `build/app/outputs/flutter-apk/app-arm64-v8a-release.apk`

---

## 🌐 API

The app connects to a REST API hosted on Render:

**Base URL:** `https://todoapp-fwgg.onrender.com/api/v1`

| Method | Endpoint | Description |
|---|---|---|
| GET | `/tasks?page=0&size=50` | Get all tasks |
| POST | `/tasks` | Create a new task |
| PUT | `/tasks/{id}` | Update a task |
| DELETE | `/tasks/{id}` | Delete a task |
| PATCH | `/tasks/status/{id}` | Toggle task completion |

---

## 🔄 Data Flow

```
User Input (UI)
      ↓
TaskController (business logic)
      ↓
ApiService (HTTP request)
      ↓
REST API Server
      ↓
ApiService (parse JSON response)
      ↓
TodoList provider (update state)
      ↓
notifyListeners()
      ↓
UI rebuilds automatically ✅
```

---

## 🎨 Bonus Features

- ✅ Dark mode support
- ✅ Smooth page transition animations
- ✅ Backend synchronization
- ✅ Offline error handling with retry
- ✅ Clean architecture (Controller layer)
- ✅ APK optimized from 47MB → 15.6MB (67% reduction)
