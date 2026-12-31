import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:my_portfolio/utilty/helper_methods.dart';
import 'package:popup_menu/popup_menu.dart';
import 'package:url_launcher/url_launcher.dart';

import 'models/portfolio_data.dart';
import 'screens/about_section.dart';
import 'screens/home_section.dart';
import 'screens/projects_section.dart';
import 'services/portfolio_repository.dart';
import 'widgets/loading_skeleton.dart';
import 'widgets/portfolio_footer.dart';
import 'widgets/responsive_layout.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  static const Color _primary = Color(0xFF074EE9);
  static const Color _secondary = Color(0xFF0EA5E9);
  static const Color _tertiary = Color(0xFF6366F1);
  static const Color _darkBackground = Color(0xFF0A0E17);
  static const Color _darkSurface = Color(0xFF111827);
  static const Color _darkSurfaceElevated = Color(0xFF1E293B);
  static const Color _lightBackground = Color(0xFFF8FAFC);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Mutee Aljabri | Software Engineer',
      theme: ThemeData(
        fontFamily: "tjwal",
        scaffoldBackgroundColor: _lightBackground,
        colorScheme: ColorScheme.fromSeed(
          seedColor: _primary,
          primary: _primary,
          secondary: _secondary,
          tertiary: _tertiary,
          surface: Colors.white,
          brightness: Brightness.light,
        ),
        textTheme: GoogleFonts.interTextTheme(Theme.of(context).textTheme),
        useMaterial3: true,
        cardTheme: CardThemeData(
          elevation: 2,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          clipBehavior: Clip.antiAlias,
        ),
      ),
      darkTheme: ThemeData(
        fontFamily: "tjwal",
        scaffoldBackgroundColor: _darkBackground,
        colorScheme: ColorScheme.fromSeed(
          seedColor: _primary,
          primary: _primary,
          secondary: _secondary,
          tertiary: _tertiary,
          surface: _darkSurface,
          surfaceContainerHighest: _darkSurfaceElevated,
          brightness: Brightness.dark,
        ),
        textTheme: GoogleFonts.interTextTheme(ThemeData.dark().textTheme),
        useMaterial3: true,
        cardTheme: CardThemeData(
          elevation: 2,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          clipBehavior: Clip.antiAlias,
        ),
      ),
      themeMode: ThemeMode.dark,
      home: const PortfolioPage(),
    );
  }
}

class _SectionAnchor extends StatefulWidget {
  const _SectionAnchor({super.key, required this.child});

  final Widget child;

  @override
  State<_SectionAnchor> createState() => _SectionAnchorState();
}

class _SectionAnchorState extends State<_SectionAnchor> {
  @override
  Widget build(BuildContext context) => widget.child;
}

class PortfolioPage extends StatefulWidget {
  const PortfolioPage({super.key});

  @override
  State<PortfolioPage> createState() => _PortfolioPageState();
}

class _PortfolioPageState extends State<PortfolioPage> {
  final ScrollController _scrollController = ScrollController();
  final GlobalKey<_SectionAnchorState> _keyHome =
      GlobalKey<_SectionAnchorState>();
  final GlobalKey<_SectionAnchorState> _keyAbout =
      GlobalKey<_SectionAnchorState>();
  final GlobalKey<_SectionAnchorState> _keyProjects =
      GlobalKey<_SectionAnchorState>();

  Future<PortfolioData>? _portfolioFuture;
  double _lastScrollOffset = 0;
  bool _appBarVisible = true;

  @override
  void initState() {
    super.initState();
    _portfolioFuture = PortfolioRepository().loadPortfolio();
    //_scrollController.addListener(_onScroll);
  }

  void _onScroll() {
    final offset = _scrollController.offset;
    if (offset > 100 && offset > _lastScrollOffset && _appBarVisible) {
      setState(() => _appBarVisible = false);
    } else if (offset < _lastScrollOffset && !_appBarVisible) {
      setState(() => _appBarVisible = true);
    }
    _lastScrollOffset = offset;
  }

  void _retryLoad() {
    setState(() {
      _portfolioFuture = PortfolioRepository().loadPortfolio();
    });
  }

  void _scrollToSection(GlobalKey<_SectionAnchorState> key) {
    final context = key.currentContext;
    if (context != null) {
      Scrollable.ensureVisible(
        context,
        duration: const Duration(milliseconds: 400),
        curve: Curves.easeInOut,
      );
    }
  }

  @override
  void dispose() {
    _scrollController.removeListener(_onScroll);
    _scrollController.dispose();
    super.dispose();
  }


  FloatingActionButton buildFloating(ThemeData theme) {
    return FloatingActionButton(
      backgroundColor: theme.colorScheme.surface,
      elevation: 4,
      shape: CircleBorder(
        side: BorderSide(
          color: theme.colorScheme.primary.withValues(alpha: 0.4),
        ),
      ),
      onPressed: () {
        openUrl("https://wa.me/967733736075");
      },
      child: SvgPicture.asset("assets/images/wa.svg"),
    );
  }
late PopupMenu menu;
  GlobalKey btnKey = GlobalKey();

