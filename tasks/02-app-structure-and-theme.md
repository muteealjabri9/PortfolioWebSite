# 2. App structure & theme

- [ ] **Single scrollable layout** – One page with three main sections: Home → About Me → Projects.
- [ ] **App bar / navigation** – Logo or name; on mobile use drawer with "Home", "About me", "Projects" that scroll to sections; on tablet/web use horizontal nav links that scroll to sections (e.g. `Scrollable.ensureVisible` with keys or scroll controller).
- [ ] **Theme** – One `ThemeData` in `MaterialApp` (e.g. `ColorScheme.fromSeed`). Optional dark theme.
- [ ] **Responsive helpers** – `lib/widgets/responsive_layout.dart` (or similar): breakpoints (e.g. mobile < 600px, tablet 600–900px, web > 900px), max content width (~1200px), column counts for grids.
