import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../models/registros.dart';
import 'memoria/registro_repository_memoria.dart';

/// Registros de treino, sono e alimentação, e os pontos que eles geram.
abstract interface class RegistroRepository {
  Future<void> salvarTreino(RegistroTreino registro);
  Future<void> salvarSono(RegistroSono registro);
  Future<void> salvarAlimentacao(RegistroAlimentacao registro);

  /// Meta de sono do atleta por noite.
  Future<Duration> metaSono(String atletaId);

  /// Soma dos pontos dos registros do [dia].
  Future<int> pontosDoDia(String atletaId, DateTime dia);

  /// Pontos de cada dia da semana de [dia], de segunda a domingo.
  Future<List<PontosDia>> pontosDaSemana(String atletaId, DateTime dia);
}

final registroRepositoryProvider = Provider<RegistroRepository>(
  (ref) => RegistroRepositoryMemoria(),
);
