import '../../models/item_galeria.dart';
import '../galeria_repository.dart';
import 'dados_exemplo.dart';

/// [GaleriaRepository] em memória, com a galeria de exemplo do Figma.
class GaleriaRepositoryMemoria implements GaleriaRepository {
  GaleriaRepositoryMemoria({List<ItemGaleria>? itens})
    : _itens = List.of(itens ?? DadosExemplo.galeriaPietro);

  final List<ItemGaleria> _itens;

  @override
  Future<List<ItemGaleria>> itensDoAtleta(String atletaId) async {
    final doAtleta = _itens.where((i) => i.atletaId == atletaId).toList()
      ..sort((a, b) => b.enviadoEm.compareTo(a.enviadoEm));
    return doAtleta;
  }

  @override
  Future<void> alterarVisibilidade(
    String itemId, {
    required bool publico,
  }) async {
    final i = _itens.indexWhere((item) => item.id == itemId);
    if (i < 0) throw StateError('Item $itemId não existe.');
    _itens[i] = _itens[i].copyWith(publico: publico);
  }

  @override
  Future<void> excluir(String itemId) async =>
      _itens.removeWhere((item) => item.id == itemId);
}
