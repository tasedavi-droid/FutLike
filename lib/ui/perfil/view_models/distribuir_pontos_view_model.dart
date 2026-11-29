import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../data/models/atributo.dart';
import '../../../data/repositories/atleta_repository.dart';

/// Estado da tela "Distribuir pontos".
class EstadoDistribuicao {
  const EstadoDistribuicao({
    required this.atletaId,
    required this.atributos,
    required this.pontosLivres,
    this.ganhos = const {},
    this.salvando = false,
    this.erro,
    this.concluido = false,
  });

  final String atletaId;

  /// Valores já confirmados de cada atributo.
  final Map<Atributo, int> atributos;

  /// Pontos livres no banco quando a tela abriu.
  final int pontosLivres;

  /// Pontos escolhidos nesta sessão e ainda não confirmados.
  final Map<Atributo, int> ganhos;
  final bool salvando;

  /// Mensagem de erro do último envio.
  final String? erro;

  /// Verdadeiro depois que a distribuição foi salva.
  final bool concluido;

  int get usados => ganhos.values.fold(0, (soma, ganho) => soma + ganho);
  int get restantes => pontosLivres - usados;
  int ganhoDe(Atributo atributo) => ganhos[atributo] ?? 0;
  bool podeColocar() => restantes > 0 && !salvando;
  bool podeTirar(Atributo atributo) => ganhoDe(atributo) > 0 && !salvando;
  bool get podeConfirmar => usados > 0 && !salvando;

  EstadoDistribuicao copyWith({
    Map<Atributo, int>? atributos,
    int? pontosLivres,
    Map<Atributo, int>? ganhos,
    bool? salvando,
    String? erro,
    bool limparErro = false,
    bool? concluido,
  }) {
    return EstadoDistribuicao(
      atletaId: atletaId,
      atributos: atributos ?? this.atributos,
      pontosLivres: pontosLivres ?? this.pontosLivres,
      ganhos: ganhos ?? this.ganhos,
      salvando: salvando ?? this.salvando,
      erro: limparErro ? null : (erro ?? this.erro),
      concluido: concluido ?? this.concluido,
    );
  }
}

/// Distribuição dos pontos livres entre os atributos.
class DistribuirPontosViewModel
    extends AutoDisposeAsyncNotifier<EstadoDistribuicao> {
  AtletaRepository get _repositorio => ref.read(atletaRepositoryProvider);

  @override
  Future<EstadoDistribuicao> build() async {
    final atleta = await _repositorio.atletaAtual();
    return EstadoDistribuicao(
      atletaId: atleta.id,
      atributos: await _repositorio.atributos(atleta.id),
      pontosLivres: await _repositorio.pontosLivres(atleta.id),
    );
  }

  void colocar(Atributo atributo) {
    final atual = state.valueOrNull;
    if (atual == null || !atual.podeColocar()) return;
    state = AsyncData(
      atual.copyWith(
        ganhos: {...atual.ganhos, atributo: atual.ganhoDe(atributo) + 1},
        limparErro: true,
      ),
    );
  }

  /// Tira um ponto escolhido nesta sessão. Pontos já confirmados não saem.
  void tirar(Atributo atributo) {
    final atual = state.valueOrNull;
    if (atual == null || !atual.podeTirar(atributo)) return;
    final ganhos = {...atual.ganhos, atributo: atual.ganhoDe(atributo) - 1}
      ..removeWhere((_, ganho) => ganho == 0);
    state = AsyncData(atual.copyWith(ganhos: ganhos, limparErro: true));
  }

  void desfazer() {
    final atual = state.valueOrNull;
    if (atual == null || atual.salvando) return;
    state = AsyncData(atual.copyWith(ganhos: const {}, limparErro: true));
  }

  /// Envia só os pontos escolhidos nesta sessão. Se falhar, as escolhas
  /// continuam na tela.
  Future<void> confirmar() async {
    final atual = state.valueOrNull;
    if (atual == null || !atual.podeConfirmar) return;
    state = AsyncData(atual.copyWith(salvando: true, limparErro: true));
    try {
      await _repositorio.distribuirPontos(atual.atletaId, atual.ganhos);
      state = AsyncData(
        atual.copyWith(
          atributos: await _repositorio.atributos(atual.atletaId),
          pontosLivres: await _repositorio.pontosLivres(atual.atletaId),
          ganhos: const {},
          salvando: false,
          concluido: true,
        ),
      );
    } catch (_) {
      state = AsyncData(
        atual.copyWith(
          salvando: false,
          erro: 'Não foi possível salvar. Tente de novo.',
        ),
      );
    }
  }
}

final distribuirPontosViewModelProvider =
    AsyncNotifierProvider.autoDispose<
      DistribuirPontosViewModel,
      EstadoDistribuicao
    >(DistribuirPontosViewModel.new);
