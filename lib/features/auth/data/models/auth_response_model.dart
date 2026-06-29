import '../../domain/entities/auth_response.dart';
import 'parent_model.dart';

class AuthResponseModel extends AuthResponse {
  final ParentModel? parent;

  AuthResponseModel({required super.token, super.role = 'parent', this.parent});

  factory AuthResponseModel.fromJson(Map<String, dynamic> json) {
    // Parse token from various possible response formats
    final token =
        json['token'] ?? json['accessToken'] ?? json['data']?['token'];

    if (token == null || token is! String || token.isEmpty) {
      throw Exception('Failed to parse authentication token.');
    }

    // Parse parent data if available
    ParentModel? parent;
    if (json['parent'] != null && json['parent'] is Map<String, dynamic>) {
      parent = ParentModel.fromJson(json['parent'] as Map<String, dynamic>);
    }

    // Parse role from various possible field names
    final role = json['role'] ??
        json['userRole'] ??
        json['data']?['role'] ??
        json['data']?['userRole'] ??
        'Parent';

    return AuthResponseModel(token: token, role: role?.toString(), parent: parent);
  }
}
