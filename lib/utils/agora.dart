import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Relógio do app. Regras que dependem de "hoje" leem a hora por aqui, e
/// os testes trocam por um relógio fixo com `overrides`.
final agoraProvider = Provider<DateTime Function()>((ref) => DateTime.now);
