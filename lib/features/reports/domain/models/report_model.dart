import 'package:taheal_platform/features/children/domain/models/skill_progress_model.dart';

class ReportModel {
  final String id;
  final String childName;
  final String reportTitle;
  final String date;
  final String status;
  final double overallProgress;
  final List<SkillProgressModel> skills;
  final String therapistNotes;
  final String recommendations;

  ReportModel({
    required this.id,
    required this.childName,
    String? reportTitle,
    required this.date,
    required this.status,
    required this.overallProgress,
    required this.skills,
    required this.therapistNotes,
    required this.recommendations,
  }) : reportTitle = reportTitle ?? childName;

  String get reportDate => date;

  factory ReportModel.fromJson(Map<String, dynamic> json) {
    // Detect real API vs. nested formats
    final id = json['id']?.toString() ?? '';
    final childName = json['childName'] as String? ?? '';

    // Date: prefer sessionDate, fallback to createdAt or date
    String date = '';
    final rawDate = json['sessionDate'] ?? json['createdAt'] ?? json['date'];
    if (rawDate != null) {
      try {
        final dt = DateTime.parse(rawDate.toString());
        date = '${dt.year}-${dt.month.toString().padLeft(2, '0')}-${dt.day.toString().padLeft(2, '0')}';
      } catch (_) {
        date = rawDate.toString();
      }
    }

    // therapistNotes: sessionObservations + progressAssessment
    final observations = json['sessionObservations'] as String? ?? json['therapistNotes'] as String? ?? '';
    final assessment = json['progressAssessment'] as String? ?? '';
    final therapistNotes = [observations, assessment].where((s) => s.isNotEmpty).join('\n');

    // recommendations
    final recommendations = json['recommendationsForParents'] as String?
        ?? json['recommendations'] as String?
        ?? '';

    // status: exerciseType or status field
    final status = json['exerciseType'] as String?
        ?? json['status'] as String?
        ?? '';

    // title
    final reportTitle = json['reportTitle'] as String?
        ?? json['exerciseType'] as String?
        ?? 'تقرير التقدم';

    return ReportModel(
      id: id,
      childName: childName,
      reportTitle: reportTitle,
      date: date,
      status: status,
      overallProgress: (json['overallProgress'] as num?)?.toDouble() ?? 0.0,
      skills: (json['skills'] as List<dynamic>?)
              ?.map((e) => SkillProgressModel.fromJson(e as Map<String, dynamic>))
              .toList() ??
          [],
      therapistNotes: therapistNotes,
      recommendations: recommendations,
    );
  }
}
  // factory ReportModel.demo() {
  //   return ReportModel(
  //     id: '1',
  //     childName: 'أسامة أحمد',
  //     reportTitle: 'تقرير التقدم الشهري',
  //     date: '2024-06-01',
  //     status: 'ممتاز',
  //     overallProgress: 0.82,
  //     skills: [
  //       SkillProgressModel(name: 'التواصل', percent: 0.82),
  //       SkillProgressModel(name: 'التوازن', percent: 0.7),
  //       SkillProgressModel(name: 'الإدراك', percent: 0.75),
  //     ],
  //     therapistNotes: 'الجود أظهر مرونة كبيرة في جلسات الأسبوع الأخير.',
  //     recommendations: 'زيادة عدد جلسات التواصل السمعي مرات أسبوعياً.',
  //   );
  // }

  // static List<ReportModel> demoList() {
  //   return [
  //     ReportModel.demo(),
  //     ReportModel(
  //       id: '2',
  //       childName: 'فاطمة محمود',
  //       reportTitle: 'تقرير الحضور والالتزام',
  //       date: '2024-05-28',
  //       status: 'جيد',
  //       overallProgress: 0.64,
  //       skills: [
  //         SkillProgressModel(name: 'الإدراك', percent: 0.6),
  //         SkillProgressModel(name: 'الاستجابة', percent: 0.78),
  //         SkillProgressModel(name: 'التوازن', percent: 0.55),
  //       ],
  //       therapistNotes: 'ريان يتحسن بثبات، يحتاج دعم في السيطرة الحركية.',
  //       recommendations: 'تنفيذ أنشطة التوازن اليومي وتقسيم المهام الطويلة.',
  //     ),
//     ];
//   }
// }
