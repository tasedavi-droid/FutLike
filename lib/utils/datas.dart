/// Auxiliares de data em português, sem depender de pacote de
/// internacionalização.
library;

const _diasCurtos = ['Seg', 'Ter', 'Qua', 'Qui', 'Sex', 'Sáb', 'Dom'];
const _mesesCurtos = [
  'jan',
  'fev',
  'mar',
  'abr',
  'mai',
  'jun',
  'jul',
  'ago',
  'set',
  'out',
  'nov',
  'dez',
];

/// A data sem a hora (meia-noite do mesmo dia).
DateTime somenteData(DateTime data) =>
    DateTime(data.year, data.month, data.day);

bool mesmoDia(DateTime a, DateTime b) =>
    a.year == b.year && a.month == b.month && a.day == b.day;

/// Segunda-feira da semana de [data], à meia-noite. A semana vai de
/// segunda a domingo.
DateTime inicioDaSemana(DateTime data) {
  final dia = somenteData(data);
  return DateTime(dia.year, dia.month, dia.day - (dia.weekday - 1));
}

/// Dia da semana abreviado: "Sáb".
String diaDaSemanaCurto(DateTime data) => _diasCurtos[data.weekday - 1];

/// Mês abreviado em minúsculas: "nov".
String mesCurto(DateTime data) => _mesesCurtos[data.month - 1];

/// Dia e mês: "6 nov".
String diaEMes(DateTime data) => '${data.day} ${mesCurto(data)}';

/// Hora no formato do Figma: "22:00", "6:00".
String horaCurta(DateTime data) =>
    '${data.hour}:${data.minute.toString().padLeft(2, '0')}';

/// Duração em horas: "8h", "7h30".
String duracaoEmHoras(Duration duracao) {
  final horas = duracao.inMinutes ~/ 60;
  final minutos = duracao.inMinutes % 60;
  return minutos == 0
      ? '${horas}h'
      : '${horas}h${minutos.toString().padLeft(2, '0')}';
}

/// Duração de vídeo: "1:05".
String duracaoDeVideo(Duration duracao) {
  final minutos = duracao.inMinutes;
  final segundos = duracao.inSeconds % 60;
  return '$minutos:${segundos.toString().padLeft(2, '0')}';
}
