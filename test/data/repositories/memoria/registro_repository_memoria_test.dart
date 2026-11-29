import 'package:flutter_test/flutter_test.dart';
import 'package:futlike/data/models/registros.dart';
import 'package:futlike/data/repositories/memoria/registro_repository_memoria.dart';

void main() {
  const atleta = 'pietro-dan';
  // Domingo, 8 de novembro de 2026.
  final domingo = DateTime(2026, 11, 8);

  RegistroTreino treino(DateTime data, int pontos) => RegistroTreino(
    atletaId: atleta,
    modalidade: Modalidade.passe,
    data: data,
    duracao: const Duration(minutes: 60),
    intensidade: Intensidade.moderada,
    pontos: pontos,
  );

  test('pontos do dia somam treino, sono e alimentação daquele dia', () async {
    final repositorio = RegistroRepositoryMemoria();
    await repositorio.salvarTreino(treino(DateTime(2026, 11, 8, 18), 8));
    await repositorio.salvarSono(
      RegistroSono(
        atletaId: atleta,
        dormiuAs: DateTime(2026, 11, 7, 22),
        acordouAs: DateTime(2026, 11, 8, 6),
        pontos: 6,
      ),
    );
    await repositorio.salvarAlimentacao(
      RegistroAlimentacao(
        atletaId: atleta,
        data: DateTime(2026, 11, 8),
        refeicoes: const {Refeicao.almoco},
        avaliacao: AvaliacaoAlimentacao.equilibrada,
        pontos: 5,
      ),
    );
    await repositorio.salvarTreino(treino(DateTime(2026, 11, 7, 18), 10));

    expect(await repositorio.pontosDoDia(atleta, domingo), 19);
  });

  test('sono conta no dia em que o atleta acordou', () async {
    final repositorio = RegistroRepositoryMemoria();
    await repositorio.salvarSono(
      RegistroSono(
        atletaId: atleta,
        dormiuAs: DateTime(2026, 11, 7, 22),
        acordouAs: DateTime(2026, 11, 8, 6),
        pontos: 6,
      ),
    );

    expect(await repositorio.pontosDoDia(atleta, DateTime(2026, 11, 7)), 0);
    expect(await repositorio.pontosDoDia(atleta, domingo), 6);
  });

  test(
    'pontos da semana vão de segunda a domingo e ignoram outra semana',
    () async {
      final repositorio = RegistroRepositoryMemoria();
      await repositorio.salvarTreino(treino(DateTime(2026, 11, 2), 10));
      await repositorio.salvarTreino(treino(domingo, 14));
      await repositorio.salvarTreino(treino(DateTime(2026, 11, 9), 99));

      final semana = await repositorio.pontosDaSemana(atleta, domingo);

      expect(semana.map((d) => d.dia.day), [2, 3, 4, 5, 6, 7, 8]);
      expect(semana.map((d) => d.pontos), [10, 0, 0, 0, 0, 0, 14]);
    },
  );
}
