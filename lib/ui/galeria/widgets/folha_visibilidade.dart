import 'package:flutter/material.dart';

import '../../../data/models/item_galeria.dart';
import '../../../utils/datas.dart';
import '../../core/shared/themes/themes.dart';
import '../../core/shared/widgets/widgets.dart';

/// O que o atleta decidiu na folha de visibilidade.
sealed class DecisaoVisibilidade {
  const DecisaoVisibilidade();
}

/// Salvar o item com esta visibilidade.
class SalvarVisibilidade extends DecisaoVisibilidade {
  const SalvarVisibilidade({required this.publico});

  final bool publico;
}

/// Excluir o item (já confirmado no diálogo).
class ExcluirItem extends DecisaoVisibilidade {
  const ExcluirItem();
}

/// Abre a folha "Visibilidade do item" (D17). Devolve a decisão, ou nulo
/// se o atleta fechou sem decidir.
Future<DecisaoVisibilidade?> mostrarFolhaVisibilidade(
  BuildContext context,
  ItemGaleria item,
) {
  return showModalBottomSheet<DecisaoVisibilidade>(
    context: context,
    isScrollControlled: true,
    builder: (_) => FolhaVisibilidade(item: item),
  );
}

/// Textos que mudam com o tipo de mídia (vídeo é masculino, foto é
/// feminino).
class _Textos {
  const _Textos({
    required this.tipo,
    required this.nome,
    required this.nomeMaiusculo,
    required this.publico,
    required this.privado,
    required this.pergunta,
    required this.removido,
  });

  final String tipo;
  final String nome;
  final String nomeMaiusculo;
  final String publico;
  final String privado;
  final String pergunta;
  final String removido;

  static const video = _Textos(
    tipo: 'Vídeo',
    nome: 'o vídeo',
    nomeMaiusculo: 'VÍDEO',
    publico: 'PÚBLICO',
    privado: 'PRIVADO',
    pergunta: 'Excluir este vídeo?',
    removido: 'O vídeo será removido da galeria e do perfil público.',
  );

  static const foto = _Textos(
    tipo: 'Foto',
    nome: 'a foto',
    nomeMaiusculo: 'FOTO',
    publico: 'PÚBLICA',
    privado: 'PRIVADA',
    pergunta: 'Excluir esta foto?',
    removido: 'A foto será removida da galeria e do perfil público.',
  );
}

/// Folha inferior com a chave "Mostrar no perfil público". A chave só vale
/// depois de tocar no botão principal; fechar a folha não muda nada.
class FolhaVisibilidade extends StatefulWidget {
  const FolhaVisibilidade({super.key, required this.item});

  final ItemGaleria item;

  @override
  State<FolhaVisibilidade> createState() => _FolhaVisibilidadeState();
}

class _FolhaVisibilidadeState extends State<FolhaVisibilidade> {
  late bool _publico = widget.item.publico;

  ItemGaleria get _item => widget.item;

  _Textos get _textos =>
      _item.tipo == TipoMidia.video ? _Textos.video : _Textos.foto;

  /// Rótulo do botão principal conforme a escolha atual da chave.
  String get _rotuloBotao {
    final midia = _textos.nomeMaiusculo;
    if (_publico == _item.publico) {
      return 'MANTER $midia ${_publico ? _textos.publico : _textos.privado}';
    }
    return _publico ? 'PUBLICAR $midia' : 'DEIXAR $midia ${_textos.privado}';
  }

  String get _detalhes {
    final duracao = _item.duracao == null
        ? ''
        : ' · ${duracaoDeVideo(_item.duracao!)}';
    return '${_textos.tipo}$duracao · enviado ${diaEMes(_item.enviadoEm)}';
  }

  Future<void> _confirmarExclusao() async {
    final excluir = await showDialog<bool>(
      context: context,
      builder: (contexto) => AlertDialog(
        title: Text(
          _textos.pergunta,
          style: FutLikeDarkFonts.rotuloOpcao.copyWith(
            color: FutLikeDarkColors.texto,
          ),
        ),
        content: Text(
          _textos.removido,
          style: FutLikeDarkFonts.corpo.copyWith(
            color: FutLikeDarkColors.textoSuave,
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(contexto).pop(false),
            style: TextButton.styleFrom(
              foregroundColor: FutLikeDarkColors.texto,
            ),
            child: const Text('Cancelar'),
          ),
          TextButton(
            onPressed: () => Navigator.of(contexto).pop(true),
            style: TextButton.styleFrom(
              foregroundColor: FutLikeDarkColors.erro,
            ),
            child: const Text('Excluir'),
          ),
        ],
      ),
    );
    if (excluir == true && mounted) {
      Navigator.of(context).pop(const ExcluirItem());
    }
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(
          FutLikeSpaces.margemTela,
          0,
          FutLikeSpaces.margemTela,
          FutLikeSpaces.s16,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                ClipRRect(
                  borderRadius: const BorderRadius.all(
                    Radius.circular(FutLikeRadii.campo),
                  ),
                  child: Image.asset(
                    _item.imagem,
                    width: FutLikeSizes.miniaturaFolhaLargura,
                    height: FutLikeSizes.miniaturaFolhaAltura,
                    fit: BoxFit.cover,
                  ),
                ),
                const SizedBox(width: FutLikeSpaces.s14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      TituloDuasCores.ultimaPalavra(
                        _item.titulo.toUpperCase(),
                        estilo: FutLikeDarkFonts.tituloFolha,
                      ),
                      const SizedBox(height: FutLikeSpaces.s2),
                      Text(
                        _detalhes,
                        style: FutLikeDarkFonts.auxiliar.copyWith(
                          color: FutLikeDarkColors.textoSuave,
                        ),
                      ),
                      const SizedBox(height: FutLikeSpaces.s8),
                      Text(
                        _item.publico ? 'Público' : 'Privado',
                        style: FutLikeDarkFonts.rotuloDestaque.copyWith(
                          color: FutLikeDarkColors.texto,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: FutLikeSpaces.s16),
            const Divider(),
            const SizedBox(height: FutLikeSpaces.s8),
            SwitchListTile(
              value: _publico,
              onChanged: (valor) => setState(() => _publico = valor),
              contentPadding: EdgeInsets.zero,
              title: Text(
                'Mostrar no perfil público',
                style: FutLikeDarkFonts.rotuloOpcao.copyWith(
                  color: FutLikeDarkColors.texto,
                ),
              ),
            ),
            const SizedBox(height: FutLikeSpaces.s4),
            Text(
              'Se publicar, qualquer pessoa poderá ver ${_textos.nome} no '
              'perfil e na busca. Seu responsável será avisado.',
              style: FutLikeDarkFonts.corpo.copyWith(
                color: FutLikeDarkColors.textoSuave,
              ),
            ),
            const SizedBox(height: FutLikeSpaces.s32),
            BotaoPrimario(
              rotulo: _rotuloBotao,
              onPressed: () => Navigator.of(
                context,
              ).pop(SalvarVisibilidade(publico: _publico)),
            ),
            const SizedBox(height: FutLikeSpaces.s4),
            BotaoTexto(
              rotulo: 'Excluir',
              cor: FutLikeDarkColors.textoSuave,
              estilo: FutLikeDarkFonts.valorCampo,
              onPressed: _confirmarExclusao,
            ),
          ],
        ),
      ),
    );
  }
}
