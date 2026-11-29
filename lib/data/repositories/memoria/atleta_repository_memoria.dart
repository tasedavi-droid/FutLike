import '../../models/atleta.dart';
import '../../models/atributo.dart';
import '../../models/clube.dart';
import '../atleta_repository.dart';
import 'dados_exemplo.dart';

/// [AtletaRepository] em memória, com os atletas de [DadosExemplo].
class AtletaRepositoryMemoria implements AtletaRepository {
  AtletaRepositoryMemoria({
    Atleta atual = DadosExemplo.pietro,
    List<Atleta> atletas = DadosExemplo.atletas,
    Map<Atributo, int> atributos = DadosExemplo.atributosPietro,
    int pontosLivres = DadosExemplo.pontosLivresPietro,
    List<String> vistos = DadosExemplo.vistosPorPietro,
  }) : _atual = atual,
       _atletas = atletas,
       _atributos = Map.of(atributos),
       _pontosLivres = pontosLivres,
       _vistos = vistos;

  final Atleta _atual;
  final List<Atleta> _atletas;
  final Map<Atributo, int> _atributos;
  int _pontosLivres;
  final List<String> _vistos;

  @override
  Future<Atleta> atletaAtual() async => _atual;

  @override
  Future<Map<Atributo, int>> atributos(String atletaId) async =>
      Map.unmodifiable(_atributos);

  @override
  Future<int> pontosLivres(String atletaId) async => _pontosLivres;

  @override
  Future<void> distribuirPontos(
    String atletaId,
    Map<Atributo, int> ganhos,
  ) async {
    final total = ganhos.values.fold(0, (soma, ganho) => soma + ganho);
    if (total > _pontosLivres || ganhos.values.any((g) => g < 0)) {
      throw StateError('Pontos distribuídos passam dos pontos livres.');
    }
    ganhos.forEach((atributo, ganho) {
      _atributos[atributo] = (_atributos[atributo] ?? 0) + ganho;
    });
    _pontosLivres -= total;
  }

  @override
  Future<List<Atleta>> buscar({
    String termo = '',
    Posicao? posicao,
    String? categoria,
    String? clubeId,
  }) async {
    final busca = _semAcento(termo.trim().toLowerCase());
    return _atletas.where((atleta) {
      if (atleta.id == _atual.id) return false;
      if (posicao != null && atleta.posicao != posicao) return false;
      if (categoria != null && atleta.categoria != categoria) return false;
      if (clubeId != null && atleta.clube?.id != clubeId) return false;
      if (busca.isEmpty) return true;
      final nome = _semAcento(atleta.nomeCompleto.toLowerCase());
      final clube = _semAcento(atleta.clube?.nome.toLowerCase() ?? '');
      return nome.contains(busca) || clube.contains(busca);
    }).toList();
  }

  @override
  Future<List<Clube>> clubes() async {
    final porId = <String, Clube>{
      for (final clube in _atletas.map((a) => a.clube).nonNulls)
        clube.id: clube,
    };
    return porId.values.toList();
  }

  @override
  Future<List<Atleta>> doMesmoClube(String atletaId) async {
    final clubeId = _atual.clube?.id;
    if (clubeId == null) return const [];
    return _atletas
        .where((a) => a.id != atletaId && a.clube?.id == clubeId)
        .toList();
  }

  @override
  Future<List<Atleta>> vistosRecentemente(String atletaId) async => [
    for (final id in _vistos) ..._atletas.where((a) => a.id == id),
  ];

  static String _semAcento(String texto) {
    const de = 'áàâãäéèêëíìîïóòôõöúùûüç';
    const para = 'aaaaaeeeeiiiiooooouuuuc';
    final saida = StringBuffer();
    for (final letra in texto.split('')) {
      final i = de.indexOf(letra);
      saida.write(i < 0 ? letra : para[i]);
    }
    return saida.toString();
  }
}
