import 'package:flutter/material.dart';
import '../../core/constants/app_colors.dart';
import '../../widgets/logo_mark.dart';
import '../main_shell.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with SingleTickerProviderStateMixin {
  late final AnimationController _c = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 1800),
  )..forward();

  late final Animation<double> _fade = CurvedAnimation(
    parent: _c,
    curve: const Interval(0, 0.6, curve: Curves.easeOut),
  );

  late final Animation<double> _scale = Tween<double>(begin: 0.8, end: 1)
      .animate(CurvedAnimation(parent: _c, curve: Curves.easeOutBack));

  late final Animation<double> _text = CurvedAnimation(
    parent: _c,
    curve: const Interval(0.5, 1, curve: Curves.easeOut),
  );

  @override
  void initState() {
    super.initState();
    Future.delayed(const Duration(milliseconds: 3000), () {
      if (!mounted) return;
      Navigator.pushReplacement(
        context,
        PageRouteBuilder(
          transitionDuration: const Duration(milliseconds: 500),
          pageBuilder: (_, __, ___) => const MainShell(),
          transitionsBuilder: (_, anim, __, child) =>
              FadeTransition(opacity: anim, child: child),
        ),
      );
    });
  }

  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context).textTheme;

    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: const BoxDecoration(
          gradient: RadialGradient(
            center: Alignment(0, -0.25),
            radius: 1.0,
            colors: [
              AppColors.card,
              AppColors.background,
              Color(0xFFEADFC0),
            ],
            stops: [0, 0.55, 1],
          ),
        ),
        child: SafeArea(
          child: Column(
            children: [
              const Spacer(flex: 3),

              // Logo with soft golden glow
              FadeTransition(
                opacity: _fade,
                child: ScaleTransition(
                  scale: _scale,
                  child: Container(
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      boxShadow: [
                        BoxShadow(
                          color: AppColors.gold.withValues(alpha: 0.28),
                          blurRadius: 50,
                          spreadRadius: 6,
                        ),
                      ],
                    ),
                    child: const LogoMark(size: 220),
                  ),
                ),
              ),

              const SizedBox(height: 34),

              // Name and tagline
              FadeTransition(
                opacity: _text,
                child: Column(
                  children: [
                    Text(
                      'Bennaiah',
                      style: theme.headlineMedium?.copyWith(
                        color: AppColors.primary,
                        letterSpacing: 1.6,
                      ),
                    ),
                    const SizedBox(height: 10),
                    Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Container(
                            width: 26, height: 1.5, color: AppColors.gold),
                        const SizedBox(width: 10),
                        const Text(
                          'FINEST PROCESSED FOODS',
                          style: TextStyle(
                            color: AppColors.olive,
                            fontSize: 11,
                            fontWeight: FontWeight.w800,
                            letterSpacing: 2,
                          ),
                        ),
                        const SizedBox(width: 10),
                        Container(
                            width: 26, height: 1.5, color: AppColors.gold),
                      ],
                    ),
                  ],
                ),
              ),

              const Spacer(flex: 3),

              // Thin gold loading line
              FadeTransition(
                opacity: _text,
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(80, 0, 80, 44),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(4),
                    child: const LinearProgressIndicator(
                      minHeight: 3,
                      color: AppColors.gold,
                      backgroundColor: AppColors.border,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}