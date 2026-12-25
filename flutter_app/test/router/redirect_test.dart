import 'package:fal_astro/core/errors/failures.dart';
import 'package:fal_astro/data/models/birth_profile.dart';
import 'package:fal_astro/data/models/user_profile.dart';
import 'package:fal_astro/data/repositories/auth_repository.dart';
import 'package:fal_astro/presentation/providers/auth_provider.dart';
import 'package:fal_astro/presentation/providers/profile_provider.dart';
import 'package:fal_astro/presentation/router/app_router.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

class _Repo extends Mock implements AuthRepository {}

class _User extends Fake implements UserProfile {
  _User(this.isAdmin);
  @override
  final bool isAdmin;
}

class _Birth extends Fake implements BirthProfile {}

void main() {
  const signedIn = AuthState(status: AuthStatus.authenticated);
  const signedOut = AuthState(status: AuthStatus.unauthenticated);

  String? go(String path, AuthState auth, ProfileState profile) =>
      resolveRedirect(path: path, auth: auth, profile: profile);

  test('hatalı şifre giriş ekranında kalır ve sade mesaj gösterir', () async {
    final repo = _Repo();
    when(() => repo.currentUser).thenReturn(null);
    when(() => repo.authStateChanges).thenAnswer((_) => const Stream.empty());
    when(() => repo.signInWithEmail(
          email: any(named: 'email'),
          password: any(named: 'password'),
        )).thenThrow(const AuthFailure('E-posta veya şifre hatalı'));

    final notifier = AuthNotifier(repo);
    await notifier.signInWithEmail('a@b.co', 'yanlis1');

    expect(notifier.state.error, 'E-posta veya şifre hatalı');
    expect(go('/auth', notifier.state, const ProfileState()), isNull);
  });

  test('Failure ekrana sınıf adı basmaz', () {
    expect(const AuthFailure('Mesaj').toString(), 'Mesaj');
  });

  test('admin girişten sonra panele gider, uygulamayı da gezebilir', () {
    final admin = ProfileState(profile: _User(true), isLoaded: true);
    expect(go('/auth', signedIn, admin), '/admin');
    expect(go('/admin', signedIn, admin), isNull);
    expect(go('/home', signedIn, admin), isNull);
  });

  test('normal kullanıcı panele giremez', () {
    final user = ProfileState(
      profile: _User(false),
      birthProfile: _Birth(),
      isLoaded: true,
    );
    expect(go('/admin', signedIn, user), '/home');
    expect(go('/auth', signedIn, user), '/home');
  });

  test('profil gelene kadar bekler, yeni kullanıcı tanışmaya gider', () {
    expect(go('/auth', signedIn, const ProfileState(isLoading: true)), isNull);
    expect(
      go('/home', signedIn, const ProfileState(isLoaded: true)),
      '/onboarding',
    );
    expect(go('/home', signedOut, const ProfileState()), '/auth');
  });
}
