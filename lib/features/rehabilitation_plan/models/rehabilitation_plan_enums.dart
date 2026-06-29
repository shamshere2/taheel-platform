enum RehabilitationPlanStatus {
  active,
  completed;

  String get apiValue => name;

  String get displayLabel {
    switch (this) {
      case RehabilitationPlanStatus.active:
        return 'نشط';
      case RehabilitationPlanStatus.completed:
        return 'مكتمل';
    }
  }

  static RehabilitationPlanStatus fromApi(dynamic value) {
    final normalized = value?.toString().toLowerCase().trim() ?? '';
    switch (normalized) {
      case 'active':
      case 'نشط':
        return RehabilitationPlanStatus.active;
      case 'completed':
      case 'مكتمل':
        return RehabilitationPlanStatus.completed;
      default:
        return RehabilitationPlanStatus.active;
    }
  }

  static List<RehabilitationPlanStatus> get legendValues =>
      RehabilitationPlanStatus.values;
}

enum RehabilitationPlanProgress {
  excellent,
  average,
  good;

  String get apiValue => name;

  String get displayLabel {
    switch (this) {
      case RehabilitationPlanProgress.excellent:
        return 'ممتاز';
      case RehabilitationPlanProgress.average:
        return 'متوسط';
      case RehabilitationPlanProgress.good:
        return 'جيد';
    }
  }

  static RehabilitationPlanProgress fromApi(dynamic value) {
    final normalized = value?.toString().toLowerCase().trim() ?? '';
    switch (normalized) {
      case 'excellent':
      case 'ممتاز':
        return RehabilitationPlanProgress.excellent;
      case 'average':
      case 'متوسط':
        return RehabilitationPlanProgress.average;
      case 'good':
      case 'جيد':
        return RehabilitationPlanProgress.good;
      default:
        return RehabilitationPlanProgress.average;
    }
  }

  static List<RehabilitationPlanProgress> get legendValues =>
      RehabilitationPlanProgress.values;
}
