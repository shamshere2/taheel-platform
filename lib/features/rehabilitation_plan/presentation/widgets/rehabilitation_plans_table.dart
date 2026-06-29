import 'package:flutter/material.dart';
import 'package:taheal_platform/core/constants/app_colors.dart';
import 'package:taheal_platform/core/constants/app_text_styles.dart';
import 'package:taheal_platform/features/rehabilitation_plan/data/models/rehabilitation_plan_model.dart';
import 'package:taheal_platform/shared/widgets/status_badge.dart';

enum RehabilitationPlansTableMode { data, loading, empty, error }

class RehabilitationPlansTable extends StatelessWidget {
  final RehabilitationPlansTableMode mode;
  final List<RehabilitationPlanModel> plans;
  final String? errorMessage;
  final VoidCallback? onRetry;

  static const List<int> _columnFlex = [3, 2, 2, 3];
  static const List<String> _columnLabels = [
    'اسم الطفل',
    'الشهر',
    'الحالة',
    'مستوى التقدم',
  ];

  const RehabilitationPlansTable({
    super.key,
    required this.mode,
    this.plans = const [],
    this.errorMessage,
    this.onRetry,
  });

  const RehabilitationPlansTable.loading({super.key})
      : mode = RehabilitationPlansTableMode.loading,
        plans = const [],
        errorMessage = null,
        onRetry = null;

  const RehabilitationPlansTable.empty({super.key})
      : mode = RehabilitationPlansTableMode.empty,
        plans = const [],
        errorMessage = null,
        onRetry = null;

  const RehabilitationPlansTable.error({
    super.key,
    required this.errorMessage,
    required this.onRetry,
  })  : mode = RehabilitationPlansTableMode.error,
        plans = const [];

  const RehabilitationPlansTable.data({
    super.key,
    required this.plans,
  })  : mode = RehabilitationPlansTableMode.data,
        errorMessage = null,
        onRetry = null;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final cellPadding = _resolveCellPadding(constraints.maxWidth);

        return Container(
          width: constraints.maxWidth,
          decoration: BoxDecoration(
            color: AppColors.surface,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: AppColors.secondary),
            boxShadow: [
              BoxShadow(
                color: AppColors.cardShadow.withOpacity(0.08),
                blurRadius: 12,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          clipBehavior: Clip.antiAlias,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            mainAxisSize: MainAxisSize.min,
            children: [
              _TableHeaderRow(
                columnFlex: _columnFlex,
                columnLabels: _columnLabels,
                cellPadding: cellPadding,
              ),
              switch (mode) {
                RehabilitationPlansTableMode.loading => _TableMessageBody(
                    cellPadding: cellPadding,
                    child: const Padding(
                      padding: EdgeInsets.symmetric(vertical: 32),
                      child: Center(
                        child: CircularProgressIndicator(
                          color: AppColors.primary,
                        ),
                      ),
                    ),
                  ),
                RehabilitationPlansTableMode.empty => _TableMessageBody(
                    cellPadding: cellPadding,
                    child: Padding(
                      padding: const EdgeInsets.symmetric(vertical: 32),
                      child: Text(
                        'لا توجد خطط تأهيل متاحة حالياً',
                        style: AppTextStyles.bodyMedium.copyWith(
                          color: AppColors.textSecondary,
                        ),
                        textAlign: TextAlign.center,
                      ),
                    ),
                  ),
                RehabilitationPlansTableMode.error => _TableMessageBody(
                    cellPadding: cellPadding,
                    child: Padding(
                      padding: const EdgeInsets.symmetric(
                        vertical: 24,
                        horizontal: 16,
                      ),
                      child: Column(
                        children: [
                          Text(
                            errorMessage ?? 'حدث خطأ أثناء تحميل البيانات',
                            style: AppTextStyles.bodyMedium.copyWith(
                              color: AppColors.textSecondary,
                            ),
                            textAlign: TextAlign.center,
                          ),
                          if (onRetry != null) ...[
                            const SizedBox(height: 12),
                            TextButton(
                              onPressed: onRetry,
                              child: Text(
                                'إعادة المحاولة',
                                style: AppTextStyles.bodySmall.copyWith(
                                  color: AppColors.primary,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ),
                          ],
                        ],
                      ),
                    ),
                  ),
                RehabilitationPlansTableMode.data => ListView.separated(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemCount: plans.length,
                    separatorBuilder: (context, _) => Divider(
                      height: 1,
                      thickness: 1,
                      color: AppColors.secondary.withOpacity(0.6),
                    ),
                    itemBuilder: (context, index) {
                      return _TableDataRow(
                        plan: plans[index],
                        columnFlex: _columnFlex,
                        cellPadding: cellPadding,
                      );
                    },
                  ),
              },
            ],
          ),
        );
      },
    );
  }

