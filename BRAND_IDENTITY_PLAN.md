# Website Brand & Visual Identity Plan

**Based on:** `assets/images/new-logo.png`  
**Target:** Mutee Aljabri Portfolio (`my_portfolio`)

---

## 1. Brand Essence & Logo Analysis

The new mark (`assets/images/new-logo.png`, `1254 × 1254` px) is a geometric monogram combining a code angle bracket **`<`** with the initials **`M`** and **`A`** (`<MA`):

- **Personality:** Technical, precise, modern, software-engineering-first.
- **Primary Brand Color (sampled from logo):** Electric Cobalt Blue **`#074EE9`**
- **Visual Language:** Sharp 45°–60° diagonal cuts, bold geometric strokes, high-contrast negative space, and clean developer-centric symbolism.

---

## 2. Color System & Material 3 Tokens

Currently, `lib/main.dart` uses an unrelated teal/purple palette (`_primary = #24C0B0`, `_secondary = #625B71`, `_tertiary = #7D5260`) and `web/manifest.json` uses `#FFFFFF`. Replace this with a cohesive system anchored on `#074EE9`.

### Core Palette
| Role | Hex | Usage |
|---|---|---|
| **Primary (Brand Cobalt)** | `#074EE9` | Primary CTAs, active nav states, focus rings, key highlights |
| **Primary Light / Accent** | `#3B82F6` | Dark-mode readable links, hover states, subtle gradients |
| **Primary Container (Dark)** | `#0B2559` | Selected chips, skill badges, card highlight borders |
| **Secondary (Slate Cyan)** | `#0EA5E9` | Secondary badges, subtle tech accents |
| **Dark Background** | `#0A0E17` | Main dark canvas (deep blue-black instead of flat grey) |
| **Dark Surface** | `#111827` | Cards, AppBar, Drawer, Footer surface |
| **Dark Surface Elevated** | `#1E293B` | Hover states, modals, skeleton base |
| **Light Background** | `#F8FAFC` | Light-mode canvas |
| **Light Surface** | `#FFFFFF` | Light-mode cards |
| **Text Primary (Dark)** | `#F1F5F9` | Headings and primary copy |
| **Text Muted (Dark)** | `#94A3B8` | Subtitles, metadata, footer copyright |

### Code Target (`lib/main.dart`)
- Update `_primary`, `_secondary`, and `_tertiary` in `MyApp`:
  - `_primary = Color(0xFF074EE9)`
  - `_secondary = Color(0xFF0EA5E9)`
  - `_tertiary = Color(0xFF6366F1)`
- Set `scaffoldBackgroundColor` explicitly in `darkTheme` (`#0A0E17`) and `theme` (`#F8FAFC`) so surfaces harmonize with `#074EE9`.

---

## 3. Typography & Hierarchy

- **Primary Latin Font:** Keep `Inter` (`GoogleFonts.interTextTheme`) for crisp geometric legibility that pairs with the `<MA` mark.
- **Arabic / Fallback Font:** Keep `tjwal` (`assets/fonts/tajawalregular.ttf`) as `fontFamilyFallback` / `fontFamily`.
- **Scale & Weight:**
  - Hero name / title: Bold (`FontWeight.w700`–`w800`), tight letter-spacing (`-0.5`).
  - Section headers: SemiBold (`FontWeight.w600`) with a subtle `#074EE9` accent bar or `<` prefix motif.

---

## 4. Brand Touchpoints to Update

### A. Web Shell & PWA Metadata
1. **`web/favicon.png` & `web/icons/`**
   - Generate `favicon.png` (32×32 / 64×64), `Icon-192.png`, `Icon-512.png`, `Icon-maskable-192.png`, and `Icon-maskable-512.png` from `assets/images/new-logo.png` (with ~15–20% safe-area padding for maskable icons on `#0A0E17` or `#FFFFFF` background).
2. **`web/manifest.json`**
   - Update `"name"` and `"short_name"` from `"Portfolio"` to `"Mutee Aljabri"` / `"MA Portfolio"`.
   - Update `"theme_color"` and `"background_color"` from `"#FFFFFF"` to `"#0A0E17"` (or `"#074EE9"` for theme).
3. **`web/index.html`**
   - Update `<title>` and `apple-mobile-web-app-title` from `"Portfolio"` to `"Mutee Aljabri | Software Engineer"`.
   - Add `<meta name="theme-color" content="#0A0E17">`.
   - Add `<meta property="og:image" content="icons/Icon-512.png">` and update `og:title` / `og:description`.

### B. App Navigation & Chrome (`lib/main.dart`)
1. **Top AppBar:**
   - Replace the empty `title: const Text('')` with a clickable `<MA` brand lockup (`Image.asset('assets/images/new-logo.png', height: 32)` + `"Mutee Aljabri"` text) that scrolls smoothly to `_keyHome`.
   - Style desktop nav `TextButton`s with clear hover/active `#074EE9` / `#3B82F6` indicator.
2. **Mobile Navigation:**
   - Replace the hard-coded `Colors.white` / `Colors.black` text in `PopupMenu` and `DrawerHeader` with `Theme.of(context).colorScheme` tokens.
   - Feature the `<MA` logo in the `DrawerHeader` on a `#0A0E17` / `#074EE9` branded gradient background.
3. **Floating Action Button:**
   - Style the WhatsApp FAB with a clean circular `#074EE9` or `#111827` surface with subtle border instead of `Colors.transparent`.

### C. Footer (`lib/widgets/portfolio_footer.dart`)
- Add the `<MA` logo mark (32–40 px) above the social icons.
- Replace `withOpacity(0.5)` with `.withValues(alpha: 0.5)`.
- Keep social icon buttons consistent with the `#0A0E17` / `#1E293B` surface and `#074EE9` hover border.

### D. Native Launcher Icons (`pubspec.yaml`)
- Update `flutter_launcher_icons`:
  - Change `image_path` from `"assets/images/profile.jpg"` to `"assets/images/new-logo.png"`.
  - Update `web.background_color` and `web.theme_color` from `"#FFFFFF"` to `"#0A0E17"` / `"#074EE9"`.
  - Re-run `dart run flutter_launcher_icons` to regenerate Android, iOS, and Web icons.

---

## 5. Implementation Checklist

- [ ] Export optimized/transparent-background SVG or resized PNG variants of `assets/images/new-logo.png` (e.g., `logo_mark.png` at 256×256 and `logo_mark.svg` if vectorized).
- [ ] Update `pubspec.yaml` `flutter_launcher_icons` config and regenerate icons.
- [ ] Update `web/manifest.json` and `web/index.html` metadata, titles, and theme colors.
- [ ] Update `MyApp` `ColorScheme` and `ThemeData` in `lib/main.dart` to `#074EE9` brand tokens.
- [ ] Add `<MA` logo lockup to `AppBar`, `DrawerHeader`, and `PortfolioFooter`.
- [ ] Visually verify both light and dark modes on Desktop, Tablet, and Mobile viewports.
