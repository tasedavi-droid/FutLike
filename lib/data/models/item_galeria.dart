enum TipoMidia { foto, video }

/// Foto ou vídeo da galeria de um atleta. Cada atleta tem a própria
/// galeria e escolhe a visibilidade de cada item.
class ItemGaleria {
  const ItemGaleria({
    required this.id,
    required this.atletaId,
    required this.tipo,
    required this.titulo,
    required this.enviadoEm,
    required this.publico,
    required this.imagem,
    this.duracao,
  });

  final String id;
  final String atletaId;
  final TipoMidia tipo;
  final String titulo;
  final DateTime enviadoEm;

  /// Itens públicos aparecem no perfil público e na busca.
  final bool publico;

  /// Caminho da imagem (miniatura do vídeo, no caso de vídeo).
  final String imagem;

  /// Só para vídeo.
  final Duration? duracao;

  ItemGaleria copyWith({bool? publico}) {
    return ItemGaleria(
      id: id,
      atletaId: atletaId,
      tipo: tipo,
      titulo: titulo,
      enviadoEm: enviadoEm,
      publico: publico ?? this.publico,
      imagem: imagem,
      duracao: duracao,
    );
  }
}
