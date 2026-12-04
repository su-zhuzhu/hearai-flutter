import 'package:dio/dio.dart';

/// Injects the current auth token into every request's Authorization header.
///
/// The token is fetched lazily via [getToken] so it always reflects the
/// current [AuthController] state (post-login, post-restore, post-logout).
///
/// When the server answers 401 the stored token is no longer valid (expired
/// or revoked), so [onUnauthorized] is invoked to clear the auth state.
/// The router listens to that state and sends the user back to sign-in --
/// otherwise an expired-but-persisted token would keep the app stuck on the
/// authenticated routes with every request failing.
class AuthInterceptor extends Interceptor {
  AuthInterceptor({required this.getToken, this.onUnauthorized});

  final String? Function() getToken;
  final void Function()? onUnauthorized;

  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    final token = getToken();
    if (token != null && token.isNotEmpty) {
      options.headers['Authorization'] = 'Bearer $token';
    }
    handler.next(options);
  }

  @override
  void onError(DioException err, ErrorInterceptorHandler handler) {
    if (err.response?.statusCode == 401 &&
        _usedCurrentToken(err.requestOptions)) {
      onUnauthorized?.call();
    }
    handler.next(err);
  }

  /// A 401 only means the *current* session is invalid. Requests that were
  /// sent with an older token can still fail after a re-login; logging out
  /// on those would kill the fresh session.
  bool _usedCurrentToken(RequestOptions options) {
    final token = getToken();
    if (token == null || token.isEmpty) return false;
    return options.headers['Authorization'] == 'Bearer $token';
  }
}
