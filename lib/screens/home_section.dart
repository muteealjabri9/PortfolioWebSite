import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:url_launcher/url_launcher.dart';

import '../services/cv_opener_stub.dart'
    if (dart.library.io) '../services/cv_opener_io.dart' as cv_opener;

import '../models/portfolio_data.dart';
import '../models/project.dart';
import '../widgets/animate_when_visible.dart';
import '../widgets/portfolio_image.dart';
import '../widgets/responsive_layout.dart';
import '../widgets/section_container.dart';

class HomeSection extends StatelessWidget {
  const HomeSection({super.key, required this.data, this.cvUrl});

  final PortfolioData data;
  final String? cvUrl;

  Widget _heroContent(BuildContext context, ResponsiveLayout responsive) {
    final info = data.personalInfo;
    final textContent = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          info.name,
          style: Theme.of(
            context,
          ).textTheme.headlineLarge?.copyWith(fontWeight: FontWeight.bold),
        ),
        if (info.tagline.isNotEmpty) ...[
          SizedBox(height: spacingUnit),
          Text(
            info.tagline,
            style: Theme.of(context).textTheme.titleMedium?.copyWith(
              color: Theme.of(context).colorScheme.primary,
            ),
          ),
        ],
        SizedBox(height: spacingUnit),
        Text(
          info.about,
          style: Theme.of(context).textTheme.bodyLarge,
          maxLines: 3,
          overflow: TextOverflow.ellipsis,
        ),
      ],
    );

    final profileImage = info.profileImage.isNotEmpty
        ? ClipRRect(
            borderRadius: BorderRadius.circular(12),
            child: PortfolioImage(
              imagePath: info.profileImage,
              width: 160,
              height: 160,
              fit: BoxFit.cover,
              memCacheWidth: 320,
              memCacheHeight: 320,
            ),
          )
        : null;

    if (responsive.isMobile) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          if (profileImage != null) ...[
            Center(child: profileImage),
            SizedBox(height: spacingUnit * 3),
          ],
          textContent,
        ],
      );
    }
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(child: textContent),
        if (profileImage != null) ...[
          SizedBox(width: spacingUnit * 3),
          profileImage,
        ],
      ],
    );
  }

  Widget _contactBlock(BuildContext context) {
    final info = data.personalInfo;
    if (info.email.isEmpty && info.phone.isEmpty) {
      return const SizedBox.shrink();
    }
    return Padding(
      padding: EdgeInsets.only(top: spacingUnit * 2),
      child: Wrap(
        spacing: spacingUnit * 2,
        runSpacing: spacingUnit,
        children: [
          if (info.email.isNotEmpty)
            ActionChip(
              avatar: const Icon(Icons.email_outlined, size: 18),
              label: Text(info.email),
              onPressed: () => _launchUrl('mailto:${info.email}'),
            ),
          if (info.phone.isNotEmpty)
            ActionChip(
              avatar: const Icon(Icons.phone_outlined, size: 18),
              label: Text(info.phone),
              onPressed: () => _launchUrl('tel:${info.phone}'),
            ),
        ],
      ),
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
        final isAsset = link.icon.startsWith('assets/');
        final isSvg = link.icon.toLowerCase().endsWith('.svg');
        Widget iconWidget;
        if (isAsset && isSvg) {
          iconWidget = SvgPicture.asset(
            link.icon,
            width: 24,
            height: 24,
            fit: BoxFit.contain,
            placeholderBuilder: (_) => Icon(_iconFor(link.name), size: 24),
          );
        } else if (isAsset) {
          iconWidget = Image.asset(
            link.icon,
            width: 24,
            height: 24,
            errorBuilder: (_, __, ___) => Icon(_iconFor(link.name), size: 24),
          );
        } else {
          iconWidget = Icon(_iconFor(link.name));
        }
        return AnimateWhenVisible(
          delayMs: 100 * (index + 1),
          durationMs: 520,
          curve: Curves.easeOutCubic,
          child: IconButton(
            icon: iconWidget,
            onPressed: () => _launchUrl(link.url),
            tooltip: link.name,
            style: IconButton.styleFrom(
              backgroundColor: Theme.of(
                context,
              ).colorScheme.surfaceContainerHighest,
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
      case 'x':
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

  /// Returns true if [path] is an asset path (e.g. assets/cv.pdf).
  bool _isAssetPath(String path) =>
      path.isNotEmpty && path.startsWith('assets/');

  Future<void> _onDownloadCv(BuildContext context) async {
    final cv = data.personalInfo.cvUrl.isNotEmpty
        ? data.personalInfo.cvUrl
        : (cvUrl ?? '');
    if (cv.isEmpty) {
      final email = data.personalInfo.email;
      if (email.isNotEmpty) {
        await _launchUrl('mailto:$email');
      }
      return;
    }
    if (_isAssetPath(cv)) {
      await cv_opener.openCvFromAsset(context, cv);
    } else {
      await _launchUrl(cv);
    }
  }

  List<Project> get _featuredProjects =>
      data.projects.where((p) => p.isFeatured).toList();



  @override
  Widget build(BuildContext context) {
    final responsive = context.responsive;
    final featured = _featuredProjects;

    return SectionContainer(
      child:Container(
          width: double.infinity,
          decoration: BoxDecoration(
            // gradient: LinearGradient(
            //   begin: Alignment.topLeft,
            //   end: Alignment.bottomRight,
            //   colors: [
            //     Theme.of(context).colorScheme.primaryContainer.withOpacity(0.3),
            //     Theme.of(context).colorScheme.surface,
            //   ],
            // ),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              SizedBox(
                height: MediaQuery.paddingOf(context).top + spacingUnit * 3,
              ),
              AnimateWhenVisible(
                durationMs: 200,
                slideBegin: 0.1,
                curve: Curves.easeOutCubic,
                child: _heroContent(context, responsive),
              ),
              _contactBlock(context),
              SizedBox(height: spacingUnit * 3),
              _socialLinks(context),
              // SizedBox(height: spacingUnit * 2),
              // AnimateWhenVisible(
              //   delayMs: 120 + (data.personalInfo.socialMedia.length * 100),
              //   durationMs: 380,
              //   curve: Curves.easeOutCubic,
              //   child: FilledButton.icon(
              //     onPressed: () => _onDownloadCv(context),
              //     icon: const Icon(Icons.download),
              //     label: const Text('View / Download CV'),
              //   ),
              // ),
              if (featured.isNotEmpty) ...[
                SizedBox(height: responsive.sectionSpacing),
                AnimateWhenVisible(
                  durationMs: 300,
                  curve: Curves.easeOutCubic,
                  child: Text(
                    'Featured projects',
                    style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
                SizedBox(height: spacingUnit * 2),
                LayoutBuilder(
                  builder: (context, constraints) {
                    final crossAxisCount = responsive.gridColumns.clamp(1, 3);
                    return GridView.builder(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: crossAxisCount,
                        childAspectRatio: 0.85,
                        crossAxisSpacing: spacingUnit * 2,
                        mainAxisSpacing: spacingUnit * 2,
                      ),
                      itemCount: featured.length,
                      itemBuilder: (context, index) => AnimateWhenVisible(
                        delayMs: 120 * (index + 1),
                        durationMs: 400,
                        curve: Curves.easeOutCubic,
                        child: _FeaturedProjectCard(project: featured[index]),
                      ),
                    );
                  },
                ),
              ],
              //SizedBox(height: spacingUnit * 10),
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

  IconData _iconForUrlName(String name) {
    switch (name.toLowerCase()) {
      case 'github':
        return Icons.code;
      case 'website':
        return Icons.language;
      case 'demo':
        return Icons.play_circle_filled;
      case 'google play':
        return Icons.play_circle_filled;
      default:
        return Icons.link;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      clipBehavior: Clip.antiAlias,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Expanded(
            flex: 3,
            child: project.image.isEmpty
                ? Container(
                    color: Theme.of(
                      context,
                    ).colorScheme.surfaceContainerHighest,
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
                        .map(
                          (t) => Chip(
                            label: Text(
                              t,
                              style: const TextStyle(fontSize: 11),
                            ),
                            padding: EdgeInsets.zero,
                            materialTapTargetSize:
                                MaterialTapTargetSize.shrinkWrap,
                          ),
                        )
                        .toList(),
                  ),
                ],
                if (project.urls.isNotEmpty) ...[
                  const SizedBox(height: 8),
                  Divider(
                    color: Theme.of(context).colorScheme.onSurfaceVariant,
                    thickness: 1,
                  ),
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
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }
}
