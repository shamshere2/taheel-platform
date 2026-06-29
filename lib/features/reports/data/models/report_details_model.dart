class ReportDetailsModel {
  final int id;
  final int childId;
  final String childName;
  final String specialistName;
  final String reportDate;
  final int progressPercentage;
  final int motorSkillsScore;
  final int balanceScore;
  final int flexibilityScore;
  final int coordinationScore;
  final String sessionObservations;
  final String progressAssessment;
  final String challengesNoticed;
  final String recommendationsForParents;
  final String? pdfViewUrl;
  final String? pdfDownloadUrl;
  final String status;

  ReportDetailsModel({
    required this.id,
    required this.childId,
    required this.childName,
    required this.specialistName,
    required this.reportDate,
    required this.progressPercentage,
    required this.motorSkillsScore,
    required this.balanceScore,
    required this.flexibilityScore,
    required this.coordinationScore,
    required this.sessionObservations,
    required this.progressAssessment,
    required this.challengesNoticed,
    required this.recommendationsForParents,
    this.pdfViewUrl,
    this.pdfDownloadUrl,
    this.status = 'ممتاز',
  });

  factory ReportDetailsModel.demo() {
    return ReportDetailsModel(
      id: 1,
      childId: 1,
      childName: 'أسامة أحمد',
      specialistName: 'د. فاطمة محمود',
      reportDate: '2024-06-01',
      progressPercentage: 74,
      motorSkillsScore: 78,
      balanceScore: 72,
      flexibilityScore: 68,
      coordinationScore: 75,
      sessionObservations:
          'لاحظنا تحسناً ملحوظاً في قدرة الطفل على التوازن أثناء المشي. الطفل يظهر تركيزاً جيداً وينفذ التعليمات بشكل صحيح.',
      progressAssessment:
          'الطفل يحقق تقدماً جيداً في البرنامج العلاجي. هناك تحسن واضح في المهارات الحركية والتوازن خلال الشهر الماضي.',
      challengesNoticed:
          'الطفل يواجه صعوبة بسيطة في تمارين المرونة. يحتاج إلى تركيز أكثر على تمارين الإطالة والمرونة.',
      recommendationsForParents:
          '1. استمروا في ممارسة التمارين اليومية في البيت\n2. ركزوا على تمارين المرونة لمدة 10 دقائق يومياً\n3. شجعوا الطفل على المشي واللعب النشط\n4. تابعوا معه الجلسات الأسبوعية',
      pdfViewUrl: 'https://example.com/reports/1/view',
      pdfDownloadUrl: 'https://example.com/reports/1/download',
      status: 'ممتاز',
    );
  }

  static List<ReportDetailsModel> demoList() {
    return [
      ReportDetailsModel.demo(),
      ReportDetailsModel(
        id: 2,
        childId: 2,
        childName: 'فاطمة محمود',
        specialistName: 'د. أحمد علي',
        reportDate: '2024-05-28',
        progressPercentage: 65,
        motorSkillsScore: 68,
        balanceScore: 62,
        flexibilityScore: 60,
        coordinationScore: 65,
        sessionObservations:
            'الطفلة تظهر اهتماماً جيداً بالبرنامج وتتابع التعليمات بشكل صحيح.',
        progressAssessment:
            'تقدم مقبول في البرنامج. هناك حاجة لزيادة الالتزام بالتمارين المنزلية.',
        challengesNoticed:
            'الطفلة تواجه صعوبة في بعض التمارين التي تتطلب توازناً عالياً.',
        recommendationsForParents:
            '1. زيادة المتابعة المنزلية\n2. تطبيق التمارين بشكل منتظم\n3. تشجيع الطفلة على الحركة النشطة',
        status: 'جيد',
      ),
    ];
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'childId': childId,
      'childName': childName,
      'specialistName': specialistName,
      'reportDate': reportDate,
      'progressPercentage': progressPercentage,
      'motorSkillsScore': motorSkillsScore,
      'balanceScore': balanceScore,
      'flexibilityScore': flexibilityScore,
      'coordinationScore': coordinationScore,
      'sessionObservations': sessionObservations,
      'progressAssessment': progressAssessment,
      'challengesNoticed': challengesNoticed,
      'recommendationsForParents': recommendationsForParents,
      'pdfViewUrl': pdfViewUrl,
      'pdfDownloadUrl': pdfDownloadUrl,
      'status': status,
    };
  }

  factory ReportDetailsModel.fromJson(Map<String, dynamic> json) {
    // Parse progress percentage safely from text or fields
    int progress = _readInt(json['progressPercentage'] ?? json['progress']) ?? 0;
    if (progress == 0) {
      final assessment = (json['progressAssessment'] ?? '').toString();
      final match = RegExp(r'(\d+)\s*%').firstMatch(assessment);
      if (match != null) {
        progress = int.tryParse(match.group(1) ?? '0') ?? 0;
      } else {
        progress = 75; // Default safe progress value
      }
    }

    // Format date safely
    String dateStr = '';
    final rawDate = json['sessionDate'] ?? json['createdAt'] ?? json['reportDate'];
    if (rawDate != null) {
      try {
        final dt = DateTime.parse(rawDate.toString());
        dateStr = '${dt.year}-${dt.month.toString().padLeft(2, '0')}-${dt.day.toString().padLeft(2, '0')}';
      } catch (_) {
        dateStr = rawDate.toString();
      }
    }

    return ReportDetailsModel(
      id: _readRequiredInt(json['id']),
      childId: _readRequiredInt(json['childId']),
      childName: (json['childName'] ?? '') as String,
      specialistName: (json['specialistName'] ?? '') as String,
      reportDate: dateStr,
      progressPercentage: progress,
      motorSkillsScore: _readInt(json['motorSkillsScore']) ?? 70,
      balanceScore: _readInt(json['balanceScore']) ?? 75,
      flexibilityScore: _readInt(json['flexibilityScore']) ?? 65,
      coordinationScore: _readInt(json['coordinationScore']) ?? 80,
      sessionObservations: (json['sessionObservations'] ?? json['observations'] ?? '') as String,
      progressAssessment: (json['progressAssessment'] ?? '') as String,
      challengesNoticed: (json['challengesNoticed'] ?? '') as String,
      recommendationsForParents: (json['recommendationsForParents'] ?? '') as String,
      pdfViewUrl: json['pdfViewUrl'] as String? ?? json['reportFilePath'] as String?,
      pdfDownloadUrl: json['pdfDownloadUrl'] as String? ?? json['reportFilePath'] as String?,
      status: (json['status'] ?? json['exerciseType'] ?? 'ممتاز') as String,
    );
  }
}

int _readRequiredInt(dynamic value) {
  if (value is int) return value;
  if (value == null) return 0;
  return int.tryParse(value.toString()) ?? 0;
}

int? _readInt(dynamic value) {
  if (value == null) return null;
  if (value is int) return value;
  return int.tryParse(value.toString());
}
