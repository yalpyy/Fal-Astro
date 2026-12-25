import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../core/services/social_auth_service.dart';
import '../../../core/theme/premium_theme.dart';
import '../../../core/utils/platform_utils.dart';
import '../../providers/auth_provider.dart';
import '../../router/route_names.dart';
import '../../widgets/common/loading_overlay.dart';
import '../../widgets/common/star_field.dart';
import 'widgets/email_sign_in_form.dart';

/// Giriş ekranı: Apple, Google ya da e-posta. Metinler onaylanmadan giriş açılmaz.
class AuthScreen extends ConsumerStatefulWidget {
  const AuthScreen({super.key});

  @override
  ConsumerState<AuthScreen> createState() => _AuthScreenState();
}

class _AuthScreenState extends ConsumerState<AuthScreen> {
  bool _accepted = false;
  bool _showEmail = false;
  bool _busy = false;

  void _toast(String text) => ScaffoldMessenger.of(context)
      .showSnackBar(SnackBar(content: Text(text)));

  Future<void> _continue(Future<void> Function() action) async {
    if (!_accepted) {
      _toast('Devam etmek için aşağıdaki metinleri onayla.');
      return;
    }
    if (_busy) return;
    setState(() => _busy = true);
    try {
      await action();
    } catch (e) {
      debugPrint('Sosyal giriş: $e');
      if (mounted) _toast('Giriş tamamlanamadı. Lütfen tekrar dene.');
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  Future<void> _apple() => _continue(() async {
        if (ref.read(authProvider).isUnconfigured) {
          _toast('Giriş bu önizlemede kapalı.');
          return;
        }
        await SocialAuthService.instance.signInWithApple();
      });

  Future<void> _google() => _continue(() async {
        if (!SocialAuthService.isGoogleConfigured) {
          _toast('Google ile giriş henüz açık değil.');
          return;
        }
        await SocialAuthService.instance.signInWithGoogle();
      });

  @override
  Widget build(BuildContext context) {
    final auth = ref.watch(authProvider);
    final showApple = PlatformUtils.isApplePlatform || auth.isUnconfigured;

    return Scaffold(
      backgroundColor: PremiumColors.backgroundDark,
      body: LoadingOverlay(
        // Giriş yapıldıysa profil gelene kadar bekletir
        isLoading: _busy || auth.isLoading || auth.isAuthenticated,
        child: Stack(
          children: [
            const Positioned.fill(child: StarField()),
            SafeArea(
              child: Center(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.all(24),
                  child: ConstrainedBox(
                    constraints: const BoxConstraints(maxWidth: 440),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        Center(
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(26),
                            child: Image.asset(
                              'assets/icon/app_icon_1024.png',
                              width: 108,
                              cacheWidth: 324,
                            ),
                          ),
                        ),
                        const SizedBox(height: 24),
                        const Text(
                          'Fincanın seni bekliyor',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontFamily: 'Lora',
                            fontWeight: FontWeight.w700,
                            color: Colors.white,
                            fontSize: 30,
                            height: 1.15,
                          ),
                        ),
                        const SizedBox(height: 10),
                        const Text(
                          'Fallarını saklamak için giriş yap.',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            color: PremiumColors.textSecondary,
                            fontSize: 16,
                          ),
                        ),
                        const SizedBox(height: 32),
                        if (auth.error != null) ...[
                          Container(
                            padding: const EdgeInsets.all(14),
                            decoration: BoxDecoration(
                              color: const Color(0xFF5A1D4A),
                              borderRadius: BorderRadius.circular(14),
                            ),
                            child: Text(
                              auth.error!,
                              style: const TextStyle(color: Colors.white),
                            ),
                          ),
                          const SizedBox(height: 16),
                        ],
                        if (showApple) ...[
                          _SocialButton(
                            label: 'Apple ile devam et',
                            icon: const Icon(Icons.apple, size: 27, color: Colors.black),
                            onTap: _apple,
                          ),
                          const SizedBox(height: 12),
                        ],
                        _SocialButton(
                          label: 'Google ile devam et',
                          icon: Image.asset('assets/images/google.png', width: 21),
                          onTap: _google,
                        ),
                        const SizedBox(height: 12),
                        AnimatedSize(
                          duration: PremiumDurations.normal,
                          alignment: Alignment.topCenter,
                          child: _showEmail
                              ? Padding(
                                  padding: const EdgeInsets.only(top: 8),
                                  child: EmailSignInForm(accepted: _accepted),
                                )
                              : SizedBox(
                                  width: double.infinity,
                                  height: 54,
                                  child: OutlinedButton(
                                    style: OutlinedButton.styleFrom(
                                      foregroundColor: Colors.white,
                                      side: const BorderSide(
                                        color: PremiumColors.primaryPurple,
                                      ),
                                      shape: const StadiumBorder(),
                                      textStyle: _buttonText,
                                    ),
                                    onPressed: () =>
                                        setState(() => _showEmail = true),
                                    child: const Text('E-posta ile devam et'),
                                  ),
                                ),
                        ),
                        const SizedBox(height: 18),
                        _consent(),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _consent() {
    const link = TextStyle(
      color: Colors.white,
      decoration: TextDecoration.underline,
    );
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Checkbox(
          value: _accepted,
          activeColor: PremiumColors.premiumGold,
          checkColor: PremiumColors.backgroundDark,
          onChanged: (v) => setState(() => _accepted = v ?? false),
        ),
        Expanded(
          child: Padding(
            padding: const EdgeInsets.only(top: 12),
            child: Text.rich(
              TextSpan(
                style: const TextStyle(
                  color: PremiumColors.textSecondary,
                  fontSize: 14,
                  height: 1.4,
                ),
                children: [
                  TextSpan(
                    text: 'KVKK aydınlatma metnini',
                    style: link,
                    recognizer: TapGestureRecognizer()
                      ..onTap = () => context.pushNamed(RouteNames.privacyPolicy),
                  ),
                  const TextSpan(text: ' okudum, '),
                  TextSpan(
                    text: 'kullanım koşullarını',
                    style: link,
                    recognizer: TapGestureRecognizer()
                      ..onTap = () => context.pushNamed(RouteNames.termsOfService),
                  ),
                  const TextSpan(text: ' kabul ediyorum.'),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }
}

const _buttonText = TextStyle(
  fontFamily: 'Figtree',
  fontSize: 17,
  fontWeight: FontWeight.w600,
);

class _SocialButton extends StatelessWidget {
  final String label;
  final Widget icon;
  final VoidCallback onTap;

  const _SocialButton({
    required this.label,
    required this.icon,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 54,
      child: FilledButton.icon(
        style: FilledButton.styleFrom(
          backgroundColor: Colors.white,
          foregroundColor: Colors.black,
          shape: const StadiumBorder(),
          textStyle: _buttonText,
        ),
        onPressed: onTap,
        icon: icon,
        label: Text(label),
      ),
    );
  }
}
