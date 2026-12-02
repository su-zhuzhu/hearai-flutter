import 'package:dio/dio.dart';
import 'package:hearai/features/home/data/models/dict_dto.dart';

abstract interface class DictRepository {
  Future<DictDto> getDict(String word);
  Future<void> badFeedback(String word);
}

class DictRepositoryImpl implements DictRepository {
  const DictRepositoryImpl(this._dio);

  final Dio _dio;

  @override
  Future<DictDto> getDict(String word) async {
    final response = await _dio.get("/dicts/$word");
    return DictDto.fromJson(response.data);
  }

  @override
  Future<void> badFeedback(String word) async {
    await _dio.post("/dicts/$word/bad-feedback");
  }
}
