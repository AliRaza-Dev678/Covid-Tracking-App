# 📊 COVID-19 Tracker App

A real-time, data-driven mobile application built with **Flutter** that provides live global and country-specific statistics on COVID-19. This project showcases the implementation of live REST APIs, custom data modeling, and interactive data visualization.

## 🚀 Key Features

- **🌍 Live Global Dashboard:** Real-time tracking of Total Cases, Deaths, Recoveries, Active, and Critical cases worldwide.
- **📊 Interactive Data Visualization:** Dynamic **Pie Charts** for a clear visual breakdown of global health statistics.
- **🏳️ Country-Wise Tracking:** A comprehensive list of 200+ countries with real-time updates and flag integration.
- **🔍 Smart Search Functionality:** Instantly filter and find any country using a high-performance search bar.
- **📱 Detailed Analytics Page:** Deep-dive into specific country data including today's recoveries, today's deaths, and critical cases.
- **🎨 Modern & Responsive UI:** A sleek, dark-themed UI optimized for all screen sizes using flexible layouts and `MediaQuery`.
- **✨ Smooth UX Transitions:** Animated entry via a custom splash screen and graceful loading states using Shimmer effects.

## 🛠️ Tech Stack & Libraries

- **Framework:** [Flutter](https://flutter.dev/)
- **Language:** [Dart](https://dart.dev/)
- **API Integration:** [http](https://pub.dev/packages/http) for REST API communication.
- **Data Visualization:** [pie_chart](https://pub.dev/packages/pie_chart)
- **UI Enhancements:** 
    - [flutter_spinkit](https://pub.dev/packages/flutter_spinkit) (Loading indicators)
    - [shimmer](https://pub.dev/packages/shimmer) (Skeleton loading effects)
- **State Management:** `FutureBuilder` & `Async/Await` logic.

## 🏗️ Architecture & Best Practices

The project follows a **Service-Oriented Architecture** (similar to MVC) to ensure code scalability and maintainability:

- **Models:** Custom JSON serialization classes (e.g., `WorldStatesModel`) for type-safe data handling.
- **Services:** Isolated network logic in a dedicated `StatesServices` layer to decouple UI from data fetching.
- **Views:** Modular UI components and reusable widgets (like `ReUseAbleRow`) to follow the **DRY (Don't Repeat Yourself)** principle.
