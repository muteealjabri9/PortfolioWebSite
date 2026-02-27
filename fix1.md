# Portfolio – Enhancements & Improvements

Suggestions from design review. Use as a checklist; implement in order of priority or pick items as needed.

---

## 1. Visual design

- [ ] **Typography** – Add 1–2 custom fonts (e.g. Google Fonts in `pubspec.yaml`) for headings vs body so hierarchy feels clearer and more “designed.”
- [ ] **Color** – Move from a single seed color to a small palette: primary, surface, and one accent (e.g. for CTAs and links). Optionally add a subtle gradient in the hero or section backgrounds.
- [ ] **Spacing** – Stick to an 8px (or 4px) grid for padding/margins so spacing feels consistent and intentional.
- [ ] **Cards** – Slightly more rounded corners, consistent shadow/elevation, and maybe a thin border or tint so cards feel more polished.

---

## 2. Hero / home

- [ ] **Profile image** – Add an optional `profile_image` URL in `data.json` and show it in the hero (stacked on mobile, side‑by‑side on tablet/web).
- [ ] **Tagline** – If you add a short tagline (e.g. “Software Engineer” or “Full‑stack developer”) under the name, the hero will read more like a real portfolio.
- [ ] **Background** – Subtle shape (e.g. circle/blob) or very light gradient behind the hero to separate it from the rest of the page.

---

## 3. UX and states

- [ ] **Loading** – While portfolio data loads, show a skeleton (shimmer) for hero + cards instead of only a spinner.
- [ ] **Errors** – If JSON or images fail, show a clear message and a “Retry” or “Open link” action instead of a blank or broken area.
- [ ] **Download CV** – If you add `cv_url` (or `cv_file`) in `data.json`, wire “Download CV” to that so it’s data‑driven and easy to change.

---

## 4. Navigation and layout

- [ ] **App bar** – On scroll down, consider hiding or shrinking the app bar; on scroll up, show it again so content has more space.
- [ ] **Footer** – Add a small footer: copyright, “Built with Flutter,” and maybe repeat social links so the page feels complete.
- [ ] **Section IDs / anchors** – If you ever add direct links (e.g. `/about`), give sections semantic IDs and scroll to them when the route loads.

---

## 5. Accessibility and performance

- [ ] **Contrast** – Check text/background contrast (e.g. WCAG AA), especially for body text and chips.
- [ ] **Focus** – Ensure keyboard/tab order is logical and focus rings are visible on buttons and links.
- [ ] **Reduced motion** – Respect `MediaQuery.disableAnimations` (or a settings toggle): skip or shorten animations when the user prefers less motion.
- [ ] **Images** – Use `cached_network_image` with a reasonable `maxWidth`/`maxHeight` (or `cacheWidth`/`cacheHeight`) so large images don’t hurt performance.

---

## 6. Content and trust

- [ ] **About** – A short “What I do” or “What I’m looking for” under the intro can make the About section feel more personal.
- [ ] **Projects** – If you have real projects, add real screenshots and short “Problem / Solution / Tech” blurbs.
- [ ] **Contact** – Make email/phone obvious (e.g. a small “Contact” block or button in the hero or footer) so the next step is clear.

---

## 7. Web-specific

- [ ] **Meta / SEO** – Set `<title>` and `<meta name="description">` in `web/index.html` (and optionally Open Graph tags) so shares and search look good.
- [ ] **PWA** – You already have `manifest.json`; ensure icons and `theme_color` match your design so “Add to home screen” looks on‑brand.

---

## Suggested order

1. **Quick wins:** Custom fonts, CV URL in data, footer, better loading/error states.
2. **Visual polish:** Color palette, hero profile image + tagline, card styling.
3. **UX:** App bar on scroll, reduced motion, accessibility pass.
4. **Content:** Real copy and project details, then SEO and PWA tweaks.
