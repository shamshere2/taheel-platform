import 'package:flutter/material.dart';
import '../../../../core/constants/app_colors.dart';

class AuthBackground extends StatelessWidget {
  final Widget child;
  final bool showGradient;

  const AuthBackground({
    super.key,
    required this.child,
    this.showGradient = true,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.background,
        gradient: showGradient
            ? LinearGradient(
                begin: Alignment.topRight,
                end: Alignment.bottomLeft,
                colors: [
                  AppColors.background,
                  AppColors.background.withOpacity(0.5),
                ],
                stops: const [0.0, 1.0],
              )
            : null,
      ),
      child: child,
    );
  }
}
