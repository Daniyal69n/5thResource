import 'package:flutter/material.dart';

/// Breakpoints used across the app for responsive layouts.
abstract final class AppBreakpoints {
  static const double mobile = 600;
  static const double tablet = 900;
  static const double desktop = 1200;
}

/// Ensures every screen fills the full browser / device viewport on web.
class ResponsiveViewport extends StatelessWidget {
  const ResponsiveViewport({
    super.key,
    required this.child,
  });

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final width = constraints.maxWidth;
        final height = constraints.maxHeight;

        if (!width.isFinite || !height.isFinite) {
          return child;
        }

        return SizedBox(
          width: width,
          height: height,
          child: child,
        );
      },
    );
  }
}

/// Centers page content and applies responsive horizontal padding.
class ResponsivePageBody extends StatelessWidget {
  const ResponsivePageBody({
    super.key,
    required this.child,
    this.padding,
    this.alignment = Alignment.topCenter,
    this.maxWidth = 720,
  });

  final Widget child;
  final EdgeInsetsGeometry? padding;
  final Alignment alignment;
  final double maxWidth;

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;
    final horizontal = (width * 0.06).clamp(16.0, 32.0);

    return Align(
      alignment: alignment,
      child: ConstrainedBox(
        constraints: BoxConstraints(maxWidth: maxWidth),
        child: Padding(
          padding: padding ?? EdgeInsets.symmetric(horizontal: horizontal),
          child: child,
        ),
      ),
    );
  }
}

/// Returns responsive column count for grids.
int responsiveGridColumns(
  double width, {
  int mobile = 2,
  int tablet = 3,
  int desktop = 4,
}) {
  if (width >= AppBreakpoints.desktop) return desktop;
  if (width >= AppBreakpoints.mobile) return tablet;
  return mobile;
}
