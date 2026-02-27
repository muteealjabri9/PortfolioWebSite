import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:google_fonts/google_fonts.dart';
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

 // static const Color _primary = Color(0xFF6750A4);
  static const Color _primary = Color(0xFF24C0B0);
  static const Color _secondary = Color(0xFF625B71);
  static const Color _tertiary = Color(0xFF7D5260);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Mutee Aljabri',
      theme: ThemeData(
        fontFamily: "tjwal",
        colorScheme: ColorScheme.fromSeed(
          seedColor: _primary,
          primary: _primary,
          secondary: _secondary,
          tertiary: _tertiary,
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
        fontFamily:"tjwal",
        colorScheme: ColorScheme.fromSeed(
          seedColor: _primary,
          primary: _primary,
          secondary: _secondary,
          tertiary: _tertiary,
          brightness: Brightness.dark,
        ),
        textTheme: GoogleFonts.interTextTheme(ThemeData.dark().textTheme.copyWith(

        )),
        //textTheme: "tjwal",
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
  Future<void> _launchUrl(String url) async {
    final uri = Uri.tryParse(url);
    if (uri == null) return;
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri, mode: LaunchMode.externalApplication);
    }
  }
  FloatingActionButton buildFloating(){

    return
      FloatingActionButton(
        backgroundColor: Colors.transparent,
        onPressed: (){
          _launchUrl("https://wa.me/967733736075");
        },
        child: SvgPicture.asset("assets/images/wa.svg"),
      );
  }
late PopupMenu menu;
  GlobalKey btnKey = GlobalKey();

  @override
  Widget build(BuildContext context) {
    final responsive = context.responsive;

    return Scaffold(
      floatingActionButton: buildFloating(),
      appBar: _appBarVisible
          ? AppBar(
              leading: responsive.isMobile?
              IconButton(
                  key:
                  btnKey,
                  onPressed: (){

                menu= PopupMenu(

                  config: MenuConfig.forList(

                    backgroundColor: Theme.of(context).scaffoldBackgroundColor,
                    lineColor:Colors.white
                  ),
                    items: [
                      MenuItem(title: 'Home',
                          textStyle: Theme.of(
                            context,
                          ).textTheme.headlineSmall?.copyWith(color: Colors.white,fontSize: 11),
                          image: Icon(Icons.home, color: Colors.white,)),
                      MenuItem(title: 'About Me', textStyle:
                      Theme.of(
                        context,
                      ).textTheme.headlineSmall?.copyWith(color: Colors.white,fontSize:11)
                          ,image: Icon(Icons.mail, color: Colors.white,)),
                      MenuItem(title: 'Projects',textStyle: Theme.of(
                        context,
                      ).textTheme.headlineSmall?.copyWith(color:

                      Colors.white ,fontSize:11), image: Icon(Icons.apps, color: Colors.white,)),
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
              }, icon:Icon(Icons.menu,color: Colors.white,))
        :null,
              title: const Text(''),
              backgroundColor: Theme.of(context).scaffoldBackgroundColor,
              actions: responsive.isMobile
                  ? null
                  : [
                      TextButton(
                        onPressed: () => _scrollToSection(_keyHome),
                        child: const Text('Home'),
                      ),
                      TextButton(
                        onPressed: () => _scrollToSection(_keyAbout),
                        child: const Text('About me'),
                      ),
                      TextButton(
                        onPressed: () => _scrollToSection(_keyProjects),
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
                      image: DecorationImage(
                        image: AssetImage('assets/images/profile.jpg'),
                        fit: BoxFit.cover,
                      ),
                      //  color: Theme.of(context).colorScheme.primaryContainer,
                    ),
                    child: Text(
                      'Mutee Aljabri',
                      style: Theme.of(
                        context,
                      ).textTheme.headlineSmall?.copyWith(color: Colors.black),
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
