# HelloChatApp

![Flutter](https://img.shields.io/badge/Flutter-02569B?style=for-the-badge&logo=flutter&logoColor=white)
![Dart](https://img.shields.io/badge/Dart-0175C2?style=for-the-badge&logo=dart&logoColor=white)
![Riverpod](https://img.shields.io/badge/Riverpod-2D8CFF?style=for-the-badge&logo=dart&logoColor=white)
![SQLite](https://img.shields.io/badge/SQLite-003B57?style=for-the-badge&logo=sqlite&logoColor=white)
![Laravel](https://img.shields.io/badge/Laravel-FF2D20?style=for-the-badge&logo=laravel&logoColor=white)
![PHP](https://img.shields.io/badge/PHP-777BB4?style=for-the-badge&logo=php&logoColor=white)
![MySQL](https://img.shields.io/badge/MySQL-4479A1?style=for-the-badge&logo=mysql&logoColor=white)
![WebSockets](https://img.shields.io/badge/WebSockets-010101?style=for-the-badge&logo=socketdotio&logoColor=white)

> **Note / Disclaimer:** Group messaging and several other features are currently in the testing phase and are actively being refined. The finalized code and release APK will be published once the final setup is complete.

**HelloChatApp** is a full-stack real-time messaging application built with **Flutter** on the frontend and **Laravel + MySQL** on the backend, powered by **WebSockets** for instant message delivery, **SQLite** for offline local message storage, **Flutter Secure Storage** for token security, **Riverpod + SharedPreferences** for theme management, and **global navigation** for context-free routing.

---

## Live Proof & Code

- **Live Proof / App Link:** *Updating soon (release APK will be uploaded after final setup and testing).*
- **Source Code:** [HelloChatApp on GitHub](https://github.com/Ayushbi/HelloChat) 

---

## Features

- **Real-Time Messaging:** Instant one-on-one chat powered by WebSockets.
- **Offline Message Access (SQLite):** Messages are stored locally in SQLite so users can view their chat history even without an active internet connection.
- **Secure Token Storage & Logout:** Auth tokens are stored safely using `flutter_secure_storage` and cleared completely on logout to end sessions cleanly.
- **Riverpod + SharedPreferences Theming:** Simplified light/dark theme state managed via Riverpod and persisted locally across app restarts with `SharedPreferences`.
- **Global Navigation (`GlobalKey<NavigatorState>`):** Centralized navigation helper enabling redirects (such as session expiry or logout routing) outside widget `BuildContext`.
- **RESTful Backend API:** Built with Laravel following MVC architecture for clean separation of concerns.
- **Relational Database:** Structured user, conversation, and message storage in MySQL.

<!--
---

## App Screenshots

| Login | Chat List | Chat Screen |
| :---: | :---: | :---: |
| <img src="images/login.jpg" width="220" alt="Login" /> | <img src="images/chat_list.jpg" width="220" alt="Chat List" /> | <img src="images/chat_screen.jpg" width="220" alt="Chat Screen" /> |
-->

---

## Tech Stack

### Mobile Frontend
- **Framework:** Flutter & Dart
- **State Management:** Riverpod (`flutter_riverpod`)
- **Offline Database:** SQLite (local message caching for offline viewing)
- **Secure Storage:** `flutter_secure_storage` (auth token storage & logout cleanup)
- **Local Preferences:** `SharedPreferences` (persistent theme mode)
- **Navigation:** Global navigator key (`GlobalKey<NavigatorState>`) for centralized routing

### Backend & Real-Time Layer
- **Framework:** Laravel (PHP)
- **Database:** MySQL
- **Real-Time Communication:** WebSockets

---

## Project Structure

```text
lib/
├── authentication/   # Auth flows, login/register logic & token handling
├── config/           # App configuration, API endpoints & theme constants
├── globalnav/        # Global navigator key & context-free routing helper
├── localdatabase/    # SQLite setup & offline message caching
├── model/            # Data models (users, messages, chats)
├── provider/         # Riverpod providers (theme & app state)
├── screens/          # App UI screens
├── services/         # API & WebSocket communication services
├── utils/            # Helper functions & reusable utilities
└── main.dart         # App entry point