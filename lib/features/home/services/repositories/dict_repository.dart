import 'package:dio/dio.dart';
import 'package:hearai/features/home/home.dart';

abstract interface class DictRepository {
  Future<DictDtoModel> getDict(String word);
  Future<void> badFeedback(String word);
}

class DictRepositoryImpl implements DictRepository {
  const DictRepositoryImpl({required this.dio});

  final Dio dio;

  @override
  Future<DictDtoModel> getDict(String word) async {
    final response = await dio.get("/dicts/$word");
    return DictDtoModel.fromJson(response.data);
  }

  @override
  Future<void> badFeedback(String word) async {
    await dio.post("/dicts/$word/bad-feedback");
  }
}
