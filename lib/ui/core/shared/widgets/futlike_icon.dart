import 'package:flutter/widgets.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../themes/futlike_dark_colors.dart';

/// Ícones do app: os SVGs de `assets/icons/`, exportados do Figma.
enum FutLikeIcone {
  abrir('abrir'),
  adicionar('adicionar'),
  adicionarMidia('adicionar_midia'),
  buscar('buscar'),
  cadeado('cadeado'),
  calendario('calendario'),
  calendarioData('calendario_data'),
  camera('camera'),
  check('check'),
  chevron('chevron'),
  compartilhar('compartilhar'),
  criarConta('criar_conta'),
  editar('editar'),
  entrar('entrar'),
  erro('erro'),
  fechar('fechar'),
  finalizacao('finalizacao'),
  forca('forca'),
  galeria('galeria'),
  maisOpcoes('mais_opcoes'),
  marcacao('marcacao'),
  menos('menos'),
  meuDia('meu_dia'),
  olho('olho'),
  passe('passe'),
  perfil('perfil'),
  play('play'),
  relogio('relogio'),
  setaBaixo('seta_baixo'),
  trocar('trocar'),
  velocidade('velocidade'),
  voltar('voltar');

  const FutLikeIcone(this.arquivo);

  /// Nome do arquivo em `assets/icons/`, sem a extensão.
  final String arquivo;

  /// Caminho do SVG no bundle.
  String get caminho => 'assets/icons/$arquivo.svg';
}

/// Desenha um ícone do Figma numa cor só.
///
/// Os SVGs têm uma cor só; a cor do arquivo é trocada pela [cor] (padrão:
/// `escuro/texto`). O ícone ocupa um quadrado de [tamanho] dp.
class FutLikeIcon extends StatelessWidget {
  const FutLikeIcon(
    this.icone, {
    super.key,
    this.tamanho = 24,
    this.cor = FutLikeDarkColors.texto,
    this.rotulo,
  });

  final FutLikeIcone icone;
  final double tamanho;
  final Color cor;

  /// Texto lido pelo leitor de tela. Sem rótulo, o ícone é decorativo.
  final String? rotulo;

  @override
  Widget build(BuildContext context) {
    return SvgPicture.asset(
      icone.caminho,
      width: tamanho,
      height: tamanho,
      colorFilter: ColorFilter.mode(cor, BlendMode.srcIn),
      semanticsLabel: rotulo,
      excludeFromSemantics: rotulo == null,
    );
  }
}
