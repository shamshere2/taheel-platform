class ChildModel {
  final String id;
  final String name;
  final int age;
  final String status;
  final String progressTitle;
  final double progressPercentage;
  final String lastSession;
  final String? avatarUrl;
  final int? specialistId;
  final int? parentId;

  ChildModel({
    required this.id,
    required this.name,
    required this.age,
    required this.status,
    required this.progressTitle,
    required this.progressPercentage,
    required this.lastSession,
    this.avatarUrl,
    this.specialistId,
    this.parentId,
  });

  factory ChildModel.empty() {
    return ChildModel(
      id: '',
      name: '',
      age: 0,
      status: '',
      progressTitle: '',
      progressPercentage: 0,
      lastSession: '',
    );
  }

  /// Temporary demo data when navigation arguments are missing.
  /// TODO: Remove after backend integration is verified.
  factory ChildModel.demo() {
    return ChildModel(
      id: '1',
      name: 'أسامة أحمد',
      age: 7,
      status: 'ممتاز',
      progressTitle: 'تطوير المهارات الحركية',
      progressPercentage: 75,
      lastSession: 'آخر جلسة منذ يومين',
      specialistId: 2,
      parentId: 3,
    );
  }
}
