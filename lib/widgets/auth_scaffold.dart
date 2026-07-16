import 'package:flutter/material.dart';

import '../theme/app_colors.dart';
import 'brand_logo.dart';

/// Shared auth page shell: back button, logo, title, subtitle, content.
class AuthScaffold extends StatelessWidget {
  const AuthScaffold({
    super.key,
    this.onBack,
    required this.title,
    required this.subtitle,
    required this.child,
    this.logoSize = 88,
  });

  final VoidCallback? onBack;
  final String title;
  final String subtitle;
  final Widget child;
  final double logoSize;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final size = MediaQuery.sizeOf(context);
    final horizontalPad = (size.width * 0.07).clamp(20.0, 36.0);
    final compact = size.height < 720;
    final resolvedLogoSize = compact ? (logoSize * 0.75).clamp(56.0, logoSize) : logoSize;

    return Scaffold(
      backgroundColor: AppColors.backgroundLight,
      body: SafeArea(
        child: Column(
          children: [
            if (onBack != null)
              Align(
                alignment: Alignment.centerLeft,
                child: IconButton(
                  onPressed: onBack,
                  icon: const Icon(Icons.arrow_back_rounded),
                  color: AppColors.textDark,
                ),
              ),
            Expanded(
              child: SingleChildScrollView(
                padding: EdgeInsets.fromLTRB(
                  horizontalPad,
                  onBack == null ? 24 : 0,
                  horizontalPad,
                  24,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Center(child: BrandLogo(size: resolvedLogoSize)),
                    SizedBox(height: compact ? 16 : 24),
                    Text(
                      title,
                      textAlign: TextAlign.center,
                      style: textTheme.headlineSmall,
                    ),
                    const SizedBox(height: 8),
                    Text(
                      subtitle,
                      textAlign: TextAlign.center,
                      style: textTheme.bodyLarge,
                    ),
                    SizedBox(height: compact ? 20 : 28),
                    child,
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
