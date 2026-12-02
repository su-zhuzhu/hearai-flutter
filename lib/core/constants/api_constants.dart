import 'package:flutter/foundation.dart';

abstract final class ApiConstants {
  /// 开发环境（局域网后端），debug / profile 构建使用
  static const String devBaseUrl = 'http://192.168.3.14:3000/api';

  /// 正式环境，release 构建使用
  static const String prodBaseUrl = 'https://api.zhuzhu.website/hearai/api';

  /// 未传 `--dart-define=API_BASE_URL` 时为空串
  static const String _apiBaseUrlOverride = String.fromEnvironment(
    'API_BASE_URL',
  );

  /// 后端地址：`--dart-define=API_BASE_URL=...` 优先，否则按构建模式自动选择
  ///
  /// - `flutter run` / `flutter build apk --debug` -> [devBaseUrl]
  /// - `flutter build apk --release` -> [prodBaseUrl]
  static const String baseUrl = _apiBaseUrlOverride != ''
      ? _apiBaseUrlOverride
      : (kReleaseMode ? prodBaseUrl : devBaseUrl);

  static const Duration connectTimeout = Duration(seconds: 6);
  static const Duration receiveTimeout = Duration(seconds: 6);
}
