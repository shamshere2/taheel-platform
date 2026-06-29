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
