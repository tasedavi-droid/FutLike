import 'package:flutter/material.dart';

import 'futlike_club_theme.dart';
import 'futlike_colors.dart';
import 'futlike_dark_colors.dart';
import 'futlike_dark_fonts.dart';
import 'futlike_fonts.dart';
import 'futlike_spaces.dart';

/// `ThemeData` do app.
///
/// `escuro()` é o tema em uso (direção escura, neon). `light(clube)` é o
/// tema da primeira direção (clara, por clube), mantido como referência.
abstract final class FutLikeTheme {
  static ThemeData light([FutLikeClubTheme clube = FutLikeClubTheme.verde]) {
    final esquema = ColorScheme(
      brightness: Brightness.light,
      primary: clube.marca,
      onPrimary: FutLikeColors.sobreMarca,
      primaryContainer: clube.marcaEscura,
      onPrimaryContainer: FutLikeColors.sobreMarca,
      secondary: FutLikeColors.destaque,
      onSecondary: FutLikeColors.sobreDestaque,
      error: FutLikeColors.erro,
      onError: FutLikeColors.sobreMarca,
      surface: clube.papel,
      onSurface: FutLikeColors.tinta,
      onSurfaceVariant: FutLikeColors.tintaSuave,
      outline: FutLikeColors.tintaSuave,
      outlineVariant: clube.filete,
    );

    return ThemeData(
      useMaterial3: true,
      colorScheme: esquema,
      scaffoldBackgroundColor: clube.papel,
      fontFamily: FutLikeFonts.familiaCorpo,
      textTheme:
          const TextTheme(
            displayLarge: FutLikeFonts.numeroNivel,
            headlineLarge: FutLikeFonts.tituloNome,
            headlineMedium: FutLikeFonts.tituloOnboarding,
            headlineSmall: FutLikeFonts.tituloPagina,
            titleMedium: FutLikeFonts.corpoForte,
            titleSmall: FutLikeFonts.secao,
            bodyLarge: FutLikeFonts.corpoForte,
            bodyMedium: FutLikeFonts.corpo,
            bodySmall: FutLikeFonts.rotulo,
            labelLarge: FutLikeFonts.corpoForte,
            labelSmall: FutLikeFonts.rotulo,
          ).apply(
            bodyColor: FutLikeColors.tinta,
            displayColor: FutLikeColors.tinta,
          ),
      iconTheme: const IconThemeData(color: FutLikeColors.tinta),
      dividerTheme: DividerThemeData(color: clube.filete),
      textSelectionTheme: TextSelectionThemeData(
        cursorColor: FutLikeColors.tinta,
        selectionColor: clube.filete,
        selectionHandleColor: clube.marca,
      ),
      extensions: [clube],
    );
  }

