import 'update_child_dto.dart';

/// API response model for a child record.
/// Extends [UpdateChildDto] fields with response-only properties.
class ChildApiModel {
  final int id;
  final String? fullName;
  final DateTime? dateOfBirth;
  final String? gender;
  final String? diagnosisType;
  final String? diagnosisDetails;
  final String? status;
  final int? specialistId;
  final int? parentId;
  final String? specialistName;
  final String? avatarUrl;
  final double? progressPercentage;
  final String? progressTitle;
  final String? lastSession;

  const ChildApiModel({
    required this.id,
    this.fullName,
    this.dateOfBirth,
    this.gender,
    this.diagnosisType,
    this.diagnosisDetails,
    this.status,
    this.specialistId,
    this.parentId,
    this.specialistName,
    this.avatarUrl,
    this.progressPercentage,
    this.progressTitle,
    this.lastSession,
  });

  factory ChildApiModel.fromJson(Map<String, dynamic> json) {
    final dto = UpdateChildDto.fromJson(json);

    return ChildApiModel(
      id: _readRequiredInt(json['id']),
      fullName: dto.fullName ?? json['name'] as String?,
      dateOfBirth: dto.dateOfBirth,
      gender: dto.gender,
      diagnosisType: dto.diagnosisType,
      diagnosisDetails: dto.diagnosisDetails,
      status: dto.status,
      specialistId: dto.specialistId,
      parentId: dto.parentId,
      specialistName: json['specialistName'] as String? ??
          json['therapistName'] as String?,
      avatarUrl: json['avatarUrl'] as String? ?? json['avatar'] as String?,
      progressPercentage: _readDouble(
        json['progressPercentage'] ?? json['progress'],
      ),
      progressTitle: json['progressTitle'] as String? ??
          json['diagnosisType'] as String?,
      lastSession: json['lastSession'] as String?,
    );
  }
}

int _readRequiredInt(dynamic value) {
  if (value is int) return value;
  return int.parse(value.toString());
}

double? _readDouble(dynamic value) {
  if (value == null) return null;
  if (value is num) return value.toDouble();
  return double.tryParse(value.toString());
}
