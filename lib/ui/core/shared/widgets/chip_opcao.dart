import 'package:flutter/material.dart';

import '../themes/themes.dart';
import 'futlike_icon.dart';

/// Chip de filtro (Galeria: "Tudo", "Públicos"; Buscar: "Sub-10",
/// "Posição"). Selecionado fica neon; não selecionado, só com borda.
class ChipOpcao extends StatelessWidget {
  const ChipOpcao({
    super.key,
    required this.rotulo,
    required this.selecionado,
    required this.onTap,
    this.iconeInicio,
    this.iconeFim,
  });

  final String rotulo;
  final bool selecionado;
  final VoidCallback? onTap;

  /// Ícone antes do rótulo (ex.: `check` no chip selecionado da busca).
  final FutLikeIcone? iconeInicio;

  /// Ícone depois do rótulo (ex.: `setaBaixo` nos chips que abrem opções).
  final FutLikeIcone? iconeFim;

  @override
  Widget build(BuildContext context) {
    final corTexto = selecionado
        ? FutLikeDarkColors.sobreNeon
        : FutLikeDarkColors.texto;
    const raio = BorderRadius.all(Radius.circular(FutLikeRadii.chip));

    return Semantics(
      button: true,
      selected: selecionado,
      child: Material(
        color: selecionado ? FutLikeDarkColors.neon : Colors.transparent,
        shape: RoundedRectangleBorder(
          borderRadius: raio,
          side: selecionado
              ? BorderSide.none
              : const BorderSide(color: FutLikeDarkColors.borda, width: 1.5),
        ),
        child: InkWell(
          onTap: onTap,
          borderRadius: raio,
          child: SizedBox(
            height: FutLikeSizes.chip,
            child: Padding(
              padding: EdgeInsets.only(
                left: iconeInicio != null
                    ? FutLikeSpaces.s10
                    : FutLikeSpaces.s16,
                right: iconeFim != null ? FutLikeSpaces.s10 : FutLikeSpaces.s16,
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  if (iconeInicio != null) ...[
                    FutLikeIcon(
                      iconeInicio!,
                      tamanho: FutLikeSizes.iconePequeno,
                      cor: corTexto,
                    ),
                    const SizedBox(width: FutLikeSpaces.s4),
                  ],
                  Text(
                    rotulo,
                    style: FutLikeDarkFonts.chip.copyWith(color: corTexto),
                  ),
                  if (iconeFim != null) ...[
                    const SizedBox(width: FutLikeSpaces.s4),
                    FutLikeIcon(
                      iconeFim!,
                      tamanho: FutLikeSizes.iconePequeno,
                      cor: selecionado
                          ? FutLikeDarkColors.sobreNeon
                          : FutLikeDarkColors.textoSuave,
                    ),
                  ],
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
