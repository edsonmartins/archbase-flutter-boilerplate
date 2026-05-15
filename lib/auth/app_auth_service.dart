import 'package:archbase_flutter/archbase_flutter.dart';

/// AuthService do app — STUB com login mockado para o boilerplate
/// rodar de cara. Substitua `performLogin` e `performRefresh` pelas
/// chamadas reais ao seu backend.
///
/// Credenciais válidas no stub: qualquer email + senha "123456".
class AppAuthService extends ArchbaseAuthService<SimpleArchbaseUser> {
  AppAuthService({required super.apiClient, required super.tokens})
      : super(userFromJson: SimpleArchbaseUser.fromJson);

  @override
  Future<ArchbaseLoginResult<SimpleArchbaseUser>> performLogin(
    Map<String, dynamic> credentials,
  ) async {
    // ----- STUB — REMOVER quando integrar com backend real -----
    await Future<void>.delayed(const Duration(milliseconds: 500));
    final username = credentials['username'] as String? ?? '';
    final password = credentials['password'] as String? ?? '';
    if (password != '123456') {
      throw AuthException('Credenciais inválidas');
    }
    return ArchbaseLoginResult(
      user: SimpleArchbaseUser(
        id: 'stub-user',
        email: username,
        displayName: username.split('@').first,
      ),
      tokens: ArchbaseTokenSet(
        accessToken: 'stub-access-token',
        refreshToken: 'stub-refresh-token',
        expiresAt: DateTime.now().add(const Duration(hours: 1)),
      ),
    );
    // ------------------------------------------------------------

    // ----- IMPLEMENTAÇÃO REAL — exemplo -----
    //
    // final response = await apiClient.postJson<Map<String, dynamic>>(
    //   '/auth/login',
    //   credentials,
    //   (json) => json,
    // );
    // final data = response.orThrow();
    // return ArchbaseLoginResult(
    //   user: SimpleArchbaseUser(
    //     id: data['userId'] as String,
    //     email: data['email'] as String?,
    //     displayName: data['name'] as String,
    //   ),
    //   tokens: ArchbaseTokenSet(
    //     accessToken: data['accessToken'] as String,
    //     refreshToken: data['refreshToken'] as String?,
    //   ),
    // );
  }

  @override
  Future<ArchbaseTokenSet> performRefresh(String refreshToken) async {
    // STUB — sempre devolve um novo token.
    await Future<void>.delayed(const Duration(milliseconds: 200));
    return ArchbaseTokenSet(
      accessToken: 'stub-access-token-refreshed',
      refreshToken: 'stub-refresh-token-refreshed',
      expiresAt: DateTime.now().add(const Duration(hours: 1)),
    );
  }
}
