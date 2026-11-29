import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:futlike/data/repositories/memoria/dados_exemplo.dart';
import 'package:futlike/ui/entrada/screens/boas_vindas_screen.dart';
import 'package:futlike/ui/galeria/widgets/galeria_vazia.dart';
import 'package:futlike/ui/meu_dia/screens/registrar_sono_screen.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  final imagens = [
    BoasVindasScreen.fundoEstadio,
    BoasVindasScreen.faixasNeon,
    GaleriaVazia.ilustracao,
    RegistrarSonoScreen.iconeHabito,
    for (final item in DadosExemplo.galeriaPietro) item.imagem,
  ];

  for (final caminho in imagens) {
    test('a imagem $caminho existe no bundle', () async {
      final dados = await rootBundle.load(caminho);

      expect(dados.lengthInBytes, greaterThan(0));
    });
  }
}
