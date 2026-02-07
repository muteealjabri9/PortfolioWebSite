import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

import '../models/portfolio_data.dart';
import '../models/project.dart';
import '../widgets/animate_when_visible.dart';
import '../widgets/responsive_layout.dart';
import '../widgets/section_container.dart';

class HomeSection extends StatelessWidget {
  const HomeSection({
    super.key,
    required this.data,
    this.cvUrl,
  });

  final PortfolioData data;
  /// Optional CV URL (e.g. external link or use assets/cv.pdf via a hosted URL).
  /// If null, Download CV opens mailto with email.
  final String? cvUrl;

  Widget _heroContent(BuildContext context, ResponsiveLayout responsive) {
    final info = data.personalInfo;
    final textContent = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          info.name,
          style: Theme.of(context).textTheme.headlineLarge?.copyWith(
                fontWeight: FontWeight.bold,
              ),
        ),
        const SizedBox(height: 8),
        Text(
          info.about,
          style: Theme.of(context).textTheme.bodyLarge,
          maxLines: 3,
          overflow: TextOverflow.ellipsis,
        ),
      ],
    );

    if (responsive.isMobile) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [textContent],
      );
    }
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(child: textContent),
        // Optional profile image placeholder (no image URL in data yet)
        const SizedBox(width: 24),
      ],
    );
  }

  Widget _socialLinks(BuildContext context) {
    final links = data.personalInfo.socialMedia;
    if (links.isEmpty) return const SizedBox.shrink();

    return Wrap(
      spacing: 12,
      runSpacing: 8,
      children: links.toList().asMap().entries.map((entry) {
        final index = entry.key;
        final link = entry.value;
        final icon = _iconFor(link.icon);
        return AnimateWhenVisible(
          delayMs: 80 * (index + 1),
          durationMs: 350,
          child: IconButton(
            icon: Icon(icon),
            onPressed: () => _launchUrl(link.url),
            tooltip: link.name,
            style: IconButton.styleFrom(
              backgroundColor: Theme.of(context).colorScheme.surfaceContainerHighest,
            ),
          ),
        );
      }).toList(),
    );
  }

  IconData _iconFor(String name) {
    switch (name.toLowerCase()) {
      case 'linkedin':
        return Icons.business_center;
      case 'github':
        return Icons.code;
      case 'twitter':
        return Icons.campaign;
      case 'instagram':
        return Icons.camera_alt;
      case 'facebook':
        return Icons.share;
      default:
        return Icons.link;
    }
  }

  Future<void> _launchUrl(String url) async {
    final uri = Uri.tryParse(url);
    if (uri == null) return;
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri, mode: LaunchMode.externalApplication);
    }
  }

  void _onDownloadCv() {
    if (cvUrl != null && cvUrl!.isNotEmpty) {
      _launchUrl(cvUrl!);
    } else {
      final email = data.personalInfo.email;
      if (email.isNotEmpty) {
        _launchUrl('mailto:$email');
      }
    }
  }

  List<Project> get _featuredProjects =>
      data.projects.where((p) => p.isFeatured).toList();

  @override
  Widget build(BuildContext context) {
    final responsive = context.responsive;
    final featured = _featuredProjects;

    return SectionContainer(
      child: SizedBox(
        width: double.infinity,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            SizedBox(height: MediaQuery.paddingOf(context).top + 24),
            AnimateWhenVisible(
              durationMs: 450,
              slideBegin: 0.15,
              child: _heroContent(context, responsive),
            ),
            const SizedBox(height: 24),
            _socialLinks(context),
            const SizedBox(height: 20),
            AnimateWhenVisible(
              delayMs: 100 + (data.personalInfo.socialMedia.length * 80),
              durationMs: 350,
              child: FilledButton.icon(
                onPressed: _onDownloadCv,
                icon: const Icon(Icons.download),
                label: const Text('Download CV'),
              ),
            ),
            if (featured.isNotEmpty) ...[
              SizedBox(height: responsive.sectionSpacing),
              AnimateWhenVisible(
                durationMs: 400,
                child: Text(
                  'Featured projects',
                  style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                        fontWeight: FontWeight.w600,
                      ),
                ),
              ),
              const SizedBox(height: 16),
              LayoutBuilder(
                builder: (context, constraints) {
                  final crossAxisCount = responsive.gridColumns.clamp(1, 3);
                  return GridView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: crossAxisCount,
                      childAspectRatio: 0.85,
                      crossAxisSpacing: 16,
                      mainAxisSpacing: 16,
                    ),
                    itemCount: featured.length,
                    itemBuilder: (context, index) => AnimateWhenVisible(
                      delayMs: 120 * (index + 1),
                      durationMs: 400,
                      child: _FeaturedProjectCard(project: featured[index]),
                    ),
                  );
                },
              ),
            ],
            const SizedBox(height: 80),
          ],
        ),
      ),
    );
  }
}

class _FeaturedProjectCard extends StatelessWidget {
  const _FeaturedProjectCard({required this.project});

  final Project project;

  Future<void> _openUrl(String url) async {
    final uri = Uri.tryParse(url);
    if (uri == null) return;
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri, mode: LaunchMode.externalApplication);
    }
  }

  @override
  Widget build(BuildContext context) {
    final url = project.urls.isNotEmpty ? project.urls.first.url : null;

    return Card(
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
                : CachedNetworkImage(
                    imageUrl: project.image,
                    fit: BoxFit.cover,
                    placeholder: (_, __) => const Center(
                      child: CircularProgressIndicator(),
                    ),
                    errorWidget: (_, __, ___) => Icon(
                      Icons.broken_image,
                      size: 48,
                      color: Theme.of(context).colorScheme.error,
                    ),
                  ),
          ),
          Padding(
            padding: const EdgeInsets.all(12),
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
                const SizedBox(height: 4),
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
                        .map((t) => Chip(
                              label: Text(t, style: const TextStyle(fontSize: 11)),
                              padding: EdgeInsets.zero,
                              materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
                            ))
                        .toList(),
                  ),
                ],
                const SizedBox(height: 8),
                if (url != null)
                  FilledButton.tonal(
                    onPressed: () => _openUrl(url),
                    style: FilledButton.styleFrom(
                      minimumSize: const Size(double.infinity, 36),
                    ),
                    child: const Text('View project'),
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
