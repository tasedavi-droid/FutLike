import 'package:flutter/material.dart';

import '../../core/shared/themes/themes.dart';
import '../../core/shared/widgets/widgets.dart';

/// Campo de seleção dos registros (data, hora): rótulo pequeno, valor e
/// ícone neon à direita. Tocar abre o seletor.
class CampoSelecao extends StatelessWidget {
  const CampoSelecao({
    super.key,
    required this.rotulo,
    required this.valor,
    this.icone,
    this.onTap,
  });

  final String rotulo;
  final String valor;
  final FutLikeIcone? icone;

  /// Nulo para campo só de leitura.
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    const raio = BorderRadius.all(Radius.circular(FutLikeRadii.campo));
    return Semantics(
      button: onTap != null,
      label: '$rotulo: $valor',
      excludeSemantics: true,
      child: Material(
        color: FutLikeDarkColors.superficie,
        shape: const RoundedRectangleBorder(
          borderRadius: raio,
          side: BorderSide(color: FutLikeDarkColors.borda, width: 1.5),
        ),
        child: InkWell(
          onTap: onTap,
          borderRadius: raio,
          child: SizedBox(
            height: FutLikeSizes.campo,
            child: Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: FutLikeSpaces.s14,
              ),
              child: Row(
                children: [
                  Expanded(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          rotulo,
                          overflow: TextOverflow.ellipsis,
                          style: FutLikeDarkFonts.rotulo.copyWith(
                            color: FutLikeDarkColors.textoSuave,
                          ),
                        ),
                        Text(
                          valor,
                          overflow: TextOverflow.ellipsis,
                          style: FutLikeDarkFonts.valorCampo.copyWith(
                            color: FutLikeDarkColors.texto,
                          ),
                        ),
                      ],
                    ),
                  ),
                  if (icone != null)
                    FutLikeIcon(
                      icone!,
                      tamanho: FutLikeSizes.iconeMedio,
                      cor: FutLikeDarkColors.neon,
                    ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
