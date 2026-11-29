import '../../../data/models/atributo.dart';
import '../../core/shared/widgets/widgets.dart';

/// Ícone de cada atributo, como no Figma (E3 e E10).
FutLikeIcone iconeDoAtributo(Atributo atributo) => switch (atributo) {
  Atributo.marcacao => FutLikeIcone.marcacao,
  Atributo.passe => FutLikeIcone.passe,
  Atributo.visao => FutLikeIcone.olho,
  Atributo.velocidade => FutLikeIcone.velocidade,
  Atributo.forca => FutLikeIcone.forca,
  Atributo.finalizacao => FutLikeIcone.finalizacao,
};
