/// Caminhos de todas as telas do app.
///
/// Navegue sempre com estas constantes (`context.go(Routes.inicio)`), nunca
/// com o texto do caminho. Cada caminho precisa estar registrado em
/// `router.dart`; o teste `test/routing/router_test.dart` confere isso.
abstract final class Routes {
  // Rota inicial, enquanto as telas estão sendo prototipadas no Figma.
  static const inicio = '/';
}
