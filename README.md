# Heltivo 🏥

[![Flutter](https://img.shields.io/badge/Flutter-3.10.1+-blue.svg)](https://flutter.dev/)
[![Dart](https://img.shields.io/badge/Dart-3.0+-blue.svg)](https://dart.dev/)
[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](https://opensource.org/licenses/MIT)
[![Platform](https://img.shields.io/badge/Platform-Android%20%7C%20iOS%20%7C%20Web%20%7C%20Desktop-lightgrey.svg)](https://flutter.dev/multi-platform)

> A comprehensive Healthcare Management System designed for remote clinics with offline-first capabilities and dual dashboard architecture.

<!-- ![Heltivo Logo](docs/heltivo_logo_banner.png) -->

## Overview

Heltivo addresses the lack of standardized, electronic medical record systems accessible by different health facilities in remote regions. This Flutter application provides:

- **Offline-First Design**: Works without internet connectivity
- **Patient Management**: Store and manage patient demographics and medical history
- **Visit Records**: Document patient visits, vital signs, diagnoses, and treatments
- **Data Synchronization**: Secure sync with central servers when internet is available
- **Cross-Platform**: Runs on Android, iOS, and desktop platforms

## Tech Stack

- **Frontend**: Flutter (Dart)
- **Database**: Realm (Local database with sync capabilities)
- **State Management**: Provider
- **Navigation**: GoRouter
- **Forms**: Flutter Form Builder
- **Connectivity**: Connectivity Plus for network detection

## Features

### Patient Management
- Create and edit patient profiles
- Store demographics, contact information, and medical history
- Search patients by name or phone number
- Track allergies, chronic conditions, and emergency contacts

### Visit Documentation
- Record patient visits with date/time stamps
- Document chief complaints and history of present illness
- Capture vital signs (temperature, blood pressure, heart rate, weight, height)
- Physical examination findings
- Assessment and treatment plans

### Offline Capabilities
- Full functionality without internet connection
- Local data storage using Realm database
- Automatic sync when connectivity is restored
- Data integrity and conflict resolution

### Data Synchronization
- Secure HTTPS communication with central servers
- Configurable sync endpoints and API keys
- Retry mechanisms for failed sync attempts
- Visual indicators for sync status

## Project Structure

```
lib/
├── core/
│   ├── constants/          # App-wide constants
│   ├── database/           # Realm configuration
│   ├── models/             # Data models (Patient, Visit, Diagnosis, Treatment)
│   ├── router/             # Navigation configuration
│   └── services/           # Business logic services
├── features/
│   ├── patients/           # Patient management
│   │   ├── providers/      # State management
│   │   ├── screens/        # UI screens
│   │   └── widgets/        # Reusable components
│   ├── visits/             # Visit documentation
│   └── sync/               # Data synchronization
└── main.dart               # App entry point
```

## 🚀 Getting Started

### Prerequisites
- Flutter SDK (3.10.1 or higher)
- Dart SDK
- Android Studio / VS Code with Flutter extensions
- Git

### Installation

1. Clone the repository:
```bash
git clone https://github.com/gbabudoh/heltivo.git
cd heltivo
```

2. Install dependencies:
```bash
flutter pub get
```

3. Generate Realm model files:
```bash
dart run realm generate
```

4. Run the application:
```bash
flutter run
```

### Quick Start with Development Script
```bash
# Setup project
./scripts/dev.sh setup

# Run on device
./scripts/dev.sh run

# Run on web
./scripts/dev.sh web

# Build for production
./scripts/dev.sh build
```

### Building for Production

#### Android
```bash
flutter build apk --release
```

#### iOS
```bash
flutter build ios --release
```

#### Desktop
```bash
flutter build windows --release  # Windows
flutter build macos --release    # macOS
flutter build linux --release    # Linux
```

## Configuration

### Sync Server Setup
1. Navigate to the Sync screen in the app
2. Configure your server URL and API key
3. Test connectivity and perform initial sync

### Database Schema
The app uses Realm with the following main entities:
- **Patient**: Demographics and medical history
- **Visit**: Individual patient encounters
- **Diagnosis**: Medical diagnoses linked to visits
- **Treatment**: Medications and procedures

## Usage

### Adding a New Patient
1. Tap the "+" button on the Patients screen
2. Fill in required information (name, date of birth, gender)
3. Add optional contact and medical information
4. Save the patient record

### Recording a Visit
1. Select a patient from the list
2. Tap "New Visit" or the "+" button
3. Document the visit details:
   - Chief complaint and history
   - Vital signs and physical examination
   - Assessment and treatment plan
4. Save the visit record

### Data Synchronization
1. Ensure internet connectivity
2. Navigate to the Sync screen
3. Configure server settings if not already done
4. Tap "Sync Now" to upload local data

## Security Considerations

- All data is stored locally using Realm's encrypted database
- HTTPS communication for server synchronization
- API key authentication for server access
- No sensitive data transmitted without encryption

## 🤝 Contributing

We welcome contributions to Heltivo! Please follow these steps:

1. Fork the repository
2. Create a feature branch (`git checkout -b feature/amazing-feature`)
3. Make your changes
4. Add tests if applicable
5. Commit your changes (`git commit -m 'Add amazing feature'`)
6. Push to the branch (`git push origin feature/amazing-feature`)
7. Submit a pull request

### Development Guidelines
- Follow Flutter/Dart best practices
- Maintain offline-first architecture
- Ensure accessibility compliance
- Add comprehensive error handling
- Update documentation for new features

## 📄 License

This project is licensed under the MIT License - see the [LICENSE](LICENSE) file for details.

## 🆘 Support

For support and questions:
- 📧 Create an issue in this repository
- 📖 Check the [documentation](docs/)
- 💬 Contact the development team

## 🙏 Acknowledgments

- Built with Flutter and Realm Database
- Designed for rural healthcare communities
- Inspired by the need for accessible healthcare technology

---

**Heltivo** - Empowering rural healthcare through technology 🏥✨
