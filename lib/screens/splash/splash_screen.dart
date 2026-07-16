import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../theme/app_colors.dart';
import '../../widgets/brand_logo.dart';
import '../onboarding/onboarding_screen.dart';
import 'data/splash_data.dart';
import 'widgets/logo_glow.dart';

/// Premium full-screen splash for 5TH Resource Recruit.
///
/// Logo fades and scales in over 1.5s, then navigates to
/// [OnboardingScreen] after 30 seconds.
class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  bool _logoVisible = false;
  bool _footerVisible = false;
  Timer? _navTimer;

  @override
  void initState() {
    super.initState();
    SystemChrome.setSystemUIOverlayStyle(
      const SystemUiOverlayStyle(
        statusBarColor: Colors.transparent,
        statusBarIconBrightness: Brightness.light,
        systemNavigationBarColor: AppColors.background,
        systemNavigationBarIconBrightness: Brightness.light,
      ),
    );

    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      setState(() => _logoVisible = true);

      Future<void>.delayed(SplashData.footerDelay, () {
        if (!mounted) return;
        setState(() => _footerVisible = true);
      });
    });

    _navTimer = Timer(SplashData.navDelay, _navigateToOnboarding);
  }

  void _navigateToOnboarding() {
    if (!mounted) return;

    Navigator.of(context).pushReplacement(
      PageRouteBuilder<void>(
        transitionDuration: const Duration(milliseconds: 600),
        pageBuilder: (context, animation, secondaryAnimation) {
          return const OnboardingScreen();
        },
        transitionsBuilder: (context, animation, secondaryAnimation, child) {
          return FadeTransition(
            opacity: CurvedAnimation(
              parent: animation,
              curve: Curves.easeOutCubic,
            ),
            child: child,
          );
        },
      ),
    );
  }

  @override
  void dispose() {
    _navTimer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final size = MediaQuery.sizeOf(context);
    final shortestSide = size.shortestSide;

    final logoSize = (shortestSide * 0.22).clamp(88.0, 132.0);
    final glowSize = logoSize * 2.2;
    final horizontalPadding = (size.width * 0.08).clamp(24.0, 48.0);

    return Scaffold(
      backgroundColor: AppColors.background,
      body: SizedBox.expand(
        child: ColoredBox(
          color: AppColors.background,
          child: SafeArea(
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: horizontalPadding),
              child: Stack(
                fit: StackFit.expand,
                alignment: Alignment.center,
                children: [
                  Center(
                    child: AnimatedOpacity(
                      opacity: _logoVisible ? 1.0 : 0.0,
                      duration: SplashData.logoAnimDuration,
                      curve: Curves.easeOutCubic,
                      child: AnimatedScale(
                        scale: _logoVisible ? 1.0 : 0.88,
                        duration: SplashData.logoAnimDuration,
                        curve: Curves.easeOutCubic,
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            LogoGlow(
                              size: glowSize,
                              child: BrandLogo(size: logoSize),
                            ),
                            const SizedBox(height: 20),
                            Text(
                              SplashData.subtitle,
                              textAlign: TextAlign.center,
                              style: textTheme.titleMedium?.copyWith(
                                color: AppColors.textPrimary,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                  Align(
                    alignment: Alignment.bottomCenter,
                    child: AnimatedOpacity(
                      opacity: _footerVisible ? 1.0 : 0.0,
                      duration: SplashData.footerFadeDuration,
                      curve: Curves.easeOut,
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Text(
                            SplashData.tagline,
                            textAlign: TextAlign.center,
                            style: textTheme.bodySmall?.copyWith(
                              color: AppColors.textSubtitle,
                              fontStyle: FontStyle.italic,
                              letterSpacing: 0.2,
                            ),
                          ),
                          const SizedBox(height: 28),
                          SizedBox(
                            width: 28,
                            height: 28,
                            child: CircularProgressIndicator(
                              strokeWidth: 2.5,
                              color: Theme.of(context).colorScheme.primary,
                              backgroundColor: Theme.of(context)
                                  .progressIndicatorTheme
                                  .circularTrackColor,
                            ),
                          ),
                          const SizedBox(height: 32),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
