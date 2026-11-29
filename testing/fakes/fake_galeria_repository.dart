import 'package:futlike/data/models/item_galeria.dart';
import 'package:futlike/data/repositories/galeria_repository.dart';

/// [GaleriaRepository] falso para testes.
class FakeGaleriaRepository implements GaleriaRepository {
  FakeGaleriaRepository({List<ItemGaleria>? itens, this.falhar = false})
    : itens = List.of(itens ?? const []);

  List<ItemGaleria> itens;

  /// Quando verdadeiro, toda chamada lança exceção.
  bool falhar;

  /// Atletas cujas galerias foram pedidas.
  final atletasConsultados = <String>[];

  void _talvezFalhar() {
    if (falhar) throw Exception('falha simulada');
  }

  @override
  Future<List<ItemGaleria>> itensDoAtleta(String atletaId) async {
    _talvezFalhar();
    atletasConsultados.add(atletaId);
    return itens.where((i) => i.atletaId == atletaId).toList();
  }

  @override
  Future<void> alterarVisibilidade(
    String itemId, {
    required bool publico,
  }) async {
    _talvezFalhar();
    itens = [
      for (final i in itens) i.id == itemId ? i.copyWith(publico: publico) : i,
    ];
  }

  @override
  Future<void> excluir(String itemId) async {
    _talvezFalhar();
    itens = itens.where((i) => i.id != itemId).toList();
  }
}
