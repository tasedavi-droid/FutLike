import '../../../utils/datas.dart';
import '../../models/registros.dart';
import '../registro_repository.dart';

/// [RegistroRepository] em memória.
class RegistroRepositoryMemoria implements RegistroRepository {
  RegistroRepositoryMemoria({this.meta = const Duration(hours: 9)});

  /// Meta de sono por noite (o Figma mostra 9h).
  final Duration meta;

  final _treinos = <RegistroTreino>[];
  final _sonos = <RegistroSono>[];
  final _alimentacoes = <RegistroAlimentacao>[];

  @override
  Future<void> salvarTreino(RegistroTreino registro) async =>
      _treinos.add(registro);

  @override
  Future<void> salvarSono(RegistroSono registro) async => _sonos.add(registro);

  @override
  Future<void> salvarAlimentacao(RegistroAlimentacao registro) async =>
      _alimentacoes.add(registro);

  @override
  Future<Duration> metaSono(String atletaId) async => meta;

  @override
  Future<int> pontosDoDia(String atletaId, DateTime dia) async {
    var soma = 0;
    for (final t in _treinos) {
      if (t.atletaId == atletaId && mesmoDia(t.data, dia)) soma += t.pontos;
    }
    for (final s in _sonos) {
      if (s.atletaId == atletaId && mesmoDia(s.acordouAs, dia)) {
        soma += s.pontos;
      }
    }
    for (final a in _alimentacoes) {
      if (a.atletaId == atletaId && mesmoDia(a.data, dia)) soma += a.pontos;
    }
    return soma;
  }

  @override
  Future<List<PontosDia>> pontosDaSemana(String atletaId, DateTime dia) async {
    final segunda = inicioDaSemana(dia);
    return [
      for (var i = 0; i < DateTime.daysPerWeek; i++)
        PontosDia(
          dia: DateTime(segunda.year, segunda.month, segunda.day + i),
          pontos: await pontosDoDia(
            atletaId,
            DateTime(segunda.year, segunda.month, segunda.day + i),
          ),
        ),
    ];
  }
}
