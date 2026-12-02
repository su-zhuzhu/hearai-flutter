import 'package:dio/dio.dart';
import 'package:hearai/features/home/data/models/report_sentence_dto.dart';
import 'package:hearai/features/home/data/models/sentence_dto.dart';

abstract interface class SentenceRepository {
  Future<List<SentenceDto>> getSentences();
  Future<List<SentenceDto>> getNextSentences();
  Future<void> report(ReportSentenceDto body);
}

class SentenceRepositoryImpl implements SentenceRepository {
  const SentenceRepositoryImpl({required this.dio});

  final Dio dio;

  @override
  Future<List<SentenceDto>> getSentences() async {
    final response = await dio.get("/sentences");
    final data = response.data as List<dynamic>;
    return data.map((json) => SentenceDto.fromJson(json)).toList();
  }

  @override
  Future<List<SentenceDto>> getNextSentences() async {
    final response = await dio.get("/sentences/next");
    final data = response.data as List<dynamic>;
    return data.map((json) => SentenceDto.fromJson(json)).toList();
  }

  @override
  Future<void> report(ReportSentenceDto body) async {
    await dio.post("/sentences/report", data: body.toJson());
  }
}
