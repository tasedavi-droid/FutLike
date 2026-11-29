import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:futlike/data/models/atributo.dart';
import 'package:futlike/data/repositories/atleta_repository.dart';
import 'package:futlike/ui/perfil/view_models/distribuir_pontos_view_model.dart';

import '../../../../testing/fakes/fake_atleta_repository.dart';

void main() {
  late FakeAtletaRepository repositorio;
  late ProviderContainer container;

  Future<DistribuirPontosViewModel> abrir({int livres = 2}) async {
    repositorio = FakeAtletaRepository(livres: livres);
    container = ProviderContainer(
      overrides: [atletaRepositoryProvider.overrideWithValue(repositorio)],
    );
    addTearDown(container.dispose);
    container.listen(distribuirPontosViewModelProvider, (_, _) {});
    await container.read(distribuirPontosViewModelProvider.future);
    return container.read(distribuirPontosViewModelProvider.notifier);
  }

  EstadoDistribuicao estado() =>
      container.read(distribuirPontosViewModelProvider).requireValue;

  test('não coloca mais pontos do que há no banco', () async {
    final viewModel = await abrir(livres: 2);

    viewModel
      ..colocar(Atributo.passe)
      ..colocar(Atributo.passe)
      ..colocar(Atributo.marcacao);

    expect(estado().ganhos, {Atributo.passe: 2});
    expect(estado().restantes, 0);
    expect(estado().podeColocar(), isFalse);
  });

  test('tirar não mexe em pontos que já estavam confirmados', () async {
    final viewModel = await abrir();

    viewModel.tirar(Atributo.passe);

    expect(estado().ganhos, isEmpty);
    expect(estado().restantes, 2);
  });

  test('confirmar envia só os pontos escolhidos nesta sessão', () async {
    final viewModel = await abrir(livres: 5);
    viewModel
      ..colocar(Atributo.marcacao)
      ..colocar(Atributo.passe)
      ..colocar(Atributo.passe)
      ..tirar(Atributo.passe);

    await viewModel.confirmar();

    expect(repositorio.distribuicoes, [
      {Atributo.marcacao: 1, Atributo.passe: 1},
    ]);
    expect(estado().concluido, isTrue);
    expect(estado().ganhos, isEmpty);
  });

  test('quando o envio falha, as escolhas continuam e aparece erro', () async {
    final viewModel = await abrir();
    viewModel.colocar(Atributo.visao);
    repositorio.falhar = true;

    await viewModel.confirmar();

    expect(estado().ganhos, {Atributo.visao: 1});
    expect(estado().erro, isNotNull);
    expect(estado().concluido, isFalse);
  });
}
