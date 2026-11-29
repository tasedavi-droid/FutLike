import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:futlike/data/models/item_galeria.dart';
import 'package:futlike/data/repositories/atleta_repository.dart';
import 'package:futlike/data/repositories/galeria_repository.dart';
import 'package:futlike/data/repositories/memoria/dados_exemplo.dart';
import 'package:futlike/ui/galeria/view_models/galeria_view_model.dart';

import '../../../../testing/fakes/fake_atleta_repository.dart';
import '../../../../testing/fakes/fake_galeria_repository.dart';

void main() {
  final pietro = DadosExemplo.pietro.id;

  ItemGaleria item(String id, {required String atletaId, bool publico = true}) {
    return ItemGaleria(
      id: id,
      atletaId: atletaId,
      tipo: TipoMidia.foto,
      titulo: id,
      enviadoEm: DateTime(2026, 11, 8),
      publico: publico,
      imagem: 'x.jpg',
    );
  }

  late FakeGaleriaRepository galeria;
  late ProviderContainer container;

  Future<GaleriaViewModel> abrir(List<ItemGaleria> itens) async {
    galeria = FakeGaleriaRepository(itens: itens);
    container = ProviderContainer(
      overrides: [
        atletaRepositoryProvider.overrideWithValue(FakeAtletaRepository()),
        galeriaRepositoryProvider.overrideWithValue(galeria),
      ],
    );
    addTearDown(container.dispose);
    container.listen(galeriaViewModelProvider, (_, _) {});
    await container.read(galeriaViewModelProvider.future);
    return container.read(galeriaViewModelProvider.notifier);
  }

  EstadoGaleria estado() =>
      container.read(galeriaViewModelProvider).requireValue;

  test('mostra só a galeria do atleta logado', () async {
    await abrir([
      item('meu', atletaId: pietro),
      item('de-outro', atletaId: 'lucas-andrade'),
    ]);

    expect(galeria.atletasConsultados, [pietro]);
    expect(estado().itens.map((i) => i.id), ['meu']);
  });

  test('filtro Privados mostra só os itens privados', () async {
    final viewModel = await abrir([
      item('publico', atletaId: pietro),
      item('privado', atletaId: pietro, publico: false),
    ]);

    viewModel.filtrar(FiltroGaleria.privados);

    expect(estado().visiveis.map((i) => i.id), ['privado']);
    expect(estado().publicos, 1);
    expect(estado().privados, 1);
  });

  test('alterar a visibilidade recarrega o item com o novo valor', () async {
    final viewModel = await abrir([
      item('cones', atletaId: pietro, publico: false),
    ]);

    await viewModel.alterarVisibilidade('cones', publico: true);

    expect(estado().itens.single.publico, isTrue);
  });

  test('galeria sem itens fica no estado vazio', () async {
    await abrir([item('de-outro', atletaId: 'lucas-andrade')]);

    expect(estado().vazia, isTrue);
  });
}
