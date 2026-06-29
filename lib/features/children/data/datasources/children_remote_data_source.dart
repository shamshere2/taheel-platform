import 'package:taheal_platform/core/network/dio_client.dart';
import '../models/child_api_model.dart';
import '../models/child_dashboard_api_model.dart';
import '../models/child_home_plan_api_model.dart';
import '../models/child_session_api_model.dart';

abstract class ChildrenRemoteDataSource {
  /// GET /api/parent/children
  /// TODO: Requires authentication token (Bearer) attached by DioClient.
  Future<List<ChildApiModel>> fetchParentChildren();

  /// GET /api/children/{id}
  /// TODO: Requires authentication token (Bearer) attached by DioClient.
  Future<ChildApiModel> fetchChildById(String childId);

  /// GET /api/children/my-dashboard
  /// TODO: Requires authentication token (Bearer) attached by DioClient.
  /// TODO: Replace with a dedicated progress endpoint when available.
  Future<ChildDashboardApiModel> fetchChildDashboard();

  /// GET /api/parent/children/{childId}/plan
  /// TODO: Requires authentication token (Bearer) attached by DioClient.
  Future<ChildHomePlanApiModel> fetchChildHomePlan(String childId);

  /// GET /api/parent/children/{childId}/sessions
  /// TODO: Requires authentication token (Bearer) attached by DioClient.
  Future<List<ChildSessionApiModel>> fetchChildSessions(String childId);
}

class ChildrenRemoteDataSourceImpl implements ChildrenRemoteDataSource {
  final DioClient dioClient;

  ChildrenRemoteDataSourceImpl({required this.dioClient});

  @override
  Future<List<ChildApiModel>> fetchParentChildren() async {
    final response = await dioClient.get('/api/parent/children');
    return _parseChildList(response.data);
  }

  @override
  Future<ChildApiModel> fetchChildById(String childId) async {
    final response = await dioClient.get('/api/children/$childId');
    return ChildApiModel.fromJson(_asMap(response.data));
  }

  @override
  Future<ChildDashboardApiModel> fetchChildDashboard() async {
    final response = await dioClient.get('/api/children/my-dashboard');
    return ChildDashboardApiModel.fromJson(_asMap(response.data));
  }

  @override
  Future<ChildHomePlanApiModel> fetchChildHomePlan(String childId) async {
    final response = await dioClient.get('/api/parent/children/$childId/plan');
    return ChildHomePlanApiModel.fromJson(_asMap(response.data));
  }

  @override
  Future<List<ChildSessionApiModel>> fetchChildSessions(String childId) async {
    final response = await dioClient.get('/api/parent/children/$childId/sessions');
    return _parseSessionList(response.data);
  }

  List<ChildApiModel> _parseChildList(dynamic data) {
    final items = _extractList(data);
    return items
        .whereType<Map>()
        .map((item) => ChildApiModel.fromJson(Map<String, dynamic>.from(item)))
        .toList();
  }

  List<ChildSessionApiModel> _parseSessionList(dynamic data) {
    final items = _extractList(data);
    return items
        .whereType<Map>()
        .map(
          (item) => ChildSessionApiModel.fromJson(
            Map<String, dynamic>.from(item),
          ),
        )
        .toList();
  }

  List<dynamic> _extractList(dynamic data) {
    if (data is List) return data;
    if (data is Map<String, dynamic>) {
      return (data['items'] ??
              data['data'] ??
              data['children'] ??
              data['results']) as List<dynamic>? ??
          [];
    }
    if (data is Map) {
      return _extractList(Map<String, dynamic>.from(data));
    }
    return [];
  }

  Map<String, dynamic> _asMap(dynamic data) {
    if (data is Map<String, dynamic>) return data;
    if (data is Map) return Map<String, dynamic>.from(data);
    return {};
  }
}
