# Quick Chat

Quick Chat is a real-time messaging application built using Flutter and Firebase. It allows users to create accounts, view other registered users and chat with them.

## Features

- User registration and login
- Persistent user authentication
- View registered users
- One-to-one real-time messaging
- Edit sent messages
- Delete sent messages

## Technologies Used

- Flutter
- Dart
- Firebase Authentication
- Firebase Realtime Database

## Getting Started

### Prerequisites

- Flutter SDK
- Android Studio or VS Code
- A Firebase project

### Installation

1. Clone the repository:

   ```bash
   git clone <repository-url>
   ```

2. Navigate to the project directory:

   ```bash
   cd quick_chat
   ```

3. Install dependencies:

   ```bash
   flutter pub get
   ```

4. Configure Firebase for the application.

5. Run the application:

   ```bash
   flutter run
   ```

## Building APK

To generate the release APK, run:

```bash
flutter build apk --release
```

The APK will be available at:

```text
build/app/outputs/flutter-apk/app-release.apk
```

## Author

Amey