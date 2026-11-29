import 'package:flutter_test/flutter_test.dart';
import 'package:futlike/routing/router.dart';
import 'package:futlike/routing/routes.dart';

void main() {
  final caminhos = [
    Routes.inicio,
    Routes.boasVindas,
    Routes.onboarding,
    Routes.login,
    Routes.galeria,
    Routes.buscar,
    Routes.distribuirPontos,
    Routes.registrarSono,
  ];

  for (final caminho in caminhos) {
    test('o caminho $caminho está registrado no router', () {
      final router = criarRouter();
      addTearDown(router.dispose);

      final resultado = router.configuration.findMatch(Uri.parse(caminho));

      expect(resultado.isError, isFalse);
      expect(resultado.uri.path, caminho);
    });
  }
}
