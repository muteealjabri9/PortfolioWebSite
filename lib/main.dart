import 'package:flutter/material.dart';

import 'models/portfolio_data.dart';
import 'screens/about_section.dart';
import 'screens/home_section.dart';
import 'screens/projects_section.dart';
import 'services/portfolio_repository.dart';
import 'widgets/responsive_layout.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Portfolio',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
      darkTheme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.deepPurple,
          brightness: Brightness.dark,
        ),
        useMaterial3: true,
      ),
      themeMode: ThemeMode.system,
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
  final GlobalKey<_SectionAnchorState> _keyHome = GlobalKey<_SectionAnchorState>();
  final GlobalKey<_SectionAnchorState> _keyAbout = GlobalKey<_SectionAnchorState>();
  final GlobalKey<_SectionAnchorState> _keyProjects =
      GlobalKey<_SectionAnchorState>();

  late final Future<PortfolioData> _portfolioFuture =
      PortfolioRepository().loadPortfolio();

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
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final responsive = context.responsive;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Portfolio'),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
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
      ),
      drawer: responsive.isMobile
          ? Drawer(
              child: ListView(
                padding: EdgeInsets.zero,
                children: [
                  DrawerHeader(
                    decoration: BoxDecoration(
                      color: Theme.of(context).colorScheme.primaryContainer,
                    ),
                    child: Text(
                      'Portfolio',
                      style: Theme.of(context).textTheme.headlineSmall,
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
              child: Text('Error: ${snapshot.error}'),
            );
          }
          if (!snapshot.hasData) {
            return const Center(child: CircularProgressIndicator());
          }
          final data = snapshot.data!;
          return SingleChildScrollView(
            controller: _scrollController,
            child: Column(
              children: [
                _SectionAnchor(
                  key: _keyHome,
                  child: HomeSection(data: data),
                ),
                SizedBox(height: responsive.sectionSpacing),
                _SectionAnchor(
                  key: _keyAbout,
                  child: AboutSection(data: data),
                ),
                SizedBox(height: responsive.sectionSpacing),
                _SectionAnchor(
                  key: _keyProjects,
                  child: ProjectsSection(data: data),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
