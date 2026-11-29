/// Grupo de modalidades do catálogo de treinos.
enum GrupoModalidade {
  tecnico('Técnico'),
  fisico('Físico'),
  tatico('Tático'),
  goleiro('Goleiro'),
  recuperacao('Recuperação');

  const GrupoModalidade(this.nome);

  final String nome;
}

/// As 12 modalidades de treino do Figma ("Recorte / tecnico-passe" ...).
enum Modalidade {
  passe('Passe', GrupoModalidade.tecnico),
  drible('Drible', GrupoModalidade.tecnico),
  finalizacao('Finalização', GrupoModalidade.tecnico),
  dominio('Domínio', GrupoModalidade.tecnico),
  velocidade('Velocidade', GrupoModalidade.fisico),
  resistencia('Resistência', GrupoModalidade.fisico),
  forca('Força', GrupoModalidade.fisico),
  posicionamento('Posicionamento', GrupoModalidade.tatico),
  visaoDeJogo('Visão de jogo', GrupoModalidade.tatico),
  defesa('Defesa', GrupoModalidade.goleiro),
  alongamento('Alongamento', GrupoModalidade.recuperacao),
  mobilidade('Mobilidade', GrupoModalidade.recuperacao);

  const Modalidade(this.nome, this.grupo);

  final String nome;
  final GrupoModalidade grupo;
}

enum Intensidade { leve, moderada, intensa }

/// Treino registrado pelo atleta.
class RegistroTreino {
  const RegistroTreino({
    required this.atletaId,
    required this.modalidade,
    required this.data,
    required this.duracao,
    required this.intensidade,
    required this.pontos,
  });

  final String atletaId;
  final Modalidade modalidade;
  final DateTime data;
  final Duration duracao;
  final Intensidade intensidade;
  final int pontos;
}

/// Noite de sono registrada. Conta no dia em que o atleta acordou.
class RegistroSono {
  const RegistroSono({
    required this.atletaId,
    required this.dormiuAs,
    required this.acordouAs,
    required this.pontos,
  });

  final String atletaId;
  final DateTime dormiuAs;
  final DateTime acordouAs;
  final int pontos;

  Duration get duracao => acordouAs.difference(dormiuAs);
}

enum Refeicao {
  cafeDaManha('Café da manhã'),
  lancheDaManha('Lanche da manhã'),
  almoco('Almoço'),
  lancheDaTarde('Lanche da tarde'),
  jantar('Jantar');

  const Refeicao(this.nome);

  final String nome;
}

enum AvaliacaoAlimentacao { equilibrada, bemOuMenos, poucoSaudavel }

/// Alimentação registrada num dia.
class RegistroAlimentacao {
  const RegistroAlimentacao({
    required this.atletaId,
    required this.data,
    required this.refeicoes,
    required this.avaliacao,
    required this.pontos,
  });

  final String atletaId;
  final DateTime data;
  final Set<Refeicao> refeicoes;
  final AvaliacaoAlimentacao avaliacao;
  final int pontos;
}

/// Pontos ganhos num dia.
class PontosDia {
  const PontosDia({required this.dia, required this.pontos});

  final DateTime dia;
  final int pontos;
}
