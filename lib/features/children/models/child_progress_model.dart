class ChildProgressModel {
  final String id;
  final String name;
  final int age;
  final String lastReport;
  final String lastReportDate;
  final String lastSession;
  final double progressPercentage;
  final String nextSession;
  final int totalSessions;
  final List<ProgressStat> stats;

  ChildProgressModel({
    required this.id,
    required this.name,
    required this.age,
    required this.lastReport,
    required this.lastReportDate,
    required this.lastSession,
    required this.progressPercentage,
    required this.nextSession,
    required this.totalSessions,
    required this.stats,
  });

  factory ChildProgressModel.demo() {
    return ChildProgressModel(
      id: '1',
      name: 'أسامة أحمد',
      age: 7,
      lastReport: 'آخر تقرير اليوم',
      lastReportDate: '18 مايو 2026',
      lastSession: 'آخر جلسة منذ يومين',
      progressPercentage: 82,
      nextSession: 'غداً',
      totalSessions: 24,
      stats: [
        ProgressStat(label: 'النطق', percentage: 82),
        ProgressStat(label: 'التنسيق', percentage: 85),
        ProgressStat(label: 'المهارات الحركية', percentage: 83),
      ],
    );
  }
}

class ProgressStat {
  final String label;
  final double percentage;

  ProgressStat({required this.label, required this.percentage});
}

class ChartData {
  final String label;
  final double value;

  ChartData({required this.label, required this.value});

  static List<ChartData> demoData() {
    return [
      ChartData(label: 'أول', value: 60),
      ChartData(label: 'ثاني', value: 75),
      ChartData(label: 'ثالث', value: 72),
      ChartData(label: 'رابع', value: 80),
      ChartData(label: 'خامس', value: 85),
      ChartData(label: 'سادس', value: 82),
    ];
  }
}
