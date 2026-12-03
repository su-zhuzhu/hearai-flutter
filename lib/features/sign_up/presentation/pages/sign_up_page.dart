import 'package:fluwx/fluwx.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hearai/core/core.dart';
import 'package:hearai/features/sign_up/data/models/sign_up_google_dto.dart';
import 'package:hearai/features/sign_up/data/models/sign_up_wechat_dto.dart';
import 'package:hearai/features/sign_up/data/services/google_auth_service.dart';
import 'package:hearai/features/sign_up/presentation/providers/auth_repository_provider.dart';
import 'package:hearai/features/sign_up/presentation/widgets/google_login_btn.dart';
import 'package:hearai/features/sign_up/presentation/widgets/wechat_login_btn.dart';
import 'package:material_ui/material_ui.dart';

// 注册 - 登录
class SignUpPage extends ConsumerStatefulWidget {
  const SignUpPage({super.key});

  @override
  ConsumerState<SignUpPage> createState() => _SignUpPageState();
}

class _SignUpPageState extends ConsumerState<SignUpPage> {
  late final _authRepository = ref.read(authRepositoryProvider);
  late final _authController = ref.read(authControllerProvider);

  bool _isGoogleLoading = false;
  final googleAuth = GoogleAuthService();

  bool _isWechatLoading = false;
  final Fluwx _fluwx = Fluwx();

  @override
  void initState() {
    super.initState();
    _fluwx.addSubscriber(_onWechatAuthResponse);
  }

  // --- WeChat auth callback ---

  Future<void> _onWechatAuthResponse(WeChatResponse response) async {
    if (response is! WeChatAuthResponse) return;
    final code = response.code;
    if (code == null) return;

    try {
      final result = await _authRepository.signUpWechat(
        SignUpWechatDto(code: code),
      );

      if (!mounted) return;

      _authController.setAuth(
        accessToken: result.accessToken,
        newUser: result.newUser,
      );
      // Navigation is handled by GoRouter's redirect — no manual push needed.
    } on Exception {
      if (mounted) {
        setState(() => _isWechatLoading = false);
      }
      debugPrint(
        'SignUpPage Exception: errCode:${response.errCode}, errStr:${response.errStr}',
      );
    }
  }

  // --- Handlers ---

  Future<void> _onGoogleLogin() async {
    setState(() => _isGoogleLoading = true);
    try {
      final idToken = await googleAuth.signIn();
      if (idToken == null) return;
      final result = await _authRepository.signUpGoogle(
        SignUpGoogleDto(idToken: idToken),
      );
      _authController.setAuth(
        accessToken: result.accessToken,
        newUser: result.newUser,
      );
    } finally {
      if (mounted) {
        setState(() => _isGoogleLoading = false);
      }
    }
  }

  Future<void> _onWechatLogin() async {
    setState(() => _isWechatLoading = true);
    try {
      await _fluwx.authBy(
        which: NormalAuth(scope: 'snsapi_userinfo', state: 'zhuzhu123'),
      );
    } finally {
      if (mounted) {
        setState(() => _isWechatLoading = false);
      }
    }
  }

  // --- Build ---

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Center(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: AppDimensions.xl),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                GoogleLoginBtn(
                  onPressed: _onGoogleLogin,
                  isLoading: _isGoogleLoading,
                ),
                const SizedBox(height: AppDimensions.md),
                WechatLoginBtn(
                  onPressed: _onWechatLogin,
                  isLoading: _isWechatLoading,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
