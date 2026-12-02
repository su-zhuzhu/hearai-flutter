import 'package:dio/dio.dart';
import 'package:hearai/features/setting/data/models/trophy_count.dart';
import 'package:hearai/features/setting/data/models/trophy_dto.dart';

abstract interface class TrophyRepository {
  Future<TrophyCount> getMyTrophyCount();
  Future<List<TrophyDto>> getMyTrophies();
}

class TrophyRepositoryImpl implements TrophyRepository {
  const TrophyRepositoryImpl(this._dio);

  final Dio _dio;

  @override
  Future<TrophyCount> getMyTrophyCount() async {
    final response = await _dio.get("/trophies/count");
    return TrophyCount.fromJson(response.data);
  }

  @override
  Future<List<TrophyDto>> getMyTrophies() async {
    final response = await _dio.get("/trophies");
    final data = response.data as List<dynamic>;
    return data.map((json) => TrophyDto.fromJson(json)).toList();
  }
}
