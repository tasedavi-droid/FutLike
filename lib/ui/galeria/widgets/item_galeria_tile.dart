import 'package:flutter/material.dart';

import '../../../data/models/item_galeria.dart';
import '../../../utils/datas.dart';
import '../../core/shared/themes/themes.dart';
import '../../core/shared/widgets/widgets.dart';

/// Item da grade da galeria (E7): miniatura, véu nos privados, selo de
/// visibilidade embaixo e duração no canto, quando é vídeo.
class ItemGaleriaTile extends StatelessWidget {
  const ItemGaleriaTile({super.key, required this.item, required this.onTap});

  final ItemGaleria item;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    const raio = BorderRadius.all(Radius.circular(FutLikeRadii.campo));
    final tipo = item.tipo == TipoMidia.video ? 'Vídeo' : 'Foto';
    final visibilidade = item.publico ? 'público' : 'privado';

    return Semantics(
      button: true,
      label: '$tipo ${item.titulo}, $visibilidade',
      excludeSemantics: true,
      child: ClipRRect(
        borderRadius: raio,
        child: Material(
          color: FutLikeDarkColors.superficie2,
          child: InkWell(
            onTap: onTap,
            child: Stack(
              fit: StackFit.expand,
              children: [
                Image.asset(item.imagem, fit: BoxFit.cover),
                if (!item.publico)
                  const ColoredBox(color: FutLikeDarkColors.veuPrivado),
                Positioned(
                  left: FutLikeSpaces.s6,
                  bottom: FutLikeSpaces.s6,
                  child: SeloVisibilidade(publico: item.publico),
                ),
                if (item.duracao case final duracao?)
                  Positioned(
                    right: FutLikeSpaces.s6,
                    top: FutLikeSpaces.s6,
                    child: _SeloVideo(duracao: duracao),
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// Selo "Público" (borda e olho neon) ou "Privado" (cadeado).
class SeloVisibilidade extends StatelessWidget {
  const SeloVisibilidade({super.key, required this.publico});

  final bool publico;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: FutLikeSizes.selo,
      padding: const EdgeInsets.only(
        left: FutLikeSpaces.s6,
        right: FutLikeSpaces.s8,
      ),
      decoration: BoxDecoration(
        color: FutLikeDarkColors.fundo,
        border: publico ? Border.all(color: FutLikeDarkColors.neon) : null,
        borderRadius: const BorderRadius.all(
          Radius.circular(FutLikeRadii.celula),
        ),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          FutLikeIcon(
            publico ? FutLikeIcone.olho : FutLikeIcone.cadeado,
            tamanho: FutLikeSizes.iconeSelo,
            cor: publico
                ? FutLikeDarkColors.neon
                : FutLikeDarkColors.textoSuave,
          ),
          const SizedBox(width: FutLikeSpaces.s4),
          Text(
            publico ? 'Público' : 'Privado',
            style: FutLikeDarkFonts.selo.copyWith(
              color: FutLikeDarkColors.texto,
            ),
          ),
        ],
      ),
    );
  }
}

class _SeloVideo extends StatelessWidget {
  const _SeloVideo({required this.duracao});

  final Duration duracao;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: FutLikeSizes.selo,
      padding: const EdgeInsets.only(
        left: FutLikeSpaces.s4,
        right: FutLikeSpaces.s6,
      ),
      decoration: const BoxDecoration(
        color: FutLikeDarkColors.fundo,
        borderRadius: BorderRadius.all(Radius.circular(FutLikeRadii.celula)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          const FutLikeIcon(FutLikeIcone.play, tamanho: FutLikeSpaces.s12),
          const SizedBox(width: FutLikeSpaces.s2),
          Text(
            duracaoDeVideo(duracao),
            style: FutLikeDarkFonts.selo.copyWith(
              color: FutLikeDarkColors.texto,
            ),
          ),
        ],
      ),
    );
  }
}
