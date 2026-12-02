import 'package:google_sign_in/google_sign_in.dart';

class GoogleAuthService {
  final GoogleSignIn _googleSignIn = GoogleSignIn.instance;

  Future<void>? _initializeFuture;

  Future<void> initialize(String serverClientId) {
    return _initializeFuture ??= _googleSignIn.initialize(
      serverClientId: serverClientId,
    );
  }

  Future<String?> signIn() async {
    try {
      final account = await _googleSignIn.authenticate();

      // 获取 Google ID Token
      final idToken = account.authentication.idToken;

      if (idToken == null) {
        throw Exception('Google ID Token 获取失败');
      }

      return idToken;
    } on GoogleSignInException catch (e) {
      if (e.code == GoogleSignInExceptionCode.canceled) {
        return null;
      }
      rethrow;
    }
  }

  Future<void> signOut() async {
    await _googleSignIn.signOut();
  }
}
