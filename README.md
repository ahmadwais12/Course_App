# Pouyan Education

Unified Flutter app for the Pouyan Education EMIS workspace.

This project combines the former `course_team` (staff/admin) and `course_users` (student/guardian) apps into one codebase. It includes every page from the Pouyan web app and runs on:

- Android phones and tablets
- iOS, iPod, and iPad
- Windows, Linux, and macOS

## Layouts

- **Desktop (>= 1024px):** same shell as the Pouyan web app — floating sidebar, rounded header, theme, notifications, profile.
- **Tablet / iPad (600–1023px):** original touch layouts with wider spacing.
- **Phone / iPod (< 600px):** original mobile layouts and bottom navigation.

Open **Screen sizes** (`/screen-sizes`) as the reference page for each viewport.

## Run

```bash
flutter pub get
flutter run -d windows
flutter run -d android
```

Branding (name, logos, theme) matches the Pouyan web workspace.
