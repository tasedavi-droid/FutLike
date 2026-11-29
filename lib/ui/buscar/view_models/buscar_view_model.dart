import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../data/models/atleta.dart';
import '../../../data/models/clube.dart';
import '../../../data/repositories/atleta_repository.dart';

/// Estado da tela Buscar.
class EstadoBusca {
  const EstadoBusca({
    required this.categoriaDoAtleta,
    required this.doSeuClube,
    required this.vistos,
    required this.clubes,
    this.termo = '',
    this.posicao,
    this.categoria,
    this.clube,
    this.resultados,
    this.buscando = false,
    this.erro = false,
  });

  /// Categoria do atleta logado, oferecida como chip de filtro ("Sub-10").
  final String categoriaDoAtleta;
  final List<Atleta> doSeuClube;
  final List<Atleta> vistos;
  final List<Clube> clubes;

  final String termo;
  final Posicao? posicao;
  final String? categoria;
  final Clube? clube;

  /// Resultado da última busca; nulo enquanto não há termo nem filtro de
  /// posição ou clube (a tela mostra "Do seu clube" e "Vistos").
  final List<Atleta>? resultados;
  final bool buscando;
  final bool erro;

  /// Verdadeiro quando a tela mostra resultados em vez das seções.
  bool get emBusca =>
      termo.trim().isNotEmpty || posicao != null || clube != null;

  EstadoBusca copyWith({
    String? termo,
    Posicao? Function()? posicao,
    String? Function()? categoria,
    Clube? Function()? clube,
    List<Atleta>? Function()? resultados,
    bool? buscando,
    bool? erro,
  }) {
    return EstadoBusca(
      categoriaDoAtleta: categoriaDoAtleta,
      doSeuClube: doSeuClube,
      vistos: vistos,
      clubes: clubes,
      termo: termo ?? this.termo,
      posicao: posicao != null ? posicao() : this.posicao,
      categoria: categoria != null ? categoria() : this.categoria,
      clube: clube != null ? clube() : this.clube,
      resultados: resultados != null ? resultados() : this.resultados,
      buscando: buscando ?? this.buscando,
      erro: erro ?? this.erro,
    );
  }
}

/// Busca de atletas por nome ou clube, com filtros de posição, categoria e
/// clube. A busca por texto espera o atleta parar de digitar.
class BuscarViewModel extends AutoDisposeAsyncNotifier<EstadoBusca> {
  /// Tempo sem digitar antes de buscar.
  static const esperaDigitacao = Duration(milliseconds: 300);

  Timer? _espera;

  /// Número da busca mais recente; respostas de buscas antigas são
  /// ignoradas.
  int _ultimaBusca = 0;

  AtletaRepository get _repositorio => ref.read(atletaRepositoryProvider);

  @override
  Future<EstadoBusca> build() async {
    ref.onDispose(() => _espera?.cancel());
    final atleta = await _repositorio.atletaAtual();
    return EstadoBusca(
      categoriaDoAtleta: atleta.categoria,
      categoria: atleta.categoria,
      doSeuClube: await _repositorio.doMesmoClube(atleta.id),
      vistos: await _repositorio.vistosRecentemente(atleta.id),
      clubes: await _repositorio.clubes(),
    );
  }

  void digitar(String termo) {
    final atual = state.valueOrNull;
    if (atual == null) return;
    state = AsyncData(atual.copyWith(termo: termo));
    _espera?.cancel();
    _espera = Timer(esperaDigitacao, _buscar);
  }

  void filtrarPosicao(Posicao? posicao) =>
      _filtrar((e) => e.copyWith(posicao: () => posicao));

  void alternarCategoria() => _filtrar(
    (e) => e.copyWith(
      categoria: () => e.categoria == null ? e.categoriaDoAtleta : null,
    ),
  );

  void filtrarClube(Clube? clube) =>
      _filtrar((e) => e.copyWith(clube: () => clube));

  void _filtrar(EstadoBusca Function(EstadoBusca) mudar) {
    final atual = state.valueOrNull;
    if (atual == null) return;
    state = AsyncData(mudar(atual));
    _espera?.cancel();
    _buscar();
  }

  Future<void> _buscar() async {
    final atual = state.valueOrNull;
    if (atual == null) return;
    if (!atual.emBusca) {
      state = AsyncData(
        atual.copyWith(resultados: () => null, buscando: false, erro: false),
      );
      return;
    }
    final busca = ++_ultimaBusca;
    state = AsyncData(atual.copyWith(buscando: true, erro: false));
    try {
      final resultados = await _repositorio.buscar(
        termo: atual.termo.trim(),
        posicao: atual.posicao,
        categoria: atual.categoria,
        clubeId: atual.clube?.id,
      );
      if (busca != _ultimaBusca) return;
      state = AsyncData(
        state.requireValue.copyWith(
          resultados: () => resultados,
          buscando: false,
        ),
      );
    } catch (_) {
      if (busca != _ultimaBusca) return;
      state = AsyncData(
        state.requireValue.copyWith(buscando: false, erro: true),
      );
    }
  }
}

final buscarViewModelProvider =
    AsyncNotifierProvider.autoDispose<BuscarViewModel, EstadoBusca>(
      BuscarViewModel.new,
    );
