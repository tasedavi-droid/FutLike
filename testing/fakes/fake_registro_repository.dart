import 'package:futlike/data/models/registros.dart';
import 'package:futlike/data/repositories/registro_repository.dart';

/// [RegistroRepository] falso para testes: guarda o que foi salvo e falha
/// sob demanda.
class FakeRegistroRepository implements RegistroRepository {
  FakeRegistroRepository({
    this.meta = const Duration(hours: 9),
    this.falharAoSalvar = false,
  });

  Duration meta;

  /// Quando verdadeiro, os métodos de salvar lançam exceção.
  bool falharAoSalvar;

  final sonosSalvos = <RegistroSono>[];
  final treinosSalvos = <RegistroTreino>[];
  final alimentacoesSalvas = <RegistroAlimentacao>[];

  void _talvezFalhar() {
    if (falharAoSalvar) throw Exception('falha simulada');
  }

  @override
  Future<void> salvarSono(RegistroSono registro) async {
    _talvezFalhar();
    sonosSalvos.add(registro);
  }

  @override
  Future<void> salvarTreino(RegistroTreino registro) async {
    _talvezFalhar();
    treinosSalvos.add(registro);
  }

  @override
  Future<void> salvarAlimentacao(RegistroAlimentacao registro) async {
    _talvezFalhar();
    alimentacoesSalvas.add(registro);
  }

  @override
  Future<Duration> metaSono(String atletaId) async => meta;

  @override
  Future<int> pontosDoDia(String atletaId, DateTime dia) async => 0;

  @override
  Future<List<PontosDia>> pontosDaSemana(String atletaId, DateTime dia) async =>
      const [];
}
