import 'package:flutter/material.dart';
import '../../models/child_progress_model.dart';
import '../widgets/latest_session_card.dart';
import '../widgets/performance_indicators.dart';
import '../widgets/progress_chart_card.dart';

class ChildProgressTabContent extends StatelessWidget {
  final ChildProgressModel progress;

  const ChildProgressTabContent({
    super.key,
    required this.progress,
  });

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.only(top: 24, bottom: 40),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // TODO: Replace chartData with API response from Child Repository
          ProgressChartCard(chartData: ChartData.demoData()),
          const SizedBox(height: 24),
          // TODO: Replace stats with API response from Child Repository
          PerformanceIndicators(stats: progress.stats),
          const SizedBox(height: 24),
          // TODO: Replace lastReportDate with API response from Child Repository
          LatestSessionCard(date: progress.lastReportDate),
        ],
      ),
    );
  }
}
