import 'package:flutter/material.dart';

import '../../../data/models/atleta.dart';
import '../../../data/models/clube.dart';
import '../../core/shared/themes/themes.dart';
import '../../core/shared/widgets/widgets.dart';

/// Linha de atleta da busca (E8): número da camisa na cor do clube, nome,
/// posição · categoria · clube.
class LinhaAtleta extends StatelessWidget {
  const LinhaAtleta({super.key, required this.atleta, this.onTap});

  final Atleta atleta;

  /// Nulo enquanto o perfil público não tem versão escura no Figma.
  final VoidCallback? onTap;

  /// Cor do quadrado do número: a `cor/marca` do tema do clube.
  static Color corDoClube(Clube? clube) => switch (clube?.cor) {
    CorClube.verde => FutLikeClubTheme.verde.marca,
    CorClube.azul => FutLikeClubTheme.azul.marca,
    CorClube.vinho => FutLikeClubTheme.vinho.marca,
    null => FutLikeDarkColors.superficie2,
  };

  @override
  Widget build(BuildContext context) {
    final detalhes = [
      atleta.posicao.nome,
      atleta.categoria,
      atleta.clube?.nome ?? 'Passe livre',
    ].join(' · ');
    const raio = BorderRadius.all(Radius.circular(FutLikeRadii.linha));

    return Material(
      color: FutLikeDarkColors.superficie,
      shape: const RoundedRectangleBorder(
        borderRadius: raio,
        side: BorderSide(color: FutLikeDarkColors.borda),
      ),
      child: InkWell(
        onTap: onTap,
        borderRadius: raio,
        child: Padding(
          padding: const EdgeInsets.all(FutLikeSpaces.s10),
          child: Row(
            children: [
              Container(
                width: FutLikeSizes.numeroCamisa,
                height: FutLikeSizes.numeroCamisa,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: corDoClube(atleta.clube),
                  borderRadius: const BorderRadius.all(
                    Radius.circular(FutLikeRadii.campo),
                  ),
                ),
                child: Text(
                  '${atleta.numeroCamisa}',
                  style: FutLikeDarkFonts.numeroCamisa.copyWith(
                    color: FutLikeDarkColors.texto,
                  ),
                ),
              ),
              const SizedBox(width: FutLikeSpaces.s12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      atleta.nomeCompleto.toUpperCase(),
                      overflow: TextOverflow.ellipsis,
                      style: FutLikeDarkFonts.tituloSecao.copyWith(
                        color: FutLikeDarkColors.texto,
                      ),
                    ),
                    const SizedBox(height: FutLikeSpaces.s2),
                    Text(
                      detalhes,
                      overflow: TextOverflow.ellipsis,
                      style: FutLikeDarkFonts.legenda.copyWith(
                        color: FutLikeDarkColors.textoSuave,
                      ),
                    ),
                  ],
                ),
              ),
              const FutLikeIcon(
                FutLikeIcone.abrir,
                tamanho: FutLikeSizes.iconeMedio,
                cor: FutLikeDarkColors.textoSuave,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
