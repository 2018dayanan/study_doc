# Study Doc 

**Study Doc** is a premium, modern platform designed to help students and researchers upload, organize, and access study documents anytime, anywhere. Built with Flutter, it focuses on delivering a seamless and high-quality user experience for digital learning.

---

## Key Features

- **Seamless Entry**: Engaging Splash and Onboarding screens that introduce the platform's value.
- **Secure Authentication**: Clean and interactive Login/Register flows for personalized access.
- **Personalized Dashboard**: A central hub that greets users and provides quick access to recent materials.
- **Smart Search**: dedicated interface to find notes, books, and resources instantly.
- **Category Explorer**: Browse materials organized by academic levels (Class 10, 12, Bachelor, Master, PhD).
- **Favorites & Bookmarks**: Save and organize important documents for quick offline-like access.
- **Premium UI/UX**: Designed with a custom design system, featuring smooth animations and a modern `DotNavigationBar`.

---

## Technical Stack

- **Framework**: [Flutter](https://flutter.dev)
- **Navigation**: [GoRouter](https://pub.dev/packages/go_router)
- **Local Storage**: [Shared Preferences](https://pub.dev/packages/shared_preferences)
- **Navigation UI**: [Dot Navigation Bar](https://pub.dev/packages/dot_navigation_bar)
- **Theming**: Custom blue-themed design system centered around `0xFF2563EB`.

---

## Project Structure

- `lib/core`: Core utilities, themes, and design tokens.
- `lib/features`: Feature-based architecture (Auth, Home, Search, etc.).
- `lib/routes`: Centralized navigation configuration.
- `lib/utils`: Common helper functions and extensions.

---

## Getting Started

### Prerequisites

- Flutter SDK (latest version recommended)
- Android Studio / VS Code with Flutter extension

### Installation

1.  **Clone the repository**:
    ```bash
    git clone https://github.com/your-username/studydoc.git
    cd studydoc
    ```

2.  **Install dependencies**:
    ```bash
    flutter pub get
    ```

3.  **Run the app**:
    ```bash
    flutter run
    ```

---

## License

This project is private and for internal use only as specified in `pubspec.yaml`.
