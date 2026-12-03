import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:fluwx/fluwx.dart';
import 'package:hearai/core/di/bootstrap.dart';
import 'package:hearai/features/sign_up/data/services/google_auth_service.dart';
import 'package:material_ui/material_ui.dart';

import 'app.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await dotenv.load();
  await initFluwx();
  await initGoogleAuth();

  final container = await createContainer();

  runApp(
    UncontrolledProviderScope(
      container: container,
      child: const HearAiApp(),
    ),
  );
}

Future<void> initFluwx() async {
  final wechatAppId = dotenv.get('WECHAT_APPID', fallback: '');
  final Fluwx fluwx = Fluwx();
  await fluwx.registerApi(appId: wechatAppId, doOnAndroid: true, doOnIOS: true);
  var result = await fluwx.isWeChatInstalled;
  debugPrint('WECHAT is installed = $result');
}

Future<void> initGoogleAuth() async {
  final googleClientId = dotenv.get('GOOGLE_CLIENT_ID', fallback: '');
  final googleAuth = GoogleAuthService();
  await googleAuth.initialize(googleClientId);
}
