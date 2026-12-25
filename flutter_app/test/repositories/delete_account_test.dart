import 'package:fal_astro/core/errors/failures.dart';
import 'package:fal_astro/data/repositories/auth_repository.dart';
import 'package:fal_astro/presentation/providers/auth_provider.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:supabase_flutter/supabase_flutter.dart' hide AuthState;

class _Client extends Mock implements SupabaseClient {}

class _Auth extends Mock implements GoTrueClient {}

class _Functions extends Mock implements FunctionsClient {}

class _User extends Mock implements User {}

void main() {
  late _Auth auth;
  late _Functions functions;
  late AuthRepository repository;

  setUp(() {
    final client = _Client();
    auth = _Auth();
    functions = _Functions();
    when(() => client.auth).thenReturn(auth);
    when(() => client.functions).thenReturn(functions);
    when(() => auth.currentUser).thenReturn(_User());
    when(() => auth.onAuthStateChange).thenAnswer((_) => const Stream.empty());
    when(() => auth.signOut(scope: SignOutScope.local))
        .thenAnswer((_) async {});
    repository = AuthRepository(client);
  });

  test('sunucu silince oturum kapanır', () async {
    when(() => functions.invoke('delete-account'))
        .thenAnswer((_) async => FunctionResponse(data: null, status: 200));
    final notifier = AuthNotifier(repository);

    expect(await notifier.deleteAccount(), isNull);
    expect(notifier.state.isAuthenticated, isFalse);
    verify(() => auth.signOut(scope: SignOutScope.local)).called(1);
  });

  test('sunucu silemezse oturum açık kalır ve hata söylenir', () async {
    when(() => functions.invoke('delete-account'))
        .thenThrow(const FunctionException(status: 500));
    final notifier = AuthNotifier(repository);

    expect(await notifier.deleteAccount(), contains('silinemedi'));
    expect(notifier.state.isAuthenticated, isTrue);
    verifyNever(() => auth.signOut(scope: SignOutScope.local));
    await expectLater(repository.deleteAccount(), throwsA(isA<AuthFailure>()));
  });
}
