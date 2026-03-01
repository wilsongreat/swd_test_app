# SWD Test App

A Flutter application built with clean architecture principles, featuring authentication, dashboard, and modern UI components.

## 📱 Features

- **Authentication System**
    - Sign In / Sign Up
    - Password visibility toggle

- **Dashboard**
    - Wallet balance display
    - Quick actions (Top up, Transfer, History)
    - More actions grid (Data, Airtime, Betting, etc.)
    - News & Updates section
    - Floating chat button

- **Modern UI**
    - Dark theme with gradient backgrounds
    - Responsive design with ScreenUtil
    - Custom reusable widgets
    - Smooth animations

## 🏗️ Project Structure
```
lib/
├── core/                      # Core functionality
│   ├── config/               # App configuration
│   ├── resources/            # Colors, themes, constants
│   ├── utils/                # Utility functions
│   └── widgets/              # Reusable widgets
│
├── features/                 # Feature modules
│   ├── auth/                # Authentication feature
│   │   ├── data/
│   │   ├── domain/
│   │   └── presentation/
│   │       ├── views/
│   │       └── widgets/
│   │
│   └── dashboard/           # Dashboard feature
│       ├── data/
│       │   └── models/
│       └── presentation/
│           ├── views/
│           └── widgets/
│
├── resources/               # Asset management
│   ├── images.dart
│   ├── resources.dart
│   └── svgs.dart
│
└── main.dart               # App entry point
```

## 🛠️ Tech Stack

- **Framework**: Flutter 3.x
- **State Management**: Provider
- **Responsive Design**: flutter_screenutil
- **SVG Support**: flutter_svg
- **Animations**: flutter_animate

## 📦 Dependencies
```yaml
dependencies:
  flutter:
    sdk: flutter
  
  # State Management
  provider: ^6.1.1
  
  # UI & Responsive
  flutter_screenutil: ^5.9.0
  flutter_svg: ^2.0.9
  flutter_animate: ^4.5.0
  

```

## 🚀 Getting Started

### Prerequisites

- Flutter SDK (3.0.0 or higher)
- Dart SDK (3.0.0 or higher)
- Android Studio / VS Code
- iOS development tools (for macOS)

### Installation

1. **Clone the repository**
```bash
   git clone https://github.com/wilsongreat/swd_test_app.git
   cd swd_test_app
```

2. **Install dependencies**
```bash
   flutter pub get
```

3. **Run code generation** (if using build_runner)
```bash
   flutter pub run build_runner build --delete-conflicting-outputs
```

4. **Run the app**
```bash
   flutter run
```


## 📱 Screens

### Authentication
- Sign In Page
- Sign Up Page (Multi-step)
- OTP Verification


### Dashboard
- Home Screen
    - Wallet Balance Card
    - Quick Actions Row
    - More Actions Grid
    - News & Updates Section
- Services Screen
- Statistics Screen
- Referrals Screen
- Settings Screen

## 📝 Code Style

This project follows:
- [Effective Dart](https://dart.dev/guides/language/effective-dart)
- Clean Architecture principles
- Feature-first folder structure

## 🤝 Contributing

1. Fork the repository
2. Create your feature branch (`git checkout -b feature/AmazingFeature`)
3. Commit your changes (`git commit -m 'Add some AmazingFeature'`)
4. Push to the branch (`git push origin feature/AmazingFeature`)
5. Open a Pull Request

## 📄 License

This project is licensed under the MIT License - see the [LICENSE](LICENSE) file for details.

## 👨‍💻 Author

**Your Name**
- GitHub: [@wilsongreat](https://github.com/wilsongreat)
- Email: ekpewerechiebuka@gmail.com

