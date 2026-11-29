import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:futlike/ui/core/shared/widgets/widgets.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  for (final icone in FutLikeIcone.values) {
    test(
      'o ícone ${icone.name} aponta para um SVG que existe no bundle',
      () async {
        final dados = await rootBundle.load(icone.caminho);

        expect(dados.lengthInBytes, greaterThan(0));
      },
    );
  }

  test('o logo escuro existe no bundle', () async {
    final dados = await rootBundle.load(LogoFutLike.caminho);

    expect(dados.lengthInBytes, greaterThan(0));
  });
}
