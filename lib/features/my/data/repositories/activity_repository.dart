import 'package:dio/dio.dart';
import 'package:hearai/features/my/data/models/activity_dto.dart';

abstract interface class ActivityRepository {
  Future<List<ActivityDto>> getActivities();
}

class ActivityRepositoryImpl implements ActivityRepository {
  const ActivityRepositoryImpl(this._dio);

  final Dio _dio;

  @override
  Future<List<ActivityDto>> getActivities() async {
    final response = await _dio.get("/activities");
    final data = response.data as List<dynamic>;
    return data.map((json) => ActivityDto.fromJson(json)).toList();
  }
}
