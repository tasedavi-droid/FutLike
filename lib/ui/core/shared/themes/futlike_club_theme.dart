import 'package:flutter/material.dart';

/// Cores que mudam conforme o clube do atleta.
///
/// Espelha os modos de "Tema do clube" do Figma. Fica registrado como
/// `ThemeExtension` no `ThemeData`, e telas e widgets leem as cores com
/// `FutLikeClubTheme.of(context)`.
@immutable
class FutLikeClubTheme extends ThemeExtension<FutLikeClubTheme> {
  const FutLikeClubTheme({
    required this.marca,
    required this.marcaEscura,
    required this.papel,
    required this.celulaVazia,
    required this.filete,
  });

  /// `cor/marca`: cor principal do clube.
  final Color marca;

  /// `cor/marca-escura`: faixas e barras superiores.
  final Color marcaEscura;

  /// `cor/papel`: fundo das telas, campos e linhas de tabela.
  final Color papel;

  /// `cor/celula-vazia`: célula de tabela sem valor.
  final Color celulaVazia;

  /// `cor/filete`: separadores entre linhas de tabela e divisores.
  final Color filete;

  /// Tema "Estrela do Vale" (verde) do Figma.
  static const verde = FutLikeClubTheme(
    marca: Color(0xFF1F7A3D),
    marcaEscura: Color(0xFF16602F),
    papel: Color(0xFFF4F7F2),
    celulaVazia: Color(0xFFE9EEE6),
    filete: Color(0xFFC7CFC6),
  );

  /// Tema "Clube azul" do Figma.
  static const azul = FutLikeClubTheme(
    marca: Color(0xFF1B4FA8),
    marcaEscura: Color(0xFF143A7E),
    papel: Color(0xFFF3F6FA),
    celulaVazia: Color(0xFFE6ECF4),
    filete: Color(0xFFC5CEDA),
  );

  /// Tema "Clube vinho" do Figma.
  static const vinho = FutLikeClubTheme(
    marca: Color(0xFF8E1B3A),
    marcaEscura: Color(0xFF6B1229),
    papel: Color(0xFFFAF4F5),
    celulaVazia: Color(0xFFF0E6E8),
    filete: Color(0xFFD7C8CB),
  );

  /// Tema do clube atual; usa o verde quando o `ThemeData` não tem um.
  static FutLikeClubTheme of(BuildContext context) =>
      Theme.of(context).extension<FutLikeClubTheme>() ?? verde;

  @override
  FutLikeClubTheme copyWith({
    Color? marca,
    Color? marcaEscura,
    Color? papel,
    Color? celulaVazia,
    Color? filete,
  }) {
    return FutLikeClubTheme(
      marca: marca ?? this.marca,
      marcaEscura: marcaEscura ?? this.marcaEscura,
      papel: papel ?? this.papel,
      celulaVazia: celulaVazia ?? this.celulaVazia,
      filete: filete ?? this.filete,
    );
  }

  @override
  FutLikeClubTheme lerp(FutLikeClubTheme? other, double t) {
    if (other == null) return this;
    return FutLikeClubTheme(
      marca: Color.lerp(marca, other.marca, t)!,
      marcaEscura: Color.lerp(marcaEscura, other.marcaEscura, t)!,
      papel: Color.lerp(papel, other.papel, t)!,
      celulaVazia: Color.lerp(celulaVazia, other.celulaVazia, t)!,
      filete: Color.lerp(filete, other.filete, t)!,
    );
  }
}
