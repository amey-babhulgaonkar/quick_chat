
# Quick Chat 💬

A real-time, one-to-one messaging application built using **Flutter** and **Firebase**.

Quick Chat aims to provide a simple and clean messaging experience where users can create accounts, discover other registered users, and communicate through real-time private conversations.

## 🚀 Tech Stack

- **Flutter** — Cross-platform UI development
- **Dart** — Application programming language
- **Firebase Authentication** — Email and password authentication
- **Firebase Realtime Database** — Real-time data storage and messaging
- **Firebase Security Rules** — Access control and data security

## ✨ Planned Features

- User registration and login
- Profile creation with name, mobile number, and email
- User list excluding the currently logged-in user
- One-to-one real-time messaging
- Send and receive messages in real time
- Edit and delete own messages
- Authentication state persistence
- Secure access to conversations
- Input validation and error handling

## 🏗️ Architecture

Quick Chat follows a simple architecture:

- **Flutter frontend:** Handles UI, navigation, and user interaction.
- **Firebase Authentication:** Manages user identity and authentication.
- **Firebase Realtime Database:** Stores user profiles, conversations, and messages.
- **Firebase Security Rules:** Restricts access to authenticated users and authorized conversation participants.

## 🛠️ Setup & Installation

### Prerequisites

- Flutter SDK installed
- Dart SDK
- Android Studio or VS Code
- Firebase project

### Clone the repository

```bash
git clone https://github.com/YOUR_USERNAME/quick_chat.git
cd quick_chat
```

### Install dependencies

```bash
flutter pub get
```

### Firebase Configuration

This project uses Firebase.

1. Create a Firebase project.
2. Register your Android app in Firebase.
3. Configure Firebase Authentication with Email/Password.
4. Create a Firebase Realtime Database.
5. Configure FlutterFire:

```bash
flutterfire configure
```

6. Add your Firebase configuration files as required.

### Run the application

```bash
flutter run
```

## 🔒 Security

- Passwords are managed by Firebase Authentication.
- User access is controlled using Firebase Security Rules.
- Users should only access conversations in which they are participants.
- Users should only be able to edit or delete their own messages.

## 📌 Project Scope

This project focuses on basic one-to-one messaging.

The following are intentionally outside the current scope:

- Group chats
- File or media sharing
- Push notifications
- Read receipts
- Typing indicators
- Reactions

## 📈 Project Status

🚧 **Currently under development**

Features are being implemented incrementally.

## 👨‍💻 Author

Developed as an internship assignment project.
>>>>>>> db76b29911bb36bd76bda8973299adea96c34ea8
