import 'package:flutter/material.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_theme.dart';

/// Flat, slightly squared avatar displaying contact initials.
class ContactAvatar extends StatelessWidget {
  final String initials;
  final String seed;
  final double size;
  final double fontSize;

  const ContactAvatar({
    super.key,
    required this.initials,
    required this.seed,
    this.size = 44,
    this.fontSize = 16,
  });

  @override
  Widget build(BuildContext context) {
    final Color bgColor = AppColors.avatarColorFor(seed);
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(AppTheme.radiusMedium),
      ),
      alignment: Alignment.center,
      child: Text(
        initials,
        style: TextStyle(
          color: Colors.white,
          fontSize: fontSize,
          fontWeight: FontWeight.w700,
          letterSpacing: 0.5,
        ),
      ),
    );
  }
}
