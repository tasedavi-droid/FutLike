import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../models/item_galeria.dart';
import 'memoria/galeria_repository_memoria.dart';

/// Galeria de fotos e vídeos de cada atleta.
abstract interface class GaleriaRepository {
  /// Itens da galeria de [atletaId], do mais novo para o mais antigo.
  Future<List<ItemGaleria>> itensDoAtleta(String atletaId);

  Future<void> alterarVisibilidade(String itemId, {required bool publico});

  Future<void> excluir(String itemId);
}

final galeriaRepositoryProvider = Provider<GaleriaRepository>(
  (ref) => GaleriaRepositoryMemoria(),
);
