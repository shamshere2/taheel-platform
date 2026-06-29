/// API response model for GET /api/children/my-dashboard.
/// TODO: Replace with a dedicated progress endpoint model when available.
class ChildDashboardApiModel {
  final double? progressPercentage;
  final String? lastReport;
  final String? lastReportDate;
  final String? lastSession;
  final String? nextSession;
  final int? totalSessions;
  final List<ChildDashboardStatApiModel> stats;
  final List<ChildDashboardChartPointApiModel> weeklyProgress;
  final List<ChildDashboardChildApiModel> children;

  const ChildDashboardApiModel({
    this.progressPercentage,
    this.lastReport,
    this.lastReportDate,
    this.lastSession,
    this.nextSession,
    this.totalSessions,
    this.stats = const [],
    this.weeklyProgress = const [],
    this.children = const [],
  });

  factory ChildDashboardApiModel.fromJson(Map<String, dynamic> json) {
    return ChildDashboardApiModel(
      progressPercentage: _readDouble(
        json['progressPercentage'] ?? json['overallProgress'],
      ),
      lastReport: json['lastReport'] as String?,
      lastReportDate: json['lastReportDate'] as String?,
      lastSession: json['lastSession'] as String?,
      nextSession: json['nextSession'] as String?,
      totalSessions: _readInt(json['totalSessions']),
      stats: _readStats(json['stats'] ?? json['performanceStats']),
      weeklyProgress: _readChart(json['weeklyProgress'] ?? json['chartData']),
      children: _readChildren(json['children']),
    );
  }

  ChildDashboardChildApiModel? findChild(String childId) {
    for (final child in children) {
      if (child.childId.toString() == childId) {
        return child;
      }
    }
    return null;
  }

  static List<ChildDashboardStatApiModel> _readStats(dynamic value) {
    if (value is! List) return const [];
    return value
        .whereType<Map>()
        .map((item) => ChildDashboardStatApiModel.fromJson(
              Map<String, dynamic>.from(item),
            ))
        .toList();
  }

  static List<ChildDashboardChartPointApiModel> _readChart(dynamic value) {
    if (value is! List) return const [];
    return value
        .whereType<Map>()
        .map((item) => ChildDashboardChartPointApiModel.fromJson(
              Map<String, dynamic>.from(item),
            ))
        .toList();
  }

  static List<ChildDashboardChildApiModel> _readChildren(dynamic value) {
    if (value is! List) return const [];
    return value
        .whereType<Map>()
        .map((item) => ChildDashboardChildApiModel.fromJson(
              Map<String, dynamic>.from(item),
            ))
        .toList();
  }
}

class ChildDashboardChildApiModel {
  final int childId;
  final double? progressPercentage;
  final String? lastSession;
  final String? nextSession;
  final int? totalSessions;
  final List<ChildDashboardStatApiModel> stats;

  const ChildDashboardChildApiModel({
    required this.childId,
    this.progressPercentage,
    this.lastSession,
    this.nextSession,
    this.totalSessions,
    this.stats = const [],
  });

  factory ChildDashboardChildApiModel.fromJson(Map<String, dynamic> json) {
    return ChildDashboardChildApiModel(
      childId: _readRequiredInt(json['childId'] ?? json['id']),
      progressPercentage: _readDouble(
        json['progressPercentage'] ?? json['progress'],
      ),
      lastSession: json['lastSession'] as String?,
      nextSession: json['nextSession'] as String?,
      totalSessions: _readInt(json['totalSessions']),
      stats: ChildDashboardApiModel._readStats(json['stats']),
    );
  }
}

class ChildDashboardStatApiModel {
  final String label;
  final double percentage;

  const ChildDashboardStatApiModel({
    required this.label,
    required this.percentage,
  });

  factory ChildDashboardStatApiModel.fromJson(Map<String, dynamic> json) {
    return ChildDashboardStatApiModel(
      label: (json['label'] ?? json['name'] ?? '') as String,
      percentage: _readDouble(json['percentage'] ?? json['value']) ?? 0,
    );
  }
}

class ChildDashboardChartPointApiModel {
  final String label;
  final double value;

  const ChildDashboardChartPointApiModel({
    required this.label,
    required this.value,
  });

  factory ChildDashboardChartPointApiModel.fromJson(Map<String, dynamic> json) {
    return ChildDashboardChartPointApiModel(
      label: (json['label'] ?? json['name'] ?? '') as String,
      value: _readDouble(json['value'] ?? json['percentage']) ?? 0,
    );
  }
}

int _readRequiredInt(dynamic value) {
  if (value is int) return value;
  return int.parse(value.toString());
}

int? _readInt(dynamic value) {
  if (value == null) return null;
  if (value is int) return value;
  return int.tryParse(value.toString());
}

double? _readDouble(dynamic value) {
  if (value == null) return null;
  if (value is num) return value.toDouble();
  return double.tryParse(value.toString());
}
