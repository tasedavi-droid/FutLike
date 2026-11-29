import 'package:flutter_test/flutter_test.dart';
import 'package:futlike/utils/datas.dart';

void main() {
  group('inicioDaSemana', () {
    test('domingo pertence à semana que começou na segunda anterior', () {
      expect(inicioDaSemana(DateTime(2026, 11, 8, 23)), DateTime(2026, 11, 2));
    });

    test('segunda é o próprio início da semana', () {
      expect(inicioDaSemana(DateTime(2026, 11, 2, 7)), DateTime(2026, 11, 2));
    });

    test('semana que atravessa a virada do mês volta para o mês anterior', () {
      expect(inicioDaSemana(DateTime(2026, 12, 3)), DateTime(2026, 11, 30));
    });
  });

  group('duracaoEmHoras', () {
    test('horas cheias não mostram minutos', () {
      expect(duracaoEmHoras(const Duration(hours: 8)), '8h');
    });

    test('minutos aparecem com dois dígitos', () {
      expect(duracaoEmHoras(const Duration(hours: 7, minutes: 5)), '7h05');
    });
  });
}
