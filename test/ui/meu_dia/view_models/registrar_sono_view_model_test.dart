import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:futlike/data/repositories/atleta_repository.dart';
import 'package:futlike/data/repositories/registro_repository.dart';
import 'package:futlike/ui/meu_dia/view_models/registrar_sono_view_model.dart';
import 'package:futlike/utils/agora.dart';

import '../../../../testing/fakes/fake_atleta_repository.dart';
import '../../../../testing/fakes/fake_registro_repository.dart';

void main() {
  // Domingo, 8 de novembro de 2026, 9h da manhã.
  final agora = DateTime(2026, 11, 8, 9);

  late FakeRegistroRepository registros;
  late ProviderContainer container;

  Future<RegistrarSonoViewModel> abrir() async {
    registros = FakeRegistroRepository();
    container = ProviderContainer(
      overrides: [
        atletaRepositoryProvider.overrideWithValue(FakeAtletaRepository()),
        registroRepositoryProvider.overrideWithValue(registros),
        agoraProvider.overrideWithValue(() => agora),
      ],
    );
    addTearDown(container.dispose);
    container.listen(registrarSonoViewModelProvider, (_, _) {});
    await container.read(registrarSonoViewModelProvider.future);
    return container.read(registrarSonoViewModelProvider.notifier);
  }

  EstadoSono estado() =>
      container.read(registrarSonoViewModelProvider).requireValue;

  test('22:00 até 6:00 atravessa a meia-noite e soma 8 horas', () async {
    await abrir();

    expect(estado().dormiuAs, DateTime(2026, 11, 7, 22));
    expect(estado().acordouAs, DateTime(2026, 11, 8, 6));
    expect(estado().duracao, const Duration(hours: 8));
    expect(estado().faltouParaMeta, const Duration(hours: 1));
  });

  test('dormir depois da meia-noite conta no mesmo dia', () async {
    final viewModel = await abrir();

    viewModel
      ..escolherDormiu(const Horario(0, 30))
      ..escolherAcordou(const Horario(7, 0));

    expect(estado().dormiuAs, DateTime(2026, 11, 8, 0, 30));
    expect(estado().duracao, const Duration(hours: 6, minutes: 30));
  });

  test('não aceita uma noite que termina no futuro', () async {
    final viewModel = await abrir();

    viewModel.escolherNoite(DateTime(2026, 11, 9));

    expect(estado().diaQueAcordou, DateTime(2026, 11, 8));
  });

  test('salvar envia os horários da noite e os pontos estimados', () async {
    final viewModel = await abrir();

    await viewModel.salvar();

    final salvo = registros.sonosSalvos.single;
    expect(salvo.dormiuAs, DateTime(2026, 11, 7, 22));
    expect(salvo.acordouAs, DateTime(2026, 11, 8, 6));
    expect(salvo.pontos, estado().pontosEstimados);
    expect(estado().salvo, isTrue);
  });

  test('quando salvar falha, os campos continuam e aparece erro', () async {
    final viewModel = await abrir();
    viewModel.escolherAcordou(const Horario(7, 15));
    registros.falharAoSalvar = true;

    await viewModel.salvar();

    expect(estado().erro, isNotNull);
    expect(estado().salvo, isFalse);
    expect(estado().acordou, const Horario(7, 15));
  });
}
