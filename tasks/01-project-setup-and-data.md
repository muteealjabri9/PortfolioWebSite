# 1. Project setup & data

- [ ] **Fix `main.dart` typos** – Add `ColorScheme.` before `fromSeed` and `MainAxisAlignment.` before `center` so the app runs.
- [ ] **Declare assets in `pubspec.yaml`** – Add `assets: [assets/data.json]` (and later `assets/cv.pdf` if used).
- [ ] **Create Dart models** – Map `data.json` into model classes under `lib/models/`:
  - `portfolio_data.dart` (root)
  - `personal_info.dart` (name, about, email, phone, address, social_media)
  - `education.dart`, `experience.dart`
  - `skill.dart`, `technology.dart`, `project.dart`
- [ ] **Create portfolio repository** – `lib/services/portfolio_repository.dart`: load and parse `assets/data.json` (e.g. `rootBundle.loadString`), return typed `PortfolioData`.
- [ ] **Add dependencies** (in `pubspec.yaml` as needed):
  - `url_launcher` – email, phone, project links, open CV.
  - `cached_network_image` – project images from URLs.
  - `visibility_detector` – scroll-triggered animations.
  - `flutter_animate` – fade/slide/stagger effects.
