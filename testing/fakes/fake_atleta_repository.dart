import 'package:futlike/data/models/atleta.dart';
import 'package:futlike/data/models/atributo.dart';
import 'package:futlike/data/models/clube.dart';
import 'package:futlike/data/repositories/atleta_repository.dart';
import 'package:futlike/data/repositories/memoria/dados_exemplo.dart';

/// [AtletaRepository] falso para testes: dados configuráveis, registro das
/// chamadas e falha sob demanda.
class FakeAtletaRepository implements AtletaRepository {
  FakeAtletaRepository({
    this.atual = DadosExemplo.pietro,
    List<Atleta>? atletas,
    Map<Atributo, int>? atributos,
    this.livres = 5,
    this.falhar = false,
  }) : atletas = atletas ?? DadosExemplo.atletas,
       atributosAtuais = atributos ?? Map.of(DadosExemplo.atributosPietro);

  Atleta atual;
  List<Atleta> atletas;
  Map<Atributo, int> atributosAtuais;
  int livres;

  /// Quando verdadeiro, toda chamada lança exceção.
  bool falhar;

  /// Ganhos recebidos em cada chamada de [distribuirPontos].
  final distribuicoes = <Map<Atributo, int>>[];

  /// Termos recebidos em cada chamada de [buscar].
  final buscas = <String>[];

  void _talvezFalhar() {
    if (falhar) throw Exception('falha simulada');
  }

  @override
  Future<Atleta> atletaAtual() async {
    _talvezFalhar();
    return atual;
  }

  @override
  Future<Map<Atributo, int>> atributos(String atletaId) async {
    _talvezFalhar();
    return Map.of(atributosAtuais);
  }

  @override
  Future<int> pontosLivres(String atletaId) async {
    _talvezFalhar();
    return livres;
  }

  @override
  Future<void> distribuirPontos(
    String atletaId,
    Map<Atributo, int> ganhos,
  ) async {
    _talvezFalhar();
    distribuicoes.add(Map.of(ganhos));
  }

  @override
  Future<List<Atleta>> buscar({
    String termo = '',
    Posicao? posicao,
    String? categoria,
    String? clubeId,
  }) async {
    _talvezFalhar();
    buscas.add(termo);
    return atletas
        .where(
          (a) =>
              a.nomeCompleto.toLowerCase().contains(termo.toLowerCase()) &&
              (posicao == null || a.posicao == posicao) &&
              (categoria == null || a.categoria == categoria) &&
              (clubeId == null || a.clube?.id == clubeId),
        )
        .toList();
  }

  @override
  Future<List<Clube>> clubes() async {
    _talvezFalhar();
    return [for (final atleta in atletas) ?atleta.clube];
  }

  @override
  Future<List<Atleta>> doMesmoClube(String atletaId) async {
    _talvezFalhar();
    return atletas.where((a) => a.clube?.id == atual.clube?.id).toList();
  }

  @override
  Future<List<Atleta>> vistosRecentemente(String atletaId) async {
    _talvezFalhar();
    return const [];
  }
}
