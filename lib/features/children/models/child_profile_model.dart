import '../data/models/child_api_model.dart';

/// Profile details for a single child from GET /api/children/{id}.
class ChildProfileModel {
  final String id;
  final String fullName;
  final DateTime? dateOfBirth;
  final String gender;
  final String diagnosisType;
  final String? diagnosisDetails;
  final String status;
  final int? specialistId;
  final int? parentId;
  final String specialistName;
  final String? avatarUrl;

  const ChildProfileModel({
    required this.id,
    required this.fullName,
    this.dateOfBirth,
    this.gender = '',
    this.diagnosisType = '',
    this.diagnosisDetails,
    this.status = '',
    this.specialistId,
    this.parentId,
    this.specialistName = '',
    this.avatarUrl,
  });

  factory ChildProfileModel.fromApiModel(ChildApiModel apiModel) {
    return ChildProfileModel(
      id: apiModel.id.toString(),
      fullName: apiModel.fullName ?? '',
      dateOfBirth: apiModel.dateOfBirth,
      gender: apiModel.gender ?? '',
      diagnosisType: apiModel.diagnosisType ?? '',
      diagnosisDetails: apiModel.diagnosisDetails,
      status: apiModel.status ?? '',
      specialistId: apiModel.specialistId,
      parentId: apiModel.parentId,
      specialistName: apiModel.specialistName ?? '',
      avatarUrl: apiModel.avatarUrl,
    );
  }

  int get age {
    if (dateOfBirth == null) return 0;
    final now = DateTime.now();
    var age = now.year - dateOfBirth!.year;
    if (now.month < dateOfBirth!.month ||
        (now.month == dateOfBirth!.month && now.day < dateOfBirth!.day)) {
      age--;
    }
    return age;
  }
}
