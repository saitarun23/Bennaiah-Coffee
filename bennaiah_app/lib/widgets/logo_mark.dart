import 'package:flutter/material.dart';
import '../core/constants/app_colors.dart';

class LogoMark extends StatelessWidget {
  final double size;
  final bool ring;
  final String path;

  const LogoMark({
    super.key,
    required this.size,
    this.ring = true,
    this.path = 'assets/images/logo.png',
  });

  // 1.0 = show the image as it is. 1.22 trims the beige paper around
  // the emblem in your current wide image.
  static const double _zoom = 1.22;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      padding: EdgeInsets.all(ring ? 2.5 : 0),
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: AppColors.card,
        border: ring ? Border.all(color: AppColors.gold, width: 1.4) : null,
      ),
      child: ClipOval(
        child: SizedBox.expand(
          child: Transform.scale(
            scale: _zoom,
            child: Image.asset(
              path,
              fit: BoxFit.cover,
              errorBuilder: (context, error, stack) {
                debugPrint('LogoMark image error: $error');
                return Icon(
                  Icons.eco_outlined,
                  color: AppColors.gold,
                  size: size * 0.5,
                );
              },
            ),
          ),
        ),
      ),
    );
  }
}