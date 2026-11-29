# Skoolo: School Management App (Flutter)

Skoolo is a school app for parents and students. One home screen shows the child's profile, school alerts and quick links, and each module covers one part of daily school life: homework, attendance, timetable, exams and results.

The app talks to the Skoolo REST API (Node.js and PostgreSQL, kept in a separate repository).

## Features

| Module | What it shows |
|---|---|
| Home | Student card, school alerts, search bar, category grid, bus tracking tile |
| Homework | Homework by date and subject, attachments with image preview |
| Attendance | Monthly calendar, overview with present and absent counts, attendance history |
| Timetable | Day-wise class periods with subject and time |
| Exams | Upcoming exams with date, subject and details |
| Results | Result overview and subject-wise marks |
| Students | Logged-in student profile loaded from the API (`/api/v1/students/me`) |

## Tech stack

- **Flutter** and **Dart** (Material UI)
- **Provider** with `ChangeNotifier` controllers for state management
- **Dio** for networking, with timeouts and request logging
- **Repository pattern** for data (remote data source, repository, presenter)
- **Named routes** for navigation
- `intl` for dates and `flutter_svg` for icons

## Project structure

Code is organised feature-first, so each module keeps its own screens, widgets, controllers and models.

```
lib/
  core/            config, network (Dio client, endpoints), theme, constants, shared widgets
  features/
    home/          home screen, alerts, category grid, search
    homework/
    attendance/
    timetable/
    exams/
    results/
    students/      data source, repository, model, presenter
    dashboard/
  routes/          route names and route table
  main.dart
```

## Getting started

Requirements: Flutter SDK (Dart 3.10 or newer) and an Android emulator or device.

```bash
git clone https://github.com/brijeshch8482/skoolo-app.git
cd skoolo-app
flutter pub get
flutter run --dart-define=API_BASE_URL=http://10.0.2.2:3000
```

The API address is passed at build time with `--dart-define`, so no server URL is hardcoded in the code. If you leave it out, the app uses `http://localhost:3000`. On the Android emulator, `10.0.2.2` points to your computer's localhost.

## Status

Work in progress. The student profile is loaded from the live API. The other modules use sample data while their API endpoints are being built.

Planned next:

- Connect attendance, homework, exams and results to the API
- Login for parents and students
- Push notifications for school alerts
- Live bus tracking

## Author

**Brijesh Chaudhary**, Android and Flutter developer
[GitHub](https://github.com/brijeshch8482) · [LinkedIn](https://www.linkedin.com/in/brijeshch8482)