  @override
  Widget build(BuildContext context) {
    final responsive = context.responsive;
    final theme = Theme.of(context);

    return Scaffold(
      floatingActionButton: buildFloating(theme),
      appBar: _appBarVisible
          ? AppBar(
              leading: responsive.isMobile?
              IconButton(
                  key:
                  btnKey,
                  onPressed: (){

                menu= PopupMenu(

                  config: MenuConfig.forList(

                    backgroundColor: theme.colorScheme.surface,
                    lineColor: theme.colorScheme.outlineVariant,
                  ),
                    items: [
                      MenuItem(title: 'Home',
                          textStyle: theme.textTheme.headlineSmall?.copyWith(color: theme.colorScheme.onSurface, fontSize: 11),
                          image: Icon(Icons.home, color: theme.colorScheme.primary)),
                      MenuItem(title: 'About Me', textStyle:
                      theme.textTheme.headlineSmall?.copyWith(color: theme.colorScheme.onSurface, fontSize: 11)
                          ,image: Icon(Icons.mail, color: theme.colorScheme.primary)),
                      MenuItem(title: 'Projects',textStyle: theme.textTheme.headlineSmall?.copyWith(color:
                      theme.colorScheme.onSurface, fontSize: 11), image: Icon(Icons.apps, color: theme.colorScheme.primary)),
                    ],
                    onClickMenu: (item){
                    if(item.menuTitle == 'Home'){
                      _scrollToSection(_keyHome);
                    }
                    else if(item.menuTitle == 'About Me'){
                      _scrollToSection(_keyAbout);

                    }
                    else if(item.menuTitle == 'Projects'){
                      _scrollToSection(_keyProjects);
                    }
                  },
                    onShow: (){},
                    onDismiss: (){}, context: context);
                menu.show(widgetKey: btnKey);
              }, icon: Icon(Icons.menu, color: theme.colorScheme.onSurface))
        :null,
              title: InkWell(
                onTap: () => _scrollToSection(_keyHome),
                borderRadius: BorderRadius.circular(8),
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 4),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Image.asset(
                        'assets/images/new-logo.png',
                        height: 28,
                        fit: BoxFit.contain,
                      ),
                      const SizedBox(width: 10),
                      Text(
                        'Mutee Aljabri',
                        style: theme.textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.w700,
                          letterSpacing: -0.3,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              backgroundColor: theme.scaffoldBackgroundColor,
              elevation: 0,
              scrolledUnderElevation: 0,
              actions: responsive.isMobile
                  ? null
                  : [
                      TextButton(
                        onPressed: () => _scrollToSection(_keyHome),
                        style: TextButton.styleFrom(
                          foregroundColor: theme.colorScheme.onSurface,
                        ),
                        child: const Text('Home'),
                      ),
                      TextButton(
                        onPressed: () => _scrollToSection(_keyAbout),
                        style: TextButton.styleFrom(
                          foregroundColor: theme.colorScheme.onSurface,
                        ),
                        child: const Text('About me'),
                      ),
                      TextButton(
                        onPressed: () => _scrollToSection(_keyProjects),
                        style: TextButton.styleFrom(
                          foregroundColor: theme.colorScheme.onSurface,
                        ),
                        child: const Text('Projects'),
                      ),
                    ],
            )
          : null,
      drawer: responsive.isMobile
          ? Drawer(
              child: ListView(
                padding: EdgeInsets.zero,
                children: [
                  DrawerHeader(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                        colors: [
                          theme.scaffoldBackgroundColor,
                          theme.colorScheme.primary.withValues(alpha: 0.28),
                        ],
                      ),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        Image.asset(
                          'assets/images/new-logo.png',
                          height: 44,
                          fit: BoxFit.contain,
                        ),
                        const SizedBox(height: 12),
                        Text(
                          'Mutee Aljabri',
                          style: theme.textTheme.headlineSmall?.copyWith(
                            fontWeight: FontWeight.w700,
                            color: theme.colorScheme.onSurface,
                          ),
                        ),
                      ],
                    ),
                  ),
                  ListTile(
                    title: const Text('Home'),
                    onTap: () {
                      Navigator.pop(context);
                      _scrollToSection(_keyHome);
                    },
                  ),
                  ListTile(
                    title: const Text('About me'),
                    onTap: () {
                      Navigator.pop(context);
                      _scrollToSection(_keyAbout);
                    },
                  ),
                  ListTile(
                    title: const Text('Projects'),
                    onTap: () {
                      Navigator.pop(context);
                      _scrollToSection(_keyProjects);
                    },
                  ),
                ],
              ),
            )
          : null,
      body: FutureBuilder<PortfolioData>(
        future: _portfolioFuture,
        builder: (context, snapshot) {
          if (snapshot.hasError) {
            return Center(
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      Icons.error_outline,
                      size: 48,
                      color: Theme.of(context).colorScheme.error,
                    ),
                    const SizedBox(height: 16),
                    Text(
                      'Something went wrong',
                      style: Theme.of(context).textTheme.titleMedium,
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 8),
                    Text(
                      '${snapshot.error}',
                      style: Theme.of(context).textTheme.bodySmall,
                      textAlign: TextAlign.center,
                      maxLines: 3,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 24),
                    FilledButton.icon(
                      onPressed: _retryLoad,
                      icon: const Icon(Icons.refresh),
                      label: const Text('Retry'),
                    ),
                  ],
                ),
              ),
            );
          }
          if (!snapshot.hasData) {
            return const LoadingSkeleton();
          }
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const LoadingSkeleton();
          }

          final data = snapshot.data!;
          return SingleChildScrollView(
            controller: _scrollController,
            child: Column(
              children: [
                _SectionAnchor(
                  key: _keyHome,
                  child: Semantics(
                    label: 'Home section',
                    child: HomeSection(data: data),
                  ),
                ),
                SizedBox(height: responsive.sectionSpacing),
                _SectionAnchor(
                  key: _keyAbout,
                  child: Semantics(
                    label: 'About me section',
                    child: AboutSection(data: data),
                  ),
                ),
                SizedBox(height: responsive.sectionSpacing),
                _SectionAnchor(
                  key: _keyProjects,
                  child: Semantics(
                    label: 'Projects section',
                    child: ProjectsSection(data: data),
                  ),
                ),
                PortfolioFooter(personalInfo: data.personalInfo),
              ],
            ),
          );
        },
      ),
    );
  }
}
