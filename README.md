📄 Flutter Resume Builder & Live Location Tracker

A production-ready Flutter application designed for dynamic resume generation, real-time customization, and live location tracking.
Built with a strong focus on clean architecture, state management, performance, and an intuitive user experience.

<div align="center"> <img src="assets/rbshot1.jpg" height="400" alt="Home Screen" style="margin: 10px;"> <img src="assets/rbshot2.jpg" height="400" alt="Resume View" style="margin: 10px;"> <img src="assets/rbshot3.jpg" height="400" alt="Config Panel" style="margin: 10px;"> <img src="assets/rbshot4.jpg" height="400" alt="Color Picker" style="margin: 10px;"> </div>
🚀 Key Features
1. Dynamic Resume Generation

HTML Rendering: Fetches structured resume data from an API and renders it using flutter_widget_from_html.

Smooth Loading: Integrated Skeletonizer to create polished skeleton loaders, enhancing user experience during network calls.

2. Real-Time Customization Engine

Live Adjustments: Fine-tune heading sizes, paragraph sizes, and theme colors instantly.

Persistent Styling: All customizations are stored locally using Hive, ensuring consistent UI across app restarts.

Interactive Color Picker: Built a custom, user-friendly color picker for precise UI personalization.

3. Integrated Location Services

Live GPS Tracking: Displays and updates the user’s current latitude/longitude in real time using Geolocator.

Efficient Streaming: StreamProviders ensure location updates refresh only the necessary UI components.

🛠️ Tech Stack & Architecture
Category	Package/Technology	Purpose
Framework	Flutter	Cross-platform app development
State Management	Riverpod	Reactive state handling (StateNotifier, StreamProvider)
Networking	Dio	Robust HTTP client
Local Storage	Hive	Persistent UI configuration storage
Location	Geolocator	Access to GPS hardware
UI Components	flutter_colorpicker, skeletonizer, flutter_widget_from_html	Enhanced UX
💡 Development Workflow
Phase 1 — Data Modeling

Created strongly typed models to ensure data consistency:

UserModel for resume API data

ConfigModel (Hive-annotated) for storing font & color preferences

Phase 2 — Service Layer

Designed reusable service classes:

ApiService for all Dio-based network operations

GeolocatorService encapsulating permissions and real-time location streaming

Phase 3 — UI Implementation

Built modular, clean screens:

HomeScreen with HTML rendering and skeleton loaders

ConfigurationPanel for all style-related customizations

Custom StylesBuilder to update HTML styling dynamically

Phase 4 — Provider Integration (Riverpod)

Connected UI + logic with reactive state management:

configProvider — manages theme/fonts and syncs with Hive

locationStreamProvider — streams GPS updates with error and loading handling

📂 Project Structure
lib/
├── main.dart                     # App entry point + ProviderScope
├── models/
│   ├── user_model.dart           # JSON parsing
│   └── config_model.dart         # Hive object for app settings
├── services/
│   ├── api_service.dart          # Dio networking layer
│   └── geolocator_service.dart   # GPS/location logic
├── providers/
│   ├── config_provider.dart      # UI configuration state
│   └── location_provider.dart    # Real-time location state
└── screens/
├── home_screen.dart          # Main UI
└── config_panel.dart         # Customization panel

🏁 Getting Started

Clone the repository:

git clone YOUR_GIT_REPO_LINK_HERE


Install dependencies:

flutter pub get


Run Hive code generation:

flutter pub run build_runner build


Start the application:

flutter run