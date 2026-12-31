# Mutee Aljabri — Portfolio

A responsive Flutter portfolio app showcasing **Mutee Aljabri** as a Full Stack Developer. It runs on web and mobile with a single-page layout, dark theme, and content driven by JSON data.

---

## About the Project

This portfolio presents:

- **Home** — Hero with name, tagline, short bio, profile image, CV download, and social links (LinkedIn, Twitter, Instagram, Facebook, GitHub).
- **About Me** — Experience, education, skills (with levels), and technologies (with icons and levels).
- **Projects** — Grid of projects (e.g. Find the Difference, Word Hunt, News Now, Electronic Tasbeeh, Library Management API, Task Management API) with images, descriptions, tech tags, and links (Google Play, GitHub).

Content is loaded from `assets/data.json`, so you can update the portfolio without changing code.

---

## Features

- **Responsive layout** — Adapts to mobile and desktop (web); different navigation (drawer/popup menu on mobile, top nav on desktop).
- **Single-page navigation** — Smooth scroll to Home, About Me, and Projects via app bar or menu.
- **Dark theme** — Material 3 dark theme by default; light/dark color scheme support.
- **Animations** — Section and card animations (e.g. `flutter_animate`, visibility-based).
- **WhatsApp FAB** — Floating action button linking to WhatsApp.
- **Error handling** — Retry UI when portfolio data fails to load.
- **Loading state** — Skeleton loading while data is fetched.

---

## Tech Stack

- **Flutter** (SDK ^3.10.4)
- **Google Fonts** (Inter)
- **Custom font** — Tajawal (`tjwal`)
- **url_launcher** — External links (social, projects, WhatsApp)
- **flutter_svg** — SVG icons (e.g. social, WhatsApp)
- **cached_network_image** — Cached images
- **flutter_animate** — Animations
- **popup_menu** — Mobile menu
- **path_provider** / **open_file** — CV open/download

---

## Screenshots

### Web

![Portfolio — Web](screenshots/web.png)

### Mobile

![Portfolio — Mobile](screenshots/mobile.png)

---

## Project Structure (high level)

```
lib/
├── main.dart                 # App entry, theme, single-page layout, nav, FAB
├── models/                   # portfolio_data, personal_info, project, skill, etc.
├── screens/                  # home_section, about_section, projects_section
├── services/                 # portfolio_repository, cv_opener (io/stub)
└── widgets/                  # responsive_layout, loading_skeleton, portfolio_footer, etc.
assets/
├── data.json                 # Portfolio content (personal info, education, experience, skills, projects)
├── images/                   # profile, project images, SVG icons
├── fonts/                    # tajawal
└── Mutee Ghalib Ali Aljabri.pdf
```

---

## Getting Started

### Prerequisites

- Flutter SDK (^3.10.4)
- Dart 3.x

### Run the app

```bash
# Install dependencies
flutter pub get

# Run on Chrome (web)
flutter run -d chrome

# Run on connected device/emulator
flutter run
```

### Build for production

```bash
# Web
flutter build web

# Android
flutter build apk
```

---

## Data

Portfolio content is in **`assets/data.json`**. It includes:

- `personal_info` — name, tagline, about, email, phone, address, profile image, CV path, social links
- `education` — schools (name, degree, year)
- `experience` — companies (name, position, description, year)
- `skills` — name, level (e.g. percentage)
- `technologies` — name, icon, level
- `projects` — name, image, description, URLs, technologies, tags, year

Edit this file to change the displayed content without modifying the app code.

---

## License

Private project. All rights reserved.
