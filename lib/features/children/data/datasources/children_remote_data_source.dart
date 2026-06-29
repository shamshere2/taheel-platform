import '../../../../core/network/dio_client.dart';
import '../models/child_api_model.dart';
import '../models/child_home_plan_api_model.dart';
import '../models/child_session_api_model.dart';
import '../models/create_child_dto.dart';

abstract class ChildrenRemoteDataSource {
  Future<List<ChildApiModel>> fetchParentChildren();
  Future<ChildApiModel> fetchChildById(String childId);
  Future<ChildHomePlanApiModel> fetchChildHomePlan(String childId);
  Future<List<ChildSessionApiModel>> fetchChildSessions(String childId);
  Future<void> addChild(CreateChildDto child);
}

class ChildrenRemoteDataSourceImpl implements ChildrenRemoteDataSource {
  final DioClient dioClient;

  ChildrenRemoteDataSourceImpl({required this.dioClient});

  @override
  Future<void> addChild(CreateChildDto child) async {
    await dioClient.post('/api/children', data: child.toJson());
  }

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
  Future<ChildHomePlanApiModel> fetchChildHomePlan(String childId) async {
    final response = await dioClient.get('/api/parent/children/$childId/plan');
    return ChildHomePlanApiModel.fromJson(_asMap(response.data));
  }

  @override
  Future<List<ChildSessionApiModel>> fetchChildSessions(String childId) async {
    final response = await dioClient.get(
      '/api/parent/children/$childId/sessions',
    );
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
          (item) =>
              ChildSessionApiModel.fromJson(Map<String, dynamic>.from(item)),
        )
        .toList();
  }

  List<dynamic> _extractList(dynamic data) {
    if (data is List) return data;
    if (data is Map<String, dynamic>) {
      return (data['items'] ??
                  data['data'] ??
                  data['children'] ??
                  data['results'])
              as List<dynamic>? ??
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
