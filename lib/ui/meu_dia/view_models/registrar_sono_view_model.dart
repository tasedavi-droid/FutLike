import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../data/models/registros.dart';
import '../../../data/models/regras_pontos.dart';
import '../../../data/repositories/atleta_repository.dart';
import '../../../data/repositories/registro_repository.dart';
import '../../../utils/agora.dart';
import '../../../utils/datas.dart';

/// Hora do dia, sem data (o ViewModel não usa o `TimeOfDay` do Flutter).
class Horario {
  const Horario(this.hora, this.minuto);

  final int hora;
  final int minuto;

  int get emMinutos => hora * 60 + minuto;

  @override
  bool operator ==(Object other) =>
      other is Horario && other.hora == hora && other.minuto == minuto;

  @override
  int get hashCode => Object.hash(hora, minuto);
}

/// Estado da tela "Registrar sono".
class EstadoSono {
  const EstadoSono({
    required this.atletaId,
    required this.diaQueAcordou,
    required this.dormiu,
    required this.acordou,
    required this.meta,
    this.salvando = false,
    this.erro,
    this.salvo = false,
  });

  final String atletaId;

  /// Dia em que o atleta acordou; a noite é a que termina nesse dia.
  final DateTime diaQueAcordou;
  final Horario dormiu;
  final Horario acordou;
  final Duration meta;
  final bool salvando;
  final String? erro;
  final bool salvo;

  DateTime get acordouAs => DateTime(
    diaQueAcordou.year,
    diaQueAcordou.month,
    diaQueAcordou.day,
    acordou.hora,
    acordou.minuto,
  );

  /// Dormir num horário igual ou depois do de acordar quer dizer que foi
  /// na véspera (22:00 → 6:00 atravessa a meia-noite).
  DateTime get dormiuAs {
    final vespera = dormiu.emMinutos >= acordou.emMinutos;
    return DateTime(
      diaQueAcordou.year,
      diaQueAcordou.month,
      diaQueAcordou.day - (vespera ? 1 : 0),
      dormiu.hora,
      dormiu.minuto,
    );
  }

  Duration get duracao => acordouAs.difference(dormiuAs);

  /// Quanto faltou para a meta; zero quando bateu a meta.
  Duration get faltouParaMeta =>
      duracao >= meta ? Duration.zero : meta - duracao;

  int get pontosEstimados => RegrasPontos.sono;

  EstadoSono copyWith({
    DateTime? diaQueAcordou,
    Horario? dormiu,
    Horario? acordou,
    bool? salvando,
    String? erro,
    bool limparErro = false,
    bool? salvo,
  }) {
    return EstadoSono(
      atletaId: atletaId,
      diaQueAcordou: diaQueAcordou ?? this.diaQueAcordou,
      dormiu: dormiu ?? this.dormiu,
      acordou: acordou ?? this.acordou,
      meta: meta,
      salvando: salvando ?? this.salvando,
      erro: limparErro ? null : (erro ?? this.erro),
      salvo: salvo ?? this.salvo,
    );
  }
}

/// Registro de uma noite de sono.
class RegistrarSonoViewModel extends AutoDisposeAsyncNotifier<EstadoSono> {
  /// Horários sugeridos ao abrir a tela (os do Figma).
  static const dormiuPadrao = Horario(22, 0);
  static const acordouPadrao = Horario(6, 0);

  @override
  Future<EstadoSono> build() async {
    final atleta = await ref.read(atletaRepositoryProvider).atletaAtual();
    final meta = await ref.read(registroRepositoryProvider).metaSono(atleta.id);
    final hoje = somenteData(ref.read(agoraProvider)());
    return EstadoSono(
      atletaId: atleta.id,
      diaQueAcordou: hoje,
      dormiu: dormiuPadrao,
      acordou: acordouPadrao,
      meta: meta,
    );
  }

  /// Escolhe a noite pelo dia em que o atleta acordou. Dias futuros são
  /// ignorados.
  void escolherNoite(DateTime diaQueAcordou) {
    final hoje = somenteData(ref.read(agoraProvider)());
    final dia = somenteData(diaQueAcordou);
    if (dia.isAfter(hoje)) return;
    _mudar((e) => e.copyWith(diaQueAcordou: dia));
  }

  void escolherDormiu(Horario horario) =>
      _mudar((e) => e.copyWith(dormiu: horario));

  void escolherAcordou(Horario horario) =>
      _mudar((e) => e.copyWith(acordou: horario));

  void _mudar(EstadoSono Function(EstadoSono) mudar) {
    final atual = state.valueOrNull;
    if (atual == null || atual.salvando) return;
    state = AsyncData(mudar(atual).copyWith(limparErro: true));
  }

  /// Salva o registro. Se falhar, os campos continuam preenchidos.
  Future<void> salvar() async {
    final atual = state.valueOrNull;
    if (atual == null || atual.salvando) return;
    state = AsyncData(atual.copyWith(salvando: true, limparErro: true));
    try {
      await ref
          .read(registroRepositoryProvider)
          .salvarSono(
            RegistroSono(
              atletaId: atual.atletaId,
              dormiuAs: atual.dormiuAs,
              acordouAs: atual.acordouAs,
              pontos: atual.pontosEstimados,
            ),
          );
      state = AsyncData(atual.copyWith(salvando: false, salvo: true));
    } catch (_) {
      state = AsyncData(
        atual.copyWith(
          salvando: false,
          erro: 'Não foi possível salvar. Seu registro continua preenchido.',
        ),
      );
    }
  }
}

final registrarSonoViewModelProvider =
    AsyncNotifierProvider.autoDispose<RegistrarSonoViewModel, EstadoSono>(
      RegistrarSonoViewModel.new,
    );
