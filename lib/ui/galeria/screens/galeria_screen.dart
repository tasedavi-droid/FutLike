import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../data/models/item_galeria.dart';
import '../../core/shared/themes/themes.dart';
import '../../core/shared/widgets/widgets.dart';
import '../view_models/galeria_view_model.dart';
import '../widgets/folha_visibilidade.dart';
import '../widgets/galeria_vazia.dart';
import '../widgets/item_galeria_tile.dart';

/// Galeria (Figma: E7) do atleta logado, com o estado vazio (D18) e a folha
/// de visibilidade de cada item (D17).
class GaleriaScreen extends ConsumerWidget {
  const GaleriaScreen({super.key});

  static const _colunas = 3;

  /// Escolher fotos e vídeos do aparelho depende de um pacote novo, que
  /// ainda não foi aprovado.
  void _adicionar(BuildContext context) {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('O envio de fotos e vídeos chega na próxima versão.'),
      ),
    );
  }

  Future<void> _abrirItem(
    BuildContext context,
    WidgetRef ref,
    ItemGaleria item,
  ) async {
    final decisao = await mostrarFolhaVisibilidade(context, item);
    final viewModel = ref.read(galeriaViewModelProvider.notifier);
    switch (decisao) {
      case SalvarVisibilidade(:final publico) when publico != item.publico:
        await viewModel.alterarVisibilidade(item.id, publico: publico);
      case ExcluirItem():
        await viewModel.excluir(item.id);
      case SalvarVisibilidade() || null:
        break;
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final asyncEstado = ref.watch(galeriaViewModelProvider);

    return Scaffold(
      body: SafeArea(
        child: asyncEstado.when(
          loading: () => const Center(child: CircularProgressIndicator()),
          error: (_, _) => Center(
            child: BotaoTexto(
              rotulo: 'Não foi possível carregar. Tentar de novo',
              cor: FutLikeDarkColors.neon,
              onPressed: () => ref.invalidate(galeriaViewModelProvider),
            ),
          ),
          data: (estado) => estado.vazia
              ? GaleriaVazia(onAdicionar: () => _adicionar(context))
              : _Galeria(
                  estado: estado,
                  onAdicionar: () => _adicionar(context),
                  onFiltrar: ref
                      .read(galeriaViewModelProvider.notifier)
                      .filtrar,
                  onAbrir: (item) => _abrirItem(context, ref, item),
                ),
        ),
      ),
    );
  }
}

class _Galeria extends StatelessWidget {
  const _Galeria({
    required this.estado,
    required this.onAdicionar,
    required this.onFiltrar,
    required this.onAbrir,
  });

  final EstadoGaleria estado;
  final VoidCallback onAdicionar;
  final ValueChanged<FiltroGaleria> onFiltrar;
  final ValueChanged<ItemGaleria> onAbrir;

  static String _contagem(int n, String singular, String plural) =>
      '$n ${n == 1 ? singular : plural}';

  @override
  Widget build(BuildContext context) {
    final resumo = [
      _contagem(estado.itens.length, 'item', 'itens'),
      _contagem(estado.publicos, 'público', 'públicos'),
      _contagem(estado.privados, 'privado', 'privados'),
    ].join(' · ');

    return ListView(
      padding: const EdgeInsets.symmetric(vertical: FutLikeSpaces.s10),
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: FutLikeSpaces.margemTela,
          ),
          child: Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'GALERIA',
                      style: FutLikeDarkFonts.tituloTela.copyWith(
                        color: FutLikeDarkColors.texto,
                      ),
                    ),
                    Text(
                      resumo,
                      style: FutLikeDarkFonts.auxiliar.copyWith(
                        color: FutLikeDarkColors.textoSuave,
                      ),
                    ),
                  ],
                ),
              ),
              _BotaoAdicionar(onPressed: onAdicionar),
            ],
          ),
        ),
        Padding(
          padding: const EdgeInsets.all(FutLikeSpaces.s12),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Wrap(
                spacing: FutLikeSpaces.s8,
                runSpacing: FutLikeSpaces.s8,
                children: [
                  for (final (filtro, rotulo) in const [
                    (FiltroGaleria.tudo, 'Tudo'),
                    (FiltroGaleria.publicos, 'Públicos'),
                    (FiltroGaleria.privados, 'Privados'),
                  ])
                    ChipOpcao(
                      rotulo: rotulo,
                      selecionado: estado.filtro == filtro,
                      onTap: () => onFiltrar(filtro),
                    ),
                ],
              ),
              const SizedBox(height: FutLikeSpaces.s12),
              GridView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: estado.visiveis.length,
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: GaleriaScreen._colunas,
                  mainAxisSpacing: FutLikeSpaces.s6,
                  crossAxisSpacing: FutLikeSpaces.s6,
                  mainAxisExtent: FutLikeSizes.itemGaleria,
                ),
                itemBuilder: (context, i) {
                  final item = estado.visiveis[i];
                  return ItemGaleriaTile(
                    item: item,
                    onTap: () => onAbrir(item),
                  );
                },
              ),
              const SizedBox(height: FutLikeSpaces.s12),
              CartaoSuperficie(
                raio: FutLikeRadii.campo,
                padding: const EdgeInsets.symmetric(
                  horizontal: FutLikeSpaces.s12,
                  vertical: FutLikeSpaces.s10,
                ),
                child: Row(
                  children: [
                    const FutLikeIcon(
                      FutLikeIcone.olho,
                      tamanho: FutLikeSizes.iconePequeno,
                      cor: FutLikeDarkColors.neon,
                    ),
                    const SizedBox(width: FutLikeSpaces.s8),
                    Expanded(
                      child: Text(
                        'Só os itens públicos aparecem no seu perfil e na '
                        'busca.',
                        style: FutLikeDarkFonts.rotulo.copyWith(
                          color: FutLikeDarkColors.texto,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

/// Botão "Adicionar" do topo da galeria: contorno neon, 40 dp.
class _BotaoAdicionar extends StatelessWidget {
  const _BotaoAdicionar({required this.onPressed});

  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return OutlinedButton.icon(
      onPressed: onPressed,
      icon: const FutLikeIcon(
        FutLikeIcone.adicionarMidia,
        tamanho: FutLikeSizes.iconeMedio,
        cor: FutLikeDarkColors.neon,
      ),
      label: const Text('Adicionar'),
      style: OutlinedButton.styleFrom(
        foregroundColor: FutLikeDarkColors.texto,
        minimumSize: const Size(0, FutLikeSizes.botaoMedio),
        padding: const EdgeInsets.only(
          left: FutLikeSpaces.s12,
          right: FutLikeSpaces.s14,
        ),
        side: const BorderSide(color: FutLikeDarkColors.neon, width: 2),
        shape: const StadiumBorder(),
        textStyle: FutLikeDarkFonts.chip,
      ),
    );
  }
}