  /// Tema da direção escura (neon), a direção escolhida pelo cliente.
  ///
  /// Configura os componentes do Material que as telas usam direto (campo
  /// de texto, folha inferior, snackbar, divisor) com os valores do Figma.
  static ThemeData escuro() {
    const esquema = ColorScheme(
      brightness: Brightness.dark,
      primary: FutLikeDarkColors.neon,
      onPrimary: FutLikeDarkColors.sobreNeon,
      secondary: FutLikeDarkColors.amarelo,
      onSecondary: FutLikeDarkColors.fundo,
      error: FutLikeDarkColors.erro,
      onError: FutLikeDarkColors.texto,
      surface: FutLikeDarkColors.fundo,
      onSurface: FutLikeDarkColors.texto,
      onSurfaceVariant: FutLikeDarkColors.textoSuave,
      surfaceContainerLowest: FutLikeDarkColors.fundo,
      surfaceContainerLow: FutLikeDarkColors.superficie,
      surfaceContainer: FutLikeDarkColors.superficie,
      surfaceContainerHigh: FutLikeDarkColors.superficie2,
      surfaceContainerHighest: FutLikeDarkColors.superficie2,
      outline: FutLikeDarkColors.borda,
      outlineVariant: FutLikeDarkColors.borda,
    );

    const bordaCampo = OutlineInputBorder(
      borderRadius: BorderRadius.all(Radius.circular(FutLikeRadii.campo)),
      borderSide: BorderSide(color: FutLikeDarkColors.borda, width: 1.5),
    );

    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.dark,
      colorScheme: esquema,
      scaffoldBackgroundColor: FutLikeDarkColors.fundo,
      fontFamily: FutLikeFonts.familiaCorpo,
      textTheme:
          const TextTheme(
            headlineLarge: FutLikeDarkFonts.nomeAtleta,
            headlineSmall: FutLikeDarkFonts.tituloFormulario,
            titleMedium: FutLikeDarkFonts.tituloCartao,
            bodyLarge: FutLikeDarkFonts.campo,
            bodyMedium: FutLikeDarkFonts.corpo,
            bodySmall: FutLikeDarkFonts.auxiliar,
            labelLarge: FutLikeDarkFonts.botao,
            labelMedium: FutLikeDarkFonts.rotuloForte,
            labelSmall: FutLikeDarkFonts.rotulo,
          ).apply(
            bodyColor: FutLikeDarkColors.texto,
            displayColor: FutLikeDarkColors.texto,
          ),
      iconTheme: const IconThemeData(color: FutLikeDarkColors.texto),
      dividerTheme: const DividerThemeData(
        color: FutLikeDarkColors.borda,
        thickness: 1,
        space: 1,
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: FutLikeDarkColors.fundo,
        hintStyle: FutLikeDarkFonts.campo.copyWith(
          color: FutLikeDarkColors.textoSuave,
        ),
        contentPadding: const EdgeInsets.symmetric(
          horizontal: FutLikeSpaces.s16,
          vertical: FutLikeSpaces.s16,
        ),
        border: bordaCampo,
        enabledBorder: bordaCampo,
        focusedBorder: bordaCampo.copyWith(
          borderSide: const BorderSide(
            color: FutLikeDarkColors.neon,
            width: 1.5,
          ),
        ),
        errorBorder: bordaCampo.copyWith(
          borderSide: const BorderSide(
            color: FutLikeDarkColors.erro,
            width: 1.5,
          ),
        ),
        focusedErrorBorder: bordaCampo.copyWith(
          borderSide: const BorderSide(
            color: FutLikeDarkColors.erro,
            width: 1.5,
          ),
        ),
      ),
      bottomSheetTheme: const BottomSheetThemeData(
        backgroundColor: FutLikeDarkColors.superficie,
        modalBackgroundColor: FutLikeDarkColors.superficie,
        modalBarrierColor: FutLikeDarkColors.fundo,
        showDragHandle: true,
        dragHandleColor: FutLikeDarkColors.textoSuave,
        dragHandleSize: Size(40, 4),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(
            top: Radius.circular(FutLikeRadii.folhaInferior),
          ),
        ),
      ),
      switchTheme: SwitchThemeData(
        thumbColor: WidgetStateProperty.resolveWith(
          (estados) => estados.contains(WidgetState.selected)
              ? FutLikeDarkColors.sobreNeon
              : FutLikeDarkColors.textoSuave,
        ),
        trackColor: WidgetStateProperty.resolveWith(
          (estados) => estados.contains(WidgetState.selected)
              ? FutLikeDarkColors.neon
              : FutLikeDarkColors.superficie2,
        ),
        trackOutlineColor: WidgetStateProperty.resolveWith(
          (estados) => estados.contains(WidgetState.selected)
              ? FutLikeDarkColors.neon
              : FutLikeDarkColors.borda,
        ),
      ),
      dialogTheme: const DialogThemeData(
        backgroundColor: FutLikeDarkColors.superficie,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.all(Radius.circular(FutLikeRadii.folha)),
        ),
      ),
      timePickerTheme: const TimePickerThemeData(
        backgroundColor: FutLikeDarkColors.superficie,
      ),
      datePickerTheme: const DatePickerThemeData(
        backgroundColor: FutLikeDarkColors.superficie,
      ),
      snackBarTheme: SnackBarThemeData(
        behavior: SnackBarBehavior.floating,
        backgroundColor: FutLikeDarkColors.superficie2,
        contentTextStyle: FutLikeDarkFonts.auxiliar.copyWith(
          color: FutLikeDarkColors.texto,
        ),
        actionTextColor: FutLikeDarkColors.neon,
      ),
      progressIndicatorTheme: const ProgressIndicatorThemeData(
        color: FutLikeDarkColors.neon,
        linearTrackColor: FutLikeDarkColors.borda,
      ),
      textSelectionTheme: const TextSelectionThemeData(
        cursorColor: FutLikeDarkColors.neon,
        selectionColor: FutLikeDarkColors.borda,
        selectionHandleColor: FutLikeDarkColors.neon,
      ),
    );
  }
}
