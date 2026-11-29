import 'package:flutter/material.dart';

import '../themes/themes.dart';
import 'futlike_icon.dart';
import 'titulo_duas_cores.dart';

/// Barra superior das telas fora das abas ("DISTRIBUIR PONTOS",
/// "REGISTRAR SONO"): botão de 48 dp (voltar ou fechar) e título em duas
/// cores.
class BarraSuperiorAcao extends StatelessWidget {
  const BarraSuperiorAcao({
    super.key,
    required this.inicio,
    required this.destaque,
    required this.icone,
    required this.rotuloAcao,
    required this.onAcao,
  });

  final String inicio;
  final String destaque;

  /// `voltar` ou `fechar`.
  final FutLikeIcone icone;

  /// Texto lido pelo leitor de tela no botão ("Voltar", "Fechar").
  final String rotuloAcao;
  final VoidCallback onAcao;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(
        left: FutLikeSpaces.s4,
        right: FutLikeSpaces.s16,
        bottom: FutLikeSpaces.s4,
      ),
      child: Row(
        children: [
          SizedBox.square(
            dimension: FutLikeSpaces.alvoToque,
            child: IconButton(
              onPressed: onAcao,
              tooltip: rotuloAcao,
              icon: FutLikeIcon(icone),
            ),
          ),
          const SizedBox(width: FutLikeSpaces.s4),
          Expanded(
            child: TituloDuasCores(
              inicio: inicio,
              destaque: destaque,
              estilo: FutLikeDarkFonts.tituloBarra,
            ),
          ),
        ],
      ),
    );
  }
}
