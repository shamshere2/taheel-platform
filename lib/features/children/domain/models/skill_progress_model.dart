class SkillProgressModel {
  final String name;
  final double percent;

  SkillProgressModel({required this.name, required this.percent});

  factory SkillProgressModel.fromJson(Map<String, dynamic> json) {
    return SkillProgressModel(
      name: json['name'] as String? ?? '',
      percent: (json['percent'] as num?)?.toDouble() ?? 0.0,
    );
  }
}
