# 6. Animations (all sections)

- [ ] **Trigger strategy** – Animate when a section (or card) enters the viewport (e.g. `VisibilityDetector` or scroll position). Animate each element only once.
- [ ] **Home**
  - [ ] Hero (name, tagline, about): fade in + slide up (~400–500 ms).
  - [ ] Social buttons: staggered fade + slide (or scale), ~80–100 ms between each.
  - [ ] Download CV button: fade + slide after social row.
  - [ ] "Featured projects" heading: fade + slide when block is visible.
  - [ ] Featured project cards: staggered fade + slide up, ~100–150 ms between cards.
- [ ] **About me**
  - [ ] Section title: fade + slide up when section visible.
  - [ ] Subsections (Experience, Education, Skills, Technologies): staggered fade + slide, ~100 ms between.
  - [ ] Experience/education list items: staggered fade + slide (e.g. from right or up), ~60–80 ms between.
  - [ ] Skill bars: animate fill (width/progress) from 0 to target % when visible (~500–600 ms).
  - [ ] Technology chips: staggered fade + scale (e.g. 0.8→1), ~50 ms between.
- [ ] **Projects**
  - [ ] Section title: fade + slide up when section visible.
  - [ ] Project cards: staggered fade + slide up, ~80–120 ms between cards.
  - [ ] Card hover: scale (e.g. 1.02) + elevation, ~150–200 ms.
- [ ] **Curves** – Use `Curves.easeOut` (or `easeOutCubic`) for most; keep durations 300–500 ms for snappy feel.
