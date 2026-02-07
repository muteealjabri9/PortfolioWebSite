# Portfolio App – Task List

Tasks derived from tech lead / senior engineer discussions. Covers structure, responsive design (Home, About Me, Projects), and section animations.

---

## Task files (1–6)

| # | File | Description |
|---|------|-------------|
| 1 | [tasks/01-project-setup-and-data.md](tasks/01-project-setup-and-data.md) | Project setup & data |
| 2 | [tasks/02-app-structure-and-theme.md](tasks/02-app-structure-and-theme.md) | App structure & theme |
| 3 | [tasks/03-home-screen.md](tasks/03-home-screen.md) | Home screen |
| 4 | [tasks/04-about-me-section.md](tasks/04-about-me-section.md) | About me section |
| 5 | [tasks/05-projects-section.md](tasks/05-projects-section.md) | Projects section |
| 6 | [tasks/06-animations.md](tasks/06-animations.md) | Animations (all sections) |

---

## 7. Polish & optional

- [ ] **CV asset** – Add `assets/cv.pdf` and wire "Download CV" to open or download it.
- [ ] **Reduce motion** – Optional: respect reduced-motion preference (shorten or skip animations).
- [ ] **Loading/error** – Handle JSON load failure and missing project images gracefully.
- [ ] **SEO / meta (web)** – Update `web/index.html` title and description for portfolio.

---

## Suggested `lib/` structure

```
lib/
  main.dart
  models/
    portfolio_data.dart
    personal_info.dart
    education.dart
    experience.dart
    skill.dart
    technology.dart
    project.dart
  services/
    portfolio_repository.dart
  widgets/
    responsive_layout.dart
    section_container.dart   # padding + max width per section
  screens/
    home_section.dart
    about_section.dart
    projects_section.dart
```

Use global keys or scroll controller + section offsets for "scroll to section" from app bar / drawer.
