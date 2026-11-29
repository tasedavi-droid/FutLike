/// Caminhos de todas as telas do app.
///
/// Navegue sempre com estas constantes (`context.go(Routes.boasVindas)`),
/// nunca com o texto do caminho. Cada caminho precisa estar registrado em
/// `router.dart`; o teste `test/routing/router_test.dart` confere isso.
abstract final class Routes {
  /// Raiz: redireciona para a primeira tela.
  static const inicio = '/';

  // Entrada.
  static const boasVindas = '/boas-vindas';
  static const onboarding = '/onboarding';
  static const login = '/login';

  // Abas.
  static const galeria = '/galeria';
  static const buscar = '/buscar';

  // Telas fora das abas.
  static const distribuirPontos = '/distribuir-pontos';
  static const registrarSono = '/registrar/sono';
}