  double _resolveCellPadding(double width) {
    if (width >= 900) {
      return 16;
    }
    if (width >= 600) {
      return 12;
    }
    return 8;
  }
}

class _TableHeaderRow extends StatelessWidget {
  final List<int> columnFlex;
  final List<String> columnLabels;
  final double cellPadding;

  const _TableHeaderRow({
    required this.columnFlex,
    required this.columnLabels,
    required this.cellPadding,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      color: AppColors.secondary,
      padding: EdgeInsets.symmetric(vertical: 14, horizontal: cellPadding),
      child: Row(
        children: List.generate(columnLabels.length, (index) {
          return Expanded(
            flex: columnFlex[index],
            child: Padding(
              padding: EdgeInsetsDirectional.only(
                start: index == 0 ? 0 : cellPadding / 2,
              ),
              child: Text(
                columnLabels[index],
                style: AppTextStyles.labelSmall.copyWith(
                  color: AppColors.textPrimary,
                  fontWeight: FontWeight.w600,
                ),
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
            ),
          );
        }),
      ),
    );
  }
}

class _TableDataRow extends StatelessWidget {
  final RehabilitationPlanModel plan;
  final List<int> columnFlex;
  final double cellPadding;

  const _TableDataRow({
    required this.plan,
    required this.columnFlex,
    required this.cellPadding,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 12, horizontal: cellPadding),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Expanded(
            flex: columnFlex[0],
            child: _TableTextCell(
              text: plan.childName,
              style: AppTextStyles.bodySmall.copyWith(
                color: AppColors.textPrimary,
              ),
              paddingStart: 0,
            ),
          ),
          Expanded(
            flex: columnFlex[1],
            child: _TableTextCell(
              text: plan.month,
              style: AppTextStyles.bodySmall.copyWith(
                color: AppColors.textSecondary,
              ),
              paddingStart: cellPadding / 2,
            ),
          ),
          Expanded(
            flex: columnFlex[2],
            child: Padding(
              padding: EdgeInsetsDirectional.only(start: cellPadding / 2),
              child: Align(
                alignment: AlignmentDirectional.centerStart,
                child: StatusBadge(status: plan.status.displayLabel),
              ),
            ),
          ),
          Expanded(
            flex: columnFlex[3],
            child: Padding(
              padding: EdgeInsetsDirectional.only(start: cellPadding / 2),
              child: Align(
                alignment: AlignmentDirectional.centerStart,
                child: StatusBadge(status: plan.progressLevel.displayLabel),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _TableTextCell extends StatelessWidget {
  final String text;
  final TextStyle style;
  final double paddingStart;

  const _TableTextCell({
    required this.text,
    required this.style,
    required this.paddingStart,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsetsDirectional.only(start: paddingStart),
      child: Text(
        text,
        style: style,
        maxLines: 2,
        overflow: TextOverflow.ellipsis,
      ),
    );
  }
}

class _TableMessageBody extends StatelessWidget {
  final Widget child;
  final double cellPadding;

  const _TableMessageBody({
    required this.child,
    required this.cellPadding,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: cellPadding),
      child: child,
    );
  }
}
