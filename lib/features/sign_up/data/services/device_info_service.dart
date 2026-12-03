import 'dart:convert';

import 'package:device_info_plus/device_info_plus.dart';

class DeviceInfoService {
  final DeviceInfoPlugin _plugin = DeviceInfoPlugin();

  /// /auth/sign-in 的 deviceInfo 字段，JSON 字符串
  Future<String> deviceInfo() async {
    final android = await _plugin.androidInfo;

    return jsonEncode({
      'brand': android.brand,
      'model': android.model,
      'release': android.version.release,
      'sdkInt': android.version.sdkInt,
      'isPhysicalDevice': android.isPhysicalDevice,
    });
  }
}
