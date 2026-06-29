import 'package:taheal_platform/core/network/dio_client.dart';
import 'package:taheal_platform/core/storage/token_storage.dart';
import 'package:taheal_platform/features/rehabilitation_plan/data/models/rehabilitation_plan_model.dart';

class RehabilitationPlanRemoteDataSource {
  final DioClient dioClient;
  final TokenStorage tokenStorage;

  RehabilitationPlanRemoteDataSource({
    required this.dioClient,
    required this.tokenStorage,
  });

  bool get _isParent {
    final role = tokenStorage.getRole()?.toLowerCase();
    return role == 'parent';
  }

  /// GET /api/rehab-plans/child/{childId}/latest (or /api/parent/children/{childId}/plan for parents)
  Future<RehabilitationPlanModel> getLatestPlan(int childId) async {
    final path = _isParent
        ? '/api/parent/children/$childId/plan'
        : '/api/rehab-plans/child/$childId/latest';
    final response = await dioClient.get(path);
    return RehabilitationPlanModel.fromJson(_asMap(response.data));
  }

  /// GET /api/rehab-plans/child/{childId}/all (or /api/parent/children/{childId}/plan for parents)
  Future<List<RehabilitationPlanModel>> getAllPlans(
    int childId, {
    int page = 1,
    int pageSize = 20,
  }) async {
    if (_isParent) {
      try {
        final plan = await getLatestPlan(childId);
        return [plan];
      } catch (e) {
        return [];
      }
    }

    final response = await dioClient.get(
      '/api/rehab-plans/child/$childId/all',
      queryParameters: {'page': page, 'pageSize': pageSize},
    );

    final items = _extractList(response.data);
    return items
        .whereType<Map>()
        .map(
          (item) =>
              RehabilitationPlanModel.fromJson(Map<String, dynamic>.from(item)),
        )
        .toList();
  }

  List<dynamic> _extractList(dynamic data) {
    if (data is List) return data;
    if (data is Map<String, dynamic>) {
      return (data['items'] ?? data['data'] ?? data['results'])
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
