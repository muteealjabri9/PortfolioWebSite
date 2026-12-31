import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:visibility_detector/visibility_detector.dart';

/// Wraps [child] and runs a fade + slide (or scale) animation when it enters the viewport.
/// Uses [VisibilityDetector]; animation runs only once when visibility > [visibilityFraction].
class AnimateWhenVisible extends StatefulWidget {
  const AnimateWhenVisible({
    super.key,
    required this.child,
    this.delayMs = 0,
    this.durationMs = 400,
    this.curve = Curves.easeOut,
    this.slideBegin = 0.2,
    this.visibilityFraction = 0.15,
    this.useScale = false,
    this.scaleBegin = 0.8,
  });

  final Widget child;
  final int delayMs;
  final int durationMs;
  final Curve curve;
  final double slideBegin;
  final double visibilityFraction;
  final bool useScale;
  final double scaleBegin;

  @override
  State<AnimateWhenVisible> createState() => _AnimateWhenVisibleState();
}

class _AnimateWhenVisibleState extends State<AnimateWhenVisible> {
  bool _visible = false;

  @override
  Widget build(BuildContext context) {
    if (MediaQuery.disableAnimationsOf(context)) {
      return widget.child;
    }
    return VisibilityDetector(
      key: ObjectKey(this),
      onVisibilityChanged: (info) {
        if (!_visible && info.visibleFraction >= widget.visibilityFraction) {
          if (mounted) {
            setState(() => _visible = true);
          }
        }
      },
      child: _visible ? _buildAnimated() : Opacity(opacity: 0, child: widget.child),
    );
  }

  Widget _buildAnimated() {
    final duration = Duration(milliseconds: widget.durationMs);
    final delayed = widget.child
        .animate(delay: Duration(milliseconds: widget.delayMs))
        .fadeIn(duration: duration, curve: widget.curve);
    if (widget.useScale) {
      return delayed
          .scale(
            begin: Offset(widget.scaleBegin, widget.scaleBegin),
            end: const Offset(1, 1),
            duration: duration,
            curve: widget.curve,
          );
    }
    return delayed.slideY(
      begin: widget.slideBegin,
      end: 0,
      duration: duration,
      curve: widget.curve,
    );
  }
}
