import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:url_launcher/url_launcher.dart';

import '../models/portfolio_data.dart';
import '../models/project.dart';
import '../widgets/animate_when_visible.dart';
import '../widgets/portfolio_image.dart';
import '../widgets/responsive_layout.dart';
import '../widgets/section_container.dart';

class ProjectsSection extends StatelessWidget {
  const ProjectsSection({super.key, required this.data});

  final PortfolioData data;

  @override
  Widget build(BuildContext context) {
    final responsive = context.responsive;
    final projects = data.projects;
    final crossAxisCount = responsive.gridColumns.clamp(1, 3);

    return SectionContainer(
      child: SizedBox(
        width: double.infinity,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            const SizedBox(height: 48),
            AnimateWhenVisible(
              durationMs: 450,
              slideBegin: 0.15,
              child: Text(
                'All projects',
                style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
              ),
            ),
            const SizedBox(height: 24),
            if (projects.isEmpty)
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 32),
                child: Text(
                  'No projects yet.',
                  style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                        color: Theme.of(context).colorScheme.onSurfaceVariant,
                      ),
                ),
              )
            else
              LayoutBuilder(
                builder: (context, constraints) {
                  return GridView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: crossAxisCount,
                      childAspectRatio: 0.82,
                      crossAxisSpacing: 20,
                      mainAxisSpacing: 20,
                    ),
                    itemCount: projects.length,
                    itemBuilder: (context, index) => AnimateWhenVisible(
                      delayMs: 100 * (index + 1),
                      durationMs: 400,
                      child: _ProjectCard(
                        project: projects[index],
                        enableHover: responsive.isWeb || responsive.isTablet,
                      ),
                    ),
                  );
                },
              ),
            const SizedBox(height: 80),
          ],
        ),
      ),
    );
  }
}

class _ProjectCard extends StatefulWidget {
  const _ProjectCard({
    required this.project,
    required this.enableHover,
  });

  final Project project;
  final bool enableHover;

  @override
  State<_ProjectCard> createState() => _ProjectCardState();
}

class _ProjectCardState extends State<_ProjectCard> {
  bool _hovered = false;

  Future<void> _openUrl(String url) async {
    final uri = Uri.tryParse(url);
    if (uri == null) return;
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri, mode: LaunchMode.externalApplication);
    }
  }

  @override
  Widget build(BuildContext context) {
    final project = widget.project;
    final scale = widget.enableHover && _hovered ? 1.02 : 1.0;
    final elevation = widget.enableHover && _hovered ? 8.0 : 2.0;

    Widget card = Card(
      elevation: elevation,
      clipBehavior: Clip.antiAlias,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Expanded(
            flex: 3,
            child: project.image.isEmpty
                ? Container(
                    color: Theme.of(context).colorScheme.surfaceContainerHighest,
                    child: Icon(
                      Icons.image_not_supported,
                      size: 48,
                      color: Theme.of(context).colorScheme.onSurfaceVariant,
                    ),
                  )
                : PortfolioImage(
                    imagePath: project.image,
                    fit: BoxFit.cover,
                    memCacheWidth: 600,
                    memCacheHeight: 400,
                  ),
          ),
          Padding(
            padding: const EdgeInsets.all(14),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  project.name,
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.w600,
                      ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                if (project.year.isNotEmpty)
                  Text(
                    project.year,
                    style: Theme.of(context).textTheme.bodySmall,
                  ),
                const SizedBox(height: 6),
                Text(
                  project.description,
                  style: Theme.of(context).textTheme.bodySmall,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
                if (project.tags.isNotEmpty) ...[
                  const SizedBox(height: 8),
                  Wrap(
                    spacing: 6,
                    runSpacing: 4,
                    children: project.tags
                        .map(
                          (t) => Chip(
                            label: Text(t, style: const TextStyle(fontSize: 11)),
                            padding: EdgeInsets.zero,
                            materialTapTargetSize:
                                MaterialTapTargetSize.shrinkWrap,
                          ),
                        )
                        .toList(),
                  ),
                ],
                if (project.urls.isNotEmpty) ...[
                  const SizedBox(height: 10),
                  Wrap(
                    spacing: 8,
                    runSpacing: 6,
                    children: project.urls.map((u) {
                      return ActionChip(
                        //  icon: Icon(_iconForUrlName(u.name), size: 20),
                        avatar: SvgPicture.asset(
                          "assets/images/${u.name.toLowerCase()}.svg",
                          width: 24,
                          height: 24,
                          fit: BoxFit.contain,
                          placeholderBuilder: (_) =>
                              Icon(_iconForUrlName(u.name), size: 24),
                        ),
                        // avatar: Icon(_iconForUrlName(u.name), size: 20),
                        onPressed: () => _openUrl(u.url),
                        tooltip: u.name,
                        label: Text(u.name),
                        // style: IconButton.styleFrom(
                        //   padding: const EdgeInsets.all(6),
                        //   minimumSize: const Size(32, 32),
                        // ),
                      );
                    }).toList(),
                  ),
                  // Wrap(
                  //   spacing: 8,
                  //   runSpacing: 6,
                  //   children: project.urls.map((u) {
                  //     final icon = _iconForUrlName(u.name);
                  //     return IconButton(
                  //       icon: Icon(icon, size: 20),
                  //       onPressed: () => _openUrl(u.url),
                  //       tooltip: u.name,
                  //       style: IconButton.styleFrom(
                  //         padding: const EdgeInsets.all(6),
                  //         minimumSize: const Size(32, 32),
                  //       ),
                  //     );
                  //   }).toList(),
                  // ),
                ],
              ],
            ),
          ),
        ],
      ),
    );

    if (widget.enableHover) {
      card = MouseRegion(
        onEnter: (_) => setState(() => _hovered = true),
        onExit: (_) => setState(() => _hovered = false),
        cursor: SystemMouseCursors.click,
        child: AnimatedScale(
          scale: scale,
          duration: const Duration(milliseconds: 180),
          curve: Curves.easeOut,
          child: card,
        ),
      );
    }

    return card;
  }

  IconData _iconForUrlName(String name) {
    switch (name.toLowerCase()) {
      case 'github':
        return Icons.code;
      case 'website':
        return Icons.language;
      case 'demo':
        return Icons.play_circle_filled;
      default:
        return Icons.link;
    }
  }
}
