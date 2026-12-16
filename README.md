# Niramaya

**A multilingual healthcare companion for rural and semi-urban communities.**

[![Live App](https://img.shields.io/badge/Live%20App-Open%20Niramaya-16834a?style=for-the-badge)](https://niramaya-rose.vercel.app/)

**🌐 Live demo:** https://niramaya-rose.vercel.app/

Niramaya is a Flutter-based healthcare support application designed to make everyday healthcare coordination and health information easier to access. It brings together patient profiles, medicine reminders, appointment discovery, health records, and location-based assistance in one interface, with a focus on people who may face language or access barriers.

---

## Background

Built as part of HACKQUIRE, the hackathon hosted by FED KIIT as part of their flagship event OMEGA 6.0.

The problem statement we were given was: "Build a digital platform for patients in semi-urban or rural communities who need help managing appointments, prescriptions, medical reports, follow-ups, and communication with healthcare workers without presenting itself as a replacement for a doctor."

We built the app using Dart and the open-source SDK Flutter.

## What Niramaya aims to do

For many people, managing healthcare involves several disconnected tasks: remembering medication schedules, keeping track of previous consultations, finding nearby healthcare facilities, and communicating with healthcare workers. These tasks can become harder when digital services are difficult to navigate or are not available in a familiar language.

Niramaya explores how a single, approachable application can help patients organise these parts of their healthcare journey. It is intended as a support and coordination tool—not as a diagnostic system or a substitute for qualified medical advice.

## Features

### 🌐 Multilingual interface
- Choose between **English, Hindi, Bengali, and Odia**.
- Switch the application language through the interface.
- Key navigation, labels, and patient-facing content are translated to make the app more approachable to a wider range of users.

### 👤 Patient profiles and age-based dashboards
- Enter basic patient details, including name and age.
- View a health dashboard organised around adult, child, and elder health categories.
- Access key health information from a central dashboard.

### 🩺 Health overview and medical information
- Health overview fields for information such as sleep, water intake, blood pressure, heart rate, blood sugar, and weight.
- A section for doctor-visit information, including diagnosis and prescription details.
- A place to keep relevant health information together for easier reference.

### 💊 Medicine management and reminders
- Add medicines and specify reminder times.
- View medicine information and medicine history.
- Mark a medicine as taken.
- Receive scheduled local medicine notifications on supported mobile platforms.
- Use spoken medicine reminders through text-to-speech.

### 📍 Nearby healthcare facilities and directions
- Use device location to identify nearby healthcare facilities.
- View facility locations and open directions through Google Maps.
- The nearby-facility lookup uses the OpenStreetMap Overpass API and requires an internet connection and location permission.

### 📅 Appointment workflow
- Explore nearby healthcare facilities and choose a facility for an appointment.
- Enter appointment details, including the reason for the visit, date, and time.
- Review booked appointment information and access directions.

### 💳 Consultation payment and bill flow
- Includes a demonstration payment flow with UPI, card, and net-banking options.
- Displays a transaction reference and consultation bill after the demo payment flow.
- **Payments are simulated:** the current demo does not charge real money or process a real financial transaction.

### 🌓 Personalisation and support
- Light and dark theme options.
- Helpdesk/support section for app-related assistance.
- Emergency ambulance call shortcut (108).

## Technology stack

| Technology | Purpose |
|---|---|
| **Dart** | Application programming language |
| **Flutter** | Cross-platform UI and application framework |
| **Geolocator** | Device location and location permissions |
| **HTTP** | Network requests, including nearby-facility lookup |
| **OpenStreetMap Overpass API** | Nearby healthcare facility data |
| **URL Launcher** | Opening maps, directions, and external links |
| **Flutter TTS** | Spoken medicine reminders |
| **Flutter Local Notifications** | Scheduled medicine reminders on supported mobile platforms |
| **Timezone** | Scheduling notifications using local time |

## Run locally

### Prerequisites
- Flutter SDK (with Dart)
- Git
- An editor such as Visual Studio Code or Android Studio

### Setup

1. Clone the repository:

   ```bash
   git clone https://github.com/shamikiselectrik/Niramaya.git
   cd Niramaya
   ```

2. Install dependencies:

   ```bash
   flutter pub get
   ```

3. Run the application:

   ```bash
   flutter run
   ```

To run the web version locally:

```bash
flutter run -d chrome
```

To create a production web build:

```bash
flutter build web --release
```

## Repository structure

```
Niramaya/
├── lib/
│   ├── main.dart
│   └── services/
│       ├── notification_service.dart
│       └── voice_service.dart
├── web/
├── pubspec.yaml
├── vercel.json
└── vercel-build.sh
```

- `lib/main.dart` contains the main application flow, screens, language strings, and UI.
- `lib/services/notification_service.dart` handles scheduled medicine notifications on supported mobile platforms.
- `lib/services/voice_service.dart` provides text-to-speech functionality for spoken reminders.
- `vercel.json` and `vercel-build.sh` configure the Vercel web deployment.

## Platform notes

- **Web:** The deployed demo is available at the live-app link above. Browser support for device location and external map links depends on browser permissions and settings.
- **Android:** Local medicine notifications are supported by the notification service. The app may request notification and location permissions.
- **iOS:** Some dependencies support iOS, but platform-specific configuration and testing may be required before using all native features.
- Local notifications are intentionally skipped on Flutter Web because the current notification implementation uses native mobile notifications.

## Current scope and limitations

Niramaya is a hackathon project and an evolving prototype. Some screens and workflows are demonstrations rather than a complete production healthcare service. In particular:

- The payment flow is simulated; no real payment is taken.
- The healthcare-professional experience is not yet a complete, production-ready clinical communication system.
- The app does not diagnose conditions, prescribe medicines, or replace consultation with a qualified healthcare professional.
- Availability and accuracy of nearby facility information depend on the external map data service and the device's location permissions.
- Do not use the prototype as the sole place to store critical medical records or as an emergency-response service.

## Contributing

Suggestions, bug reports, and improvements are welcome. You can open an issue or submit a pull request through the GitHub repository.

## Project

**Repository:** https://github.com/shamikiselectrik/Niramaya  
**Live application:** https://niramaya-rose.vercel.app/

---

*Built with Flutter and Dart for HACKQUIRE at OMEGA 6.0.*
