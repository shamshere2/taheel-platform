import 'package:flutter/material.dart';
import 'package:taheal_platform/core/constants/app_colors.dart';
import 'package:taheal_platform/core/constants/app_text_styles.dart';

/// Dashboard-style circular progress card with centered percentage text.
///
/// Pass [percentage] from backend-ready model data (e.g. `report.progressPercentage`).
class ProgressIndicatorCard extends StatelessWidget {
  final int percentage;
  final String? title;
  final Color color;
  final double? diameter;
  final Duration animationDuration;
  final bool animate;

  const ProgressIndicatorCard({
    super.key,
    required this.percentage,
    this.title,
    this.color = AppColors.primary,
    this.diameter,
    this.animationDuration = const Duration(milliseconds: 650),
    this.animate = true,
  });

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final ringDiameter = _resolveDiameter(context, constraints);

        return Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Center(
              child: SizedBox(
                width: ringDiameter,
                height: ringDiameter,
                child: animate
                    ? TweenAnimationBuilder<double>(
                        tween: Tween<double>(
                          begin: 0,
                          end: percentage.clamp(0, 100).toDouble(),
                        ),
                        duration: animationDuration,
                        curve: Curves.easeOutCubic,
                        builder: (context, animatedValue, _) {
                          return _CircularProgressContent(
                            animatedValue: animatedValue,
                            color: color,
                            diameter: ringDiameter,
                          );
                        },
                      )
                    : _CircularProgressContent(
                        animatedValue: percentage.clamp(0, 100).toDouble(),
                        color: color,
                        diameter: ringDiameter,
                      ),
              ),
            ),
            if (title != null) ...[
              SizedBox(height: ringDiameter * 0.08),
              Center(
                child: Text(
                  title!,
                  textAlign: TextAlign.center,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: AppTextStyles.labelSmall.copyWith(
                    fontSize: _ProgressMetrics.fromDiameter(ringDiameter).titleFontSize,
                    fontWeight: FontWeight.w600,
                    color: AppColors.textSecondary,
                    height: 1.2,
                  ),
                ),
              ),
            ],
          ],
        );
      },
    );
  }

  double _resolveDiameter(BuildContext context, BoxConstraints constraints) {
    if (diameter != null) {
      return diameter!;
    }

    if (constraints.hasBoundedWidth && constraints.maxWidth.isFinite) {
      return constraints.maxWidth.clamp(72.0, 140.0);
    }

    final screenWidth = MediaQuery.sizeOf(context).width;
    if (screenWidth < 600) {
      return 88;
    }
    if (screenWidth < 1024) {
      return 104;
    }
    return 120;
  }
}

class _CircularProgressContent extends StatelessWidget {
  final double animatedValue;
  final Color color;
  final double diameter;

  const _CircularProgressContent({
    required this.animatedValue,
    required this.color,
    required this.diameter,
  });

  @override
  Widget build(BuildContext context) {
    final metrics = _ProgressMetrics.fromDiameter(diameter);
    final displayValue = animatedValue.round().clamp(0, 100);

    return Stack(
      alignment: Alignment.center,
      children: [
        Padding(
          padding: EdgeInsets.all(metrics.strokeWidth / 2),
          child: SizedBox.expand(
            child: CircularProgressIndicator(
              value: animatedValue / 100,
              strokeWidth: metrics.strokeWidth,
              strokeCap: StrokeCap.round,
              valueColor: AlwaysStoppedAnimation<Color>(color),
              backgroundColor: color.withOpacity(0.18),
            ),
          ),
        ),
        Center(
          child: SizedBox(
            width: metrics.contentMaxWidth,
            height: metrics.contentMaxWidth,
            child: FittedBox(
              fit: BoxFit.scaleDown,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Text(
                    '$displayValue',
                    textAlign: TextAlign.center,
                    style: AppTextStyles.displayMedium.copyWith(
                      fontSize: metrics.numberFontSize,
                      fontWeight: FontWeight.w800,
                      color: color,
                      height: 1,
                      letterSpacing: -0.5,
                    ),
                  ),
                  SizedBox(height: metrics.symbolGap),
                  Text(
                    '%',
                    textAlign: TextAlign.center,
                    style: AppTextStyles.labelSmall.copyWith(
                      fontSize: metrics.symbolFontSize,
                      fontWeight: FontWeight.w600,
                      color: color.withOpacity(0.9),
                      height: 1,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }
}

class _ProgressMetrics {
  final double strokeWidth;
  final double numberFontSize;
  final double symbolFontSize;
  final double symbolGap;
  final double titleFontSize;
  final double contentMaxWidth;

  const _ProgressMetrics({
    required this.strokeWidth,
    required this.numberFontSize,
    required this.symbolFontSize,
    required this.symbolGap,
    required this.titleFontSize,
    required this.contentMaxWidth,
  });

  factory _ProgressMetrics.fromDiameter(double diameter) {
    final strokeWidth = (diameter * 0.07).clamp(5.0, 9.0);
    final innerDiameter = diameter - (strokeWidth * 2) - 10;

    return _ProgressMetrics(
      strokeWidth: strokeWidth,
      numberFontSize: (diameter * 0.22).clamp(18.0, 32.0),
      symbolFontSize: (diameter * 0.095).clamp(10.0, 14.0),
      symbolGap: (diameter * 0.018).clamp(1.0, 3.0),
      titleFontSize: (diameter * 0.09).clamp(10.0, 13.0),
      contentMaxWidth: innerDiameter.clamp(48.0, 100.0),
    );
  }
}

/// Resolves metric score color using [AppColors] thresholds.
Color metricScoreColor(int score) {
  if (score >= 75) return AppColors.accent;
  if (score >= 60) return AppColors.primary;
  return AppColors.primaryDark;
}
