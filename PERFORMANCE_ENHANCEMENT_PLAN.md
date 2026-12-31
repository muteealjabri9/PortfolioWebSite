# Website Performance & Smoothness Enhancement Plan

**Target:** Mutee Aljabri Portfolio (`my_portfolio` — Flutter Web)  
**Goal:** Fast First Contentful Paint (FCP), minimal bundle & asset payload, and consistent 60/120 FPS scrolling and animations.

---

## 1. Current Bottlenecks Identified in the Codebase

1. **Unoptimized Image Assets (`assets/images/`):**
   - `new-logo.png`: **441 KB** (`1254 × 1254` px)
   - `project1.png`–`project6.png`: **312 KB – 512 KB** each (~2.0 MB total for 6 thumbnails)
   - `profile.jpg`: **157 KB**
   - In `lib/widgets/portfolio_image.dart`, `memCacheWidth`/`memCacheHeight` are passed to `CachedNetworkImage`, **but `Image.asset` does not receive `cacheWidth`/`cacheHeight`**, causing full-resolution bitmaps to be decoded into GPU memory.
2. **Blank Boot Screen on Web (`web/index.html`):**
   - `web/index.html` loads `flutter_bootstrap.js` with an empty `<body>`, leaving users staring at a blank screen until the Flutter engine + Dart bundle download and initialize.
3. **Excessive `VisibilityDetector` & `Opacity` Overhead (`lib/widgets/animate_when_visible.dart`):**
   - Every card, skill chip, and footer social icon wraps itself in an independent `VisibilityDetector` using `key: ValueKey(identityHashCode(this))`.
   - When off-screen, each widget renders `Opacity(opacity: 0, child: widget.child)` — which still builds and lays out the subtree and creates a compositor opacity layer.
4. **Monolithic Scroll Tree (`lib/main.dart`):**
   - `PortfolioPage` uses `SingleChildScrollView` + `Column` containing all sections at once without `RepaintBoundary` isolation. Scrolling or hovering repaints adjacent sections unnecessarily.
5. **Runtime Google Fonts Network Fetch (`lib/main.dart`):**
   - `GoogleFonts.interTextTheme(...)` fetches `Inter` font files from `fonts.googleapis.com` at runtime on first load, delaying text rendering or causing layout shift (FOUT).
6. **Redundant Re-parsing & Dead Code:**
   - `PortfolioRepository.loadPortfolio()` (`lib/services/portfolio_repository.dart`) has no in-memory cache; any retry re-reads and decodes `assets/data.json` on the main isolate.
   - `lib/main.dart` and `lib/screens/` contain unused imports (`url_launcher`), unused `_onDownloadCv`, and dead `_onScroll` / `PopupMenu` code.

---

## 2. Actionable Performance Enhancements

### Phase 1: Asset Compression & Memory Decoding (High Impact)
1. **Compress & Resize Images:**
   - Convert `project1.png`–`project6.png` and `profile.jpg` to **WebP** (or compressed PNG/JPEG) sized to 2× their maximum rendered dimensions (e.g., max `800px` wide for project cards, `512px` for `new-logo.png`). Target **< 80 KB** per project image (reducing total image payload by ~75%).
2. **Decode at Display Size (`lib/widgets/portfolio_image.dart`):**
   - Pass `cacheWidth: memCacheWidth` and `cacheHeight: memCacheHeight` to `Image.asset(...)` as well as `CachedNetworkImage(...)`.
3. **Precache Above-the-Fold Assets:**
   - Call `precacheImage(const AssetImage('assets/images/profile.jpg'), context)` and `precacheImage(const AssetImage('assets/images/new-logo.png'), context)` once in `didChangeDependencies` of `PortfolioPage` so the hero renders instantaneously with zero decode jank.

### Phase 2: Fast Web Startup & Font Bundling (High Impact)
1. **Branded HTML/CSS Splash Screen (`web/index.html`):**
   - Add a lightweight inline `<style>` + `<div id="splash">` (dark `#0A0E17` background with the `<MA` logo and subtle CSS pulse) that displays immediately at 0ms and is removed on the `flutter-first-frame` event.
2. **Eliminate Runtime Font Network Requests:**
   - Bundle `Inter` `.ttf`/`.woff2` files locally in `assets/fonts/` (declared in `pubspec.yaml`) and set `GoogleFonts.config.allowRuntimeFetching = false` (or reference `fontFamily: 'Inter'` directly). This removes external `fonts.googleapis.com` round-trips and eliminates font swap flicker.
3. **Enable WebAssembly (`--wasm`) Builds:**
   - `flutter build web` already reports `Wasm dry run succeeded`. Build production releases with `flutter build web --wasm` to use Skwasm + Dart Wasm GC for faster startup and smoother frame times on Chromium/Edge/Firefox.

### Phase 3: Smooth 60/120 FPS Scrolling & Animations (Medium-High Impact)
1. **Isolate Sections with `RepaintBoundary` (`lib/main.dart`):**
   - Wrap `HomeSection`, `AboutSection`, `ProjectsSection`, and `PortfolioFooter` in `RepaintBoundary` widgets (or migrate `SingleChildScrollView` + `Column` to `CustomScrollView` with `SliverToBoxAdapter` + `RepaintBoundary`) so animations or hover effects in one section never trigger repaints in others.
2. **Optimize `AnimateWhenVisible` (`lib/widgets/animate_when_visible.dart`):**
   - Replace `ValueKey(identityHashCode(this))` with a stable `GlobalObjectKey` or section-level key so rebuilds don't recreate `VisibilityDetector` state.
   - Instead of wrapping dozens of small items (chips, social icons) in individual `VisibilityDetector`s, trigger staggered animations from **one `VisibilityDetector` per section** (or disable `VisibilityDetector` overhead on already-visible hero content).
   - Reduce `VisibilityDetectorController.instance.updateInterval` or keep default only for section-level triggers.
3. **Hoist Theme & Responsive Lookups:**
   - Compute `Theme.of(context)` and `context.responsive` once at the top of `build` in `home_section.dart`, `about_section.dart`, `projects_section.dart`, and `portfolio_footer.dart`, rather than inside `.map(...)` item builders.

### Phase 4: Caching, Cleanups & Deployment Headers
1. **Cache `PortfolioData` (`lib/services/portfolio_repository.dart`):**
   - Memoize the loaded `PortfolioData` instance in `PortfolioRepository` (with an optional `forceRefresh` flag) so `assets/data.json` is decoded only once.
2. **Remove Dead Code & Unused Imports:**
   - Remove unused `url_launcher` imports in `lib/main.dart`, `lib/screens/home_section.dart`, and `lib/screens/projects_section.dart`.
   - Remove unused `_onDownloadCv` in `lib/screens/home_section.dart` and dead `_onScroll` in `lib/main.dart`.
3. **Static Asset Caching on Hosting / Server:**
   - Configure `Cache-Control: public, max-age=31536000, immutable` for hashed/versioned assets (`assets/`, `canvaskit/`, `*.wasm`, `*.js`), and `Cache-Control: no-cache` for `index.html` and `flutter_service_worker.js`.

---

## 3. Verification & Benchmarks

- [ ] Measure baseline vs. post-optimization using **Chrome Lighthouse** (Performance, FCP, LCP, CLS, TBT).
- [ ] Profile scroll & hover frames in **Chrome DevTools Performance** tab and **Flutter DevTools** (ensure no frame > 16.6 ms / 8.3 ms).
- [ ] Verify production build with `flutter build web --wasm` and test in Chrome & Edge.
