/// Generated from OpenAPI schema: UpdateChildDto
class UpdateChildDto {
  final String? fullName;
  final DateTime? dateOfBirth;
  final String? gender;
  final String? diagnosisType;
  final String? diagnosisDetails;
  final String? status;
  final int? specialistId;
  final int? parentId;

  const UpdateChildDto({
    this.fullName,
    this.dateOfBirth,
    this.gender,
    this.diagnosisType,
    this.diagnosisDetails,
    this.status,
    this.specialistId,
    this.parentId,
  });

  factory UpdateChildDto.fromJson(Map<String, dynamic> json) {
    return UpdateChildDto(
      fullName: json['fullName'] as String?,
      dateOfBirth: json['dateOfBirth'] != null
          ? DateTime.tryParse(json['dateOfBirth'].toString())
          : null,
      gender: json['gender'] as String?,
      diagnosisType: json['diagnosisType'] as String?,
      diagnosisDetails: json['diagnosisDetails'] as String?,
      status: json['status'] as String?,
      specialistId: _readInt(json['specialistId']),
      parentId: _readInt(json['parentId']),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'fullName': fullName,
      'dateOfBirth': dateOfBirth?.toIso8601String(),
      'gender': gender,
      'diagnosisType': diagnosisType,
      'diagnosisDetails': diagnosisDetails,
      'status': status,
      'specialistId': specialistId,
      'parentId': parentId,
    };
  }
}

int? _readInt(dynamic value) {
  if (value == null) return null;
  if (value is int) return value;
  return int.tryParse(value.toString());
}
