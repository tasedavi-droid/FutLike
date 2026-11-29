import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../data/models/item_galeria.dart';
import '../../../data/repositories/atleta_repository.dart';
import '../../../data/repositories/galeria_repository.dart';

enum FiltroGaleria { tudo, publicos, privados }

/// Estado da Galeria do atleta logado.
class EstadoGaleria {
  const EstadoGaleria({
    required this.atletaId,
    required this.itens,
    this.filtro = FiltroGaleria.tudo,
  });

  final String atletaId;

  /// Todos os itens da galeria do atleta.
  final List<ItemGaleria> itens;
  final FiltroGaleria filtro;

  /// Itens que aparecem na grade com o filtro atual.
  List<ItemGaleria> get visiveis => switch (filtro) {
    FiltroGaleria.tudo => itens,
    FiltroGaleria.publicos => itens.where((i) => i.publico).toList(),
    FiltroGaleria.privados => itens.where((i) => !i.publico).toList(),
  };

  int get publicos => itens.where((i) => i.publico).length;
  int get privados => itens.length - publicos;
  bool get vazia => itens.isEmpty;

  EstadoGaleria copyWith({List<ItemGaleria>? itens, FiltroGaleria? filtro}) {
    return EstadoGaleria(
      atletaId: atletaId,
      itens: itens ?? this.itens,
      filtro: filtro ?? this.filtro,
    );
  }
}

/// Galeria de fotos e vídeos. Cada atleta vê só a própria galeria.
class GaleriaViewModel extends AutoDisposeAsyncNotifier<EstadoGaleria> {
  GaleriaRepository get _galeria => ref.read(galeriaRepositoryProvider);

  @override
  Future<EstadoGaleria> build() async {
    final atleta = await ref.read(atletaRepositoryProvider).atletaAtual();
    return EstadoGaleria(
      atletaId: atleta.id,
      itens: await _galeria.itensDoAtleta(atleta.id),
    );
  }

  void filtrar(FiltroGaleria filtro) {
    final atual = state.valueOrNull;
    if (atual == null) return;
    state = AsyncData(atual.copyWith(filtro: filtro));
  }

  Future<void> alterarVisibilidade(
    String itemId, {
    required bool publico,
  }) async {
    final atual = state.valueOrNull;
    if (atual == null) return;
    await _galeria.alterarVisibilidade(itemId, publico: publico);
    state = AsyncData(
      atual.copyWith(itens: await _galeria.itensDoAtleta(atual.atletaId)),
    );
  }

  Future<void> excluir(String itemId) async {
    final atual = state.valueOrNull;
    if (atual == null) return;
    await _galeria.excluir(itemId);
    state = AsyncData(
      atual.copyWith(itens: await _galeria.itensDoAtleta(atual.atletaId)),
    );
  }
}

final galeriaViewModelProvider =
    AsyncNotifierProvider.autoDispose<GaleriaViewModel, EstadoGaleria>(
      GaleriaViewModel.new,
    );
