import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../models/atleta.dart';
import '../models/atributo.dart';
import '../models/clube.dart';
import 'memoria/atleta_repository_memoria.dart';

/// Dados do atleta logado e busca de outros atletas.
abstract interface class AtletaRepository {
  /// Atleta da sessão atual.
  Future<Atleta> atletaAtual();

  Future<Map<Atributo, int>> atributos(String atletaId);

  /// Pontos ganhos com treinos e hábitos que ainda não foram distribuídos.
  Future<int> pontosLivres(String atletaId);

  /// Soma [ganhos] aos atributos e desconta dos pontos livres. Falha se os
  /// ganhos passarem dos pontos livres.
  Future<void> distribuirPontos(String atletaId, Map<Atributo, int> ganhos);

  /// Atletas com perfil público aprovado, filtrados pelo nome do atleta ou
  /// do clube ([termo]) e pelos filtros que vierem preenchidos.
  Future<List<Atleta>> buscar({
    String termo = '',
    Posicao? posicao,
    String? categoria,
    String? clubeId,
  });

  /// Clubes que podem ser usados como filtro na busca.
  Future<List<Clube>> clubes();

  /// Outros atletas do clube de [atletaId].
  Future<List<Atleta>> doMesmoClube(String atletaId);

  /// Perfis que [atletaId] abriu por último.
  Future<List<Atleta>> vistosRecentemente(String atletaId);
}

final atletaRepositoryProvider = Provider<AtletaRepository>(
  (ref) => AtletaRepositoryMemoria(),
);
