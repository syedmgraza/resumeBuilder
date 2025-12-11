📄 Flutter Resume Builder & Live Location Tracker
-----------------------------------------------------------------------------------------------------------------------------------------------------------------

A production-ready Flutter application designed for dynamic resume generation, real-time UI customization, and live GPS location tracking.
Built with a strong focus on clean architecture, state management, performance, and modern UX.

<div align="center"> <img src="assets/rbshot1.jpg" height="400" alt="Home Screen" style="margin: 10px;"> <img src="assets/rbshot2.jpg" height="400" alt="Resume View" style="margin: 10px;"> <img src="assets/rbshot3.jpg" height="400" alt="Config Panel" style="margin: 10px;"> <img src="assets/rbshot4.jpg" height="400" alt="Color Picker" style="margin: 10px;"> </div>



🚀 Key Features
-------------------------------------------------------------------------------------------------------------------------------------------------------------------

1. Dynamic Resume Generation

HTML Rendering: Fetches structured resume data via API and renders it using flutter_widget_from_html.

Smooth Loading: Integrated Skeletonizer for polished skeleton loaders to improve user experience during fetch operations.

2. Real-Time Customization Engine

Live Adjustments: Modify heading sizes, paragraph text, and theme colors in real time.

Persistent Preferences: All UI changes are stored using Hive, and reloaded on app startup.

Interactive Color Picker: A custom, intuitive color selector for precise theme styling.

3. Integrated Location Services

Live GPS Tracking: Displays the user’s current latitude/longitude using Geolocator.

Efficient Streaming: StreamProvider ensures only necessary UI components rebuild, improving performance.



🛠️ Tech Stack & Architecture
-------------------------------------------------------------------------------------------------------------------------------------------------------------------

Category	Package/Technology	Purpose
Framework	Flutter	Cross-platform app development
State Management	Riverpod	Reactive, scalable state handling
Networking	Dio	Modern HTTP client for REST APIs
Local Storage	Hive	Lightweight key-value database
Location	Geolocator	GPS location access
UI Components	flutter_colorpicker, skeletonizer, flutter_widget_from_html	Enhanced user experience


💡 Development Workflow
-------------------------------------------------------------------------------------------------------------------------------------------------------------------

📌 Phase 1 — Data Modeling

Created strongly typed models for clean and safe data handling:

UserModel → maps resume API JSON

ConfigModel → Hive-annotated class for UI preference storage

📌 Phase 2 — Service Layer

Developed reusable service classes:

ApiService → handles all network calls using Dio

GeolocatorService → manages permissions and GPS streaming

📌 Phase 3 — UI Implementation

Modular and scalable UI:

HomeScreen → renders resume with HTML and skeleton loaders

ConfigPanel → user-friendly customization interface

StylesBuilder → dynamic HTML styling based on configuration

📌 Phase 4 — Provider Integration

Connected UI + business logic:

configProvider → manages UI styles and syncs with Hive

locationStreamProvider → streams GPS updates efficiently

📂 Project Structure
-------------------------------------------------------------------------------------------------------------------------------------------------------------------
lib/
├── main.dart                     # App entry point + ProviderScope
│
├── models/
│   ├── user_model.dart           # JSON parsing
│   └── config_model.dart         # Hive model for settings
│
├── services/
│   ├── api_service.dart          # Dio networking layer
│   └── geolocator_service.dart   # GPS/location logic
│
├── providers/
│   ├── config_provider.dart      # State management for UI config
│   └── location_provider.dart    # Stream for real-time location
│
└── screens/
    ├── home_screen.dart          # Main UI screen
    └── config_panel.dart         # Settings/customization panel

🏁 Getting Started
-------------------------------------------------------------------------------------------------------------------------------------------------------------------
Clone the Repository
------>git clone YOUR_GIT_REPO_LINK_HERE

Install Dependencies
------>flutter pub get

Generate Hive Adapters
------>flutter pub run build_runner build

Run the App
------->flutter run
