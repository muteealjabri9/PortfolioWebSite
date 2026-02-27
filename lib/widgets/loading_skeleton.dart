import 'package:flutter/material.dart';

import 'responsive_layout.dart';

/// Skeleton placeholder while portfolio data loads (hero + cards).
class LoadingSkeleton extends StatelessWidget {
  const LoadingSkeleton({super.key});

  @override
  Widget build(BuildContext context) {
    final responsive = context.responsive;
    final theme = Theme.of(context);

    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Hero skeleton
          SectionSkeleton(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(height: MediaQuery.paddingOf(context).top + spacingUnit * 3),
                ShimmerBox(height: 32, width: 200),
                SizedBox(height: spacingUnit * 2),
                ShimmerBox(height: 20, width: double.infinity),
                ShimmerBox(height: 20, width: 280),
                SizedBox(height: spacingUnit * 3),
                Row(
                  children: List.generate(5, (_) => ShimmerBox(height: 48, width: 48)),
                ),
                SizedBox(height: spacingUnit * 2),
                ShimmerBox(height: 40, width: 140),
              ],
            ),
          ),
          SizedBox(height: responsive.sectionSpacing),
          // Cards skeleton
          SectionSkeleton(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(height: spacingUnit * 6),
                ShimmerBox(height: 28, width: 180),
                SizedBox(height: spacingUnit * 4),
                LayoutBuilder(
                  builder: (context, constraints) {
                    final count = responsive.gridColumns.clamp(1, 3);
                    return GridView.builder(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: count,
                        childAspectRatio: 0.85,
                        crossAxisSpacing: spacingUnit * 2,
                        mainAxisSpacing: spacingUnit * 2,
                      ),
                      itemCount: 6,
                      itemBuilder: (_, __) => Card(
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            Expanded(
                              child: Container(
                                color: theme.colorScheme.surfaceContainerHighest,
                              ),
                            ),
                            Padding(
                              padding: const EdgeInsets.all(12),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  ShimmerBox(height: 16, width: double.infinity),
                                  SizedBox(height: spacingUnit),
                                  ShimmerBox(height: 12, width: 120),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
              ],
            ),
          ),
          SizedBox(height: spacingUnit * 10),
        ],
      ),
    );
  }
}

class SectionSkeleton extends StatelessWidget {
  const SectionSkeleton({super.key, required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: ResponsiveLayout.maxContentWidth),
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: context.responsive.horizontalPadding),
          child: child,
        ),
      ),
    );
  }
}

class ShimmerBox extends StatefulWidget {
  const ShimmerBox({super.key, required this.height, this.width});

  final double height;
  final double? width;

  @override
  State<ShimmerBox> createState() => _ShimmerBoxState();
}

class _ShimmerBoxState extends State<ShimmerBox>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _animation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1500),
    )..repeat(reverse: true);
    _animation = Tween<double>(begin: 0.3, end: 0.7).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeInOut),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return AnimatedBuilder(
      animation: _animation,
      builder: (context, child) {
        return Container(
          height: widget.height,
          width: widget.width,
          margin: const EdgeInsets.only(right: 8, bottom: 8),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(4),
            color: theme.colorScheme.surfaceContainerHighest
                .withOpacity(0.5 + _animation.value * 0.3),
          ),
        );
      },
    );
  }
}
