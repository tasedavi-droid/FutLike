/// Dados de exemplo dos repositórios em memória, tirados das telas do
/// Figma. Saem quando houver backend.
library;

import '../../models/atleta.dart';
import '../../models/atributo.dart';
import '../../models/clube.dart';
import '../../models/item_galeria.dart';

abstract final class DadosExemplo {
  static const estrelaDoVale = Clube(
    id: 'estrela-do-vale',
    nome: 'Estrela do Vale',
    sigla: 'EV',
    cor: CorClube.verde,
  );

  static const serraAzul = Clube(
    id: 'serra-azul',
    nome: 'Serra Azul FC',
    sigla: 'SA',
    cor: CorClube.azul,
  );

  static const vilaRubra = Clube(
    id: 'vila-rubra',
    nome: 'Vila Rubra FC',
    sigla: 'VR',
    cor: CorClube.vinho,
  );

  static const pietro = Atleta(
    id: 'pietro-dan',
    nome: 'Pietro',
    sobrenome: 'Dan',
    posicao: Posicao.zagueiro,
    categoria: 'Sub-10',
    numeroCamisa: 4,
    peDominante: PeDominante.direito,
    nivel: 72,
    clube: estrelaDoVale,
  );

  static const atletas = [
    pietro,
    Atleta(
      id: 'lucas-andrade',
      nome: 'Lucas',
      sobrenome: 'Andrade',
      posicao: Posicao.atacante,
      categoria: 'Sub-10',
      numeroCamisa: 9,
      peDominante: PeDominante.direito,
      nivel: 70,
      clube: estrelaDoVale,
    ),
    Atleta(
      id: 'caio-lima',
      nome: 'Caio',
      sobrenome: 'Lima',
      posicao: Posicao.zagueiro,
      categoria: 'Sub-10',
      numeroCamisa: 3,
      peDominante: PeDominante.esquerdo,
      nivel: 66,
      clube: estrelaDoVale,
    ),
    Atleta(
      id: 'enzo-ribeiro',
      nome: 'Enzo',
      sobrenome: 'Ribeiro',
      posicao: Posicao.meioCampo,
      categoria: 'Sub-10',
      numeroCamisa: 8,
      peDominante: PeDominante.direito,
      nivel: 68,
      clube: serraAzul,
    ),
    Atleta(
      id: 'theo-martins',
      nome: 'Théo',
      sobrenome: 'Martins',
      posicao: Posicao.lateral,
      categoria: 'Sub-11',
      numeroCamisa: 2,
      peDominante: PeDominante.esquerdo,
      nivel: 71,
      clube: vilaRubra,
    ),
  ];

  static const atributosPietro = {
    Atributo.marcacao: 82,
    Atributo.passe: 78,
    Atributo.visao: 75,
    Atributo.velocidade: 74,
    Atributo.forca: 70,
    Atributo.finalizacao: 58,
  };

  static const pontosLivresPietro = 5;

  static const vistosPorPietro = ['enzo-ribeiro', 'theo-martins'];

  static const _pastaExemplos = 'assets/images/exemplos';

  static final galeriaPietro = [
    ItemGaleria(
      id: 'chuteiras',
      atletaId: pietro.id,
      tipo: TipoMidia.foto,
      titulo: 'Chuteiras do jogo',
      enviadoEm: DateTime(2026, 11, 8),
      publico: true,
      imagem: '$_pastaExemplos/galeria_chuteiras.jpg',
    ),
    ItemGaleria(
      id: 'camisa-4',
      atletaId: pietro.id,
      tipo: TipoMidia.foto,
      titulo: 'Camisa 4',
      enviadoEm: DateTime(2026, 11, 7),
      publico: true,
      imagem: '$_pastaExemplos/galeria_camisa_4.jpg',
    ),
    ItemGaleria(
      id: 'gol-no-treino',
      atletaId: pietro.id,
      tipo: TipoMidia.video,
      titulo: 'Gol no treino',
      enviadoEm: DateTime(2026, 11, 7),
      publico: true,
      imagem: '$_pastaExemplos/galeria_gol.jpg',
      duracao: const Duration(seconds: 18),
    ),
    ItemGaleria(
      id: 'treino-de-cones',
      atletaId: pietro.id,
      tipo: TipoMidia.video,
      titulo: 'Treino de cones',
      enviadoEm: DateTime(2026, 11, 6),
      publico: false,
      imagem: '$_pastaExemplos/galeria_cones.jpg',
      duracao: const Duration(minutes: 1, seconds: 5),
    ),
    ItemGaleria(
      id: 'vestiario',
      atletaId: pietro.id,
      tipo: TipoMidia.foto,
      titulo: 'Vestiário',
      enviadoEm: DateTime(2026, 11, 5),
      publico: false,
      imagem: '$_pastaExemplos/galeria_vestiario.jpg',
    ),
    ItemGaleria(
      id: 'treino-ao-por-do-sol',
      atletaId: pietro.id,
      tipo: TipoMidia.foto,
      titulo: 'Treino ao pôr do sol',
      enviadoEm: DateTime(2026, 11, 4),
      publico: true,
      imagem: '$_pastaExemplos/galeria_por_do_sol.jpg',
    ),
  ];
}
