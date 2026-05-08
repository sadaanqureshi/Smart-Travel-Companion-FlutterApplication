# Smart Travel Companion 🌍✈️

A feature-rich Flutter application built as the Final Assignment for the SMD course. This app helps users discover beautiful travel destinations, view their details, check real-time weather, and save their favorite spots.

## 🏗️ Architecture (Layered Design & MVVM)
The application strictly follows a **Clean Layered Architecture** paired with the **MVVM (Model-View-ViewModel)** pattern. This ensures a clean separation of concerns, making the codebase scalable, modular, and highly maintainable:
* **Presentation Layer:** Contains the UI components (`screens`, `widgets`) and ViewModels (`providers` for state management).
* **Data Layer:** Handles external API calls, data parsing (`models`), and local offline caching (`SharedPreferences`).
* **Core Layer:** Manages global app configurations, such as modern routing (`go_router`), custom themes, and core services.

## ✨ Key Features
* **Explore Places:** Fetches and displays travel destinations using a REST API with pull-to-refresh and search debounce logic.
* **Real-Time Weather:** Integrates the Open-Meteo API to show the current weather for the selected destination.
* **Smooth Animations:** Includes Hero transitions, `AnimatedSwitcher` for loading states, `AnimatedOpacity` for smooth UI fade-ins, `AnimatedContainer` for interactive buttons, and `AnimatedSize` for expandable descriptions.
* **Modern Navigation:** Utilizes `GoRouter` for named routes and seamless passing of complex objects (`PlaceModel`) between screens.
* **Offline Support:** Caches API data locally to ensure the app works and displays UI states even without an internet connection.
* **Bonus Implementations:** Fully responsive Light/Dark Mode and a custom interactive Map View integration.

## 🛠️ Tech Stack & Packages
* **Framework:** Flutter
* **State Management:** `provider`
* **Routing:** `go_router`
* **Media & UI:** `cached_network_image`, `flutter_map`
* **Local Storage:** `shared_preferences`
* **APIs Used:** JSONPlaceholder (Photos) & Open-Meteo API

## 🚀 How to Run the Project
1. Clone this repository or download the source code ZIP.
2. Open the project in VS Code or Android Studio.
3. Open the terminal and run `flutter pub get` to install all the dependencies.
4. Connect your emulator or physical device and run `flutter run`.

## 📱 Demo & APK
* The demonstration video and the Release APK (`app-release.apk`) are included in the repository files for evaluation.

## 👨‍💻 Developed By
**Muhammad Sadaan Qureshi**
BSc Computer Science | FAST NUCES, Karachi