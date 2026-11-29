import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:futlike/data/models/atleta.dart';
import 'package:futlike/data/repositories/atleta_repository.dart';
import 'package:futlike/ui/buscar/view_models/buscar_view_model.dart';

import '../../../../testing/fakes/fake_atleta_repository.dart';

// Os testes usam `testWidgets` porque ele controla o relógio: `tester.pump`
// avança o tempo de espera da digitação sem esperar de verdade.
void main() {
  late FakeAtletaRepository repositorio;
  late ProviderContainer container;

  Future<BuscarViewModel> abrir() async {
    repositorio = FakeAtletaRepository();
    container = ProviderContainer(
      overrides: [atletaRepositoryProvider.overrideWithValue(repositorio)],
    );
    addTearDown(container.dispose);
    container.listen(buscarViewModelProvider, (_, _) {});
    await container.read(buscarViewModelProvider.future);
    return container.read(buscarViewModelProvider.notifier);
  }

  EstadoBusca estado() => container.read(buscarViewModelProvider).requireValue;

  testWidgets('digitar rápido faz uma busca só, com o texto final', (
    tester,
  ) async {
    final viewModel = await abrir();

    viewModel.digitar('l');
    await tester.pump(const Duration(milliseconds: 100));
    viewModel.digitar('lu');
    await tester.pump(const Duration(milliseconds: 100));
    viewModel.digitar('lucas');
    await tester.pump(BuscarViewModel.esperaDigitacao);

    expect(repositorio.buscas, ['lucas']);
    expect(estado().resultados!.map((a) => a.nome), ['Lucas']);
  });

  testWidgets('busca sem resultado deixa a lista vazia, não nula', (
    tester,
  ) async {
    final viewModel = await abrir();

    viewModel.digitar('ninguém');
    await tester.pump(BuscarViewModel.esperaDigitacao);

    expect(estado().emBusca, isTrue);
    expect(estado().resultados, isEmpty);
  });

  testWidgets('apagar o texto volta para as seções do clube e vistos', (
    tester,
  ) async {
    final viewModel = await abrir();
    viewModel.digitar('lucas');
    await tester.pump(BuscarViewModel.esperaDigitacao);

    viewModel.digitar('');
    await tester.pump(BuscarViewModel.esperaDigitacao);

    expect(estado().emBusca, isFalse);
    expect(estado().resultados, isNull);
  });

  testWidgets('filtro de posição busca na hora, com a categoria do atleta', (
    tester,
  ) async {
    final viewModel = await abrir();

    viewModel.filtrarPosicao(Posicao.zagueiro);
    await tester.pump();

    expect(repositorio.buscas, ['']);
    expect(estado().resultados, isNotEmpty);
    expect(
      estado().resultados!.every(
        (a) => a.posicao == Posicao.zagueiro && a.categoria == 'Sub-10',
      ),
      isTrue,
    );
  });
}
