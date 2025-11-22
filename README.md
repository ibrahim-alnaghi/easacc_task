# EasAcc Task

A Flutter application developed as an interview technical assessment

## Features

###  Authentication
- **Google Sign-In** - Seamless authentication via Google account
- **Facebook Login** - Quick access through Facebook credentials

###  Settings Management
- **WebView URL Configuration** - Set and save custom URLs with validation
- **Network Device Discovery** - Automatic detection of:
  - WiFi network
  - Bluetooth paired devices

###  WebView Browser
- **Custom URL Loading** - Navigate to any HTTP/HTTPS website
- **Navigation Controls** - Refresh page functionality

## Screenshots

### Authentication
![Login Screen](screenshots/login.png)

### Settings
![Settings Page](screenshots/settings.png)

### WebView
![WebView Browser](screenshots/webview.png)

## Architecture

This project follows **Clean Architecture** principles with a feature-based structure:

```
lib/
├── core/                          # Shared utilities and services
│   ├── constants/                 # App-wide constants
│   ├── di/                        # Dependency injection setup
│   ├── error/                     # Error handling & exceptions
│   ├── services/                  # Core services (permissions)
│   ├── theme/                     # App theming
│   └── utils/                     # Utility functions
│
├── features/                      # Feature modules
│   ├── auth/                      # Authentication feature
│   │   ├── data/
│   │   │   ├── datasources/       # Remote data sources
│   │   │   └── repositories/      # Repository implementations
│   │   └── presentation/
│   │       ├── bloc/              # State management
│   │       ├── pages/             # UI pages
│   │       └── widgets/           # Reusable widgets
│   │
│   ├── Settings/                  # Settings feature
│   │   ├── data/
│   │   │   ├── datasources/       # Local data sources
│   │   │   ├── models/            # Data models
│   │   │   └── repositories/      # Repository implementations
│   │   └── presentation/
│   │       ├── bloc/              # State management
│   │       ├── pages/             # UI pages
│   │       └── widgets/           # Reusable widgets
│   │
│   └── webview/                   # WebView feature
│       └── presentation/
│           ├── pages/             # UI pages
│           └── widgets/           # Reusable widgets
│
├── firebase_options.dart          # Firebase configuration
└── main.dart                      # App entry point
```

---
