import 'package:dio/dio.dart';
import 'package:hearai/features/home/home.dart';

abstract interface class SentenceRepository {
  Future<List<SentenceDtoModel>> getSentences();
  Future<List<SentenceDtoModel>> getNextSentences();
  Future<void> report(ReportSentenceDtoModel body);
}

class SentenceRepositoryImpl implements SentenceRepository {
  const SentenceRepositoryImpl({required this.dio});

  final Dio dio;

  @override
  Future<List<SentenceDtoModel>> getSentences() async {
    final response = await dio.get("/sentences");
    final data = response.data as List<dynamic>;
    return data.map((json) => SentenceDtoModel.fromJson(json)).toList();
  }

  @override
  Future<List<SentenceDtoModel>> getNextSentences() async {
    final response = await dio.get("/sentences/next");
    final data = response.data as List<dynamic>;
    return data.map((json) => SentenceDtoModel.fromJson(json)).toList();
  }

  @override
  Future<void> report(ReportSentenceDtoModel body) async {
    await dio.post("/sentences/report", data: body.toJson());
  }
}
