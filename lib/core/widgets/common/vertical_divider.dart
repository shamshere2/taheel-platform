import 'package:flutter/material.dart';
import '../../theme/app_colors.dart';

class VerticalDivider extends StatelessWidget {
  final double width;
  final double height;
  final double opacity;

  const VerticalDivider({
    super.key,
    this.width = 1,
    this.height = 36,
    this.opacity = 0.4,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: width,
      height: height,
      color: AppColors.textLight.withOpacity(opacity),
    );
  }
}
