import 'package:flutter/material.dart';

import '../themes/themes.dart';

/// Título com a última parte em neon ("DISTRIBUIR **PONTOS**", "MINHA
/// **GALERIA**"), padrão dos títulos da direção escura.
class TituloDuasCores extends StatelessWidget {
  const TituloDuasCores({
    super.key,
    required this.inicio,
    required this.destaque,
    required this.estilo,
  });

  /// Parte em `escuro/texto`. Pode ser vazia.
  final String inicio;

  /// Parte em `escuro/neon`.
  final String destaque;
  final TextStyle estilo;

  /// Divide [texto] na última palavra: "TREINO DE CONES" → "TREINO DE " +
  /// "CONES".
  factory TituloDuasCores.ultimaPalavra(
    String texto, {
    Key? key,
    required TextStyle estilo,
  }) {
    final corte = texto.lastIndexOf(' ');
    return TituloDuasCores(
      key: key,
      inicio: corte < 0 ? '' : texto.substring(0, corte + 1),
      destaque: corte < 0 ? texto : texto.substring(corte + 1),
      estilo: estilo,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Text.rich(
      TextSpan(
        style: estilo.copyWith(color: FutLikeDarkColors.texto),
        children: [
          TextSpan(text: inicio),
          TextSpan(
            text: destaque,
            style: const TextStyle(color: FutLikeDarkColors.neon),
          ),
        ],
      ),
    );
  }
}
