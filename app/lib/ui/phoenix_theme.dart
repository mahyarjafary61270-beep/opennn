import 'package:material_ui/material_ui.dart';

import 'widgets.dart' show languageFont;

/// The signature of the app's maker, shown in the sidebar, welcome and about.
const phoenixCredit = 'ساخته شده توسط مهیار';

/// The Phoenix VPN palette: obsidian night, molten gold, ember and teal.
abstract final class PhoenixColors {
  static const obsidian = Color(0xFF070A14);
  static const midnight = Color(0xFF0C1120);
  static const navy = Color(0xFF131B33);
  static const gold = Color(0xFFF4B740);
  static const goldLight = Color(0xFFFFDC92);
  static const amber = Color(0xFFFF9A3D);
  static const ember = Color(0xFFFF7048);
  static const teal = Color(0xFF2ED3C6);
  static const emerald = Color(0xFF3CD69B);
  static const coral = Color(0xFFFF6B6B);
  static const cream = Color(0xFFF8F2E6);
  static const mist = Color(0xFFA8B0C6);
  static const ink = Color(0xFF231A10);
  static const ivory = Color(0xFFFBF6EC);
}

/// The app's theme: glass, dusk and gold in the dark, warm ivory in the light.
ThemeData phoenixTheme(Brightness brightness, Locale locale) {
  final dark = brightness == Brightness.dark;
  final font = languageFont(locale.languageCode);
  final scheme = dark
      ? ColorScheme.fromSeed(
          seedColor: PhoenixColors.gold,
          brightness: Brightness.dark,
        ).copyWith(
          primary: PhoenixColors.gold,
          onPrimary: const Color(0xFF2B1C00),
          primaryContainer: const Color(0xFF5C3F05),
          onPrimaryContainer: const Color(0xFFFFE3AC),
          secondary: PhoenixColors.teal,
          onSecondary: const Color(0xFF00201D),
          secondaryContainer: const Color(0xFF3B2B0D),
          onSecondaryContainer: const Color(0xFFFFE2A8),
          tertiary: const Color(0xFFFF8A65),
          onTertiary: const Color(0xFF3A0B00),
          tertiaryContainer: const Color(0xFF5E220C),
          onTertiaryContainer: const Color(0xFFFFDAD0),
          error: PhoenixColors.coral,
          onError: const Color(0xFF3B0909),
          errorContainer: const Color(0xFF5E1515),
          onErrorContainer: const Color(0xFFFFDAD6),
          surface: const Color(0xFF0B0F1C),
          onSurface: PhoenixColors.cream,
          onSurfaceVariant: PhoenixColors.mist,
          surfaceContainerLowest: const Color(0xFF060810),
          surfaceContainerLow: const Color(0xFF0E1322),
          surfaceContainer: const Color(0xFF121829),
          surfaceContainerHigh: const Color(0xFF182034),
          surfaceContainerHighest: const Color(0xFF1F2940),
          outline: const Color(0xFF4A5570),
          outlineVariant: const Color(0xFF28324B),
          inverseSurface: PhoenixColors.cream,
          onInverseSurface: const Color(0xFF17110A),
          inversePrimary: const Color(0xFF7A5200),
          shadow: Colors.black,
        )
      : ColorScheme.fromSeed(
          seedColor: PhoenixColors.gold,
          brightness: Brightness.light,
        ).copyWith(
          primary: const Color(0xFFA66200),
          onPrimary: Colors.white,
          primaryContainer: const Color(0xFFFFE2A8),
          onPrimaryContainer: const Color(0xFF331E00),
          secondary: const Color(0xFF0E8F86),
          onSecondary: Colors.white,
          secondaryContainer: const Color(0xFFFFE7C2),
          onSecondaryContainer: const Color(0xFF3E2A00),
          tertiary: const Color(0xFFC2542C),
          onTertiary: Colors.white,
          tertiaryContainer: const Color(0xFFFFDAD0),
          onTertiaryContainer: const Color(0xFF3D0B00),
          error: const Color(0xFFBA1A1A),
          onError: Colors.white,
          errorContainer: const Color(0xFFFFDAD6),
          onErrorContainer: const Color(0xFF410002),
          surface: PhoenixColors.ivory,
          onSurface: PhoenixColors.ink,
          onSurfaceVariant: const Color(0xFF6D6355),
          surfaceContainerLowest: Colors.white,
          surfaceContainerLow: const Color(0xFFFFFAF2),
          surfaceContainer: const Color(0xFFF7EFE2),
          surfaceContainerHigh: const Color(0xFFF1E7D7),
          surfaceContainerHighest: const Color(0xFFEADDC8),
          outline: const Color(0xFF8E8270),
          outlineVariant: const Color(0xFFE2D6C2),
          inverseSurface: const Color(0xFF33291C),
          onInverseSurface: const Color(0xFFFAF1E3),
          inversePrimary: PhoenixColors.goldLight,
          shadow: const Color(0xFF3B2A12),
        );

  final base = ThemeData(
    brightness: brightness,
    colorScheme: scheme,
    fontFamily: font,
    useMaterial3: true,
  );

  TextStyle? shaped(TextStyle? style, FontWeight weight, {double? spacing}) =>
      style?.copyWith(
        fontWeight: weight,
        letterSpacing: spacing,
        color: scheme.onSurface,
      );

  final textTheme = base.textTheme
      .apply(bodyColor: scheme.onSurface, displayColor: scheme.onSurface)
      .copyWith(
        displaySmall: shaped(base.textTheme.displaySmall, FontWeight.w800, spacing: -0.8),
        headlineMedium: shaped(base.textTheme.headlineMedium, FontWeight.w800, spacing: -0.6),
        headlineSmall: shaped(base.textTheme.headlineSmall, FontWeight.w800, spacing: -0.3),
        titleLarge: shaped(base.textTheme.titleLarge, FontWeight.w800, spacing: -0.2),
        titleMedium: shaped(base.textTheme.titleMedium, FontWeight.w700),
        titleSmall: shaped(base.textTheme.titleSmall, FontWeight.w700),
        bodyLarge: shaped(base.textTheme.bodyLarge, FontWeight.w500),
        bodyMedium: shaped(base.textTheme.bodyMedium, FontWeight.w500),
        labelLarge: shaped(base.textTheme.labelLarge, FontWeight.w700, spacing: 0.2),
        labelMedium: shaped(base.textTheme.labelMedium, FontWeight.w600),
        labelSmall: shaped(
          base.textTheme.labelSmall,
          FontWeight.w700,
          spacing: 0.9,
        )?.copyWith(color: scheme.onSurfaceVariant),
      );

  final cardColor = dark ? const Color(0xD9121829) : const Color(0xEFFFFFFF);
  final cardBorder = dark
      ? PhoenixColors.gold.withValues(alpha: 0.16)
      : const Color(0x33B8862F);
  final buttonShape = RoundedRectangleBorder(
    borderRadius: BorderRadius.circular(14),
  );
  final buttonText = TextStyle(
    fontFamily: font,
    fontWeight: FontWeight.w700,
    letterSpacing: 0.1,
  );

  return base.copyWith(
    scaffoldBackgroundColor: dark ? PhoenixColors.obsidian : PhoenixColors.ivory,
    textTheme: textTheme,
    cardTheme: CardThemeData(
      elevation: 0,
      color: cardColor,
      surfaceTintColor: Colors.transparent,
      shadowColor: Colors.black.withValues(alpha: dark ? 0.45 : 0.12),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(22),
        side: BorderSide(color: cardBorder),
      ),
    ),
    dividerTheme: DividerThemeData(
      color: scheme.outlineVariant.withValues(alpha: dark ? 0.7 : 1),
      thickness: 1,
      space: 16,
    ),
    navigationRailTheme: NavigationRailThemeData(
      backgroundColor: Colors.transparent,
      indicatorColor: dark
          ? PhoenixColors.gold.withValues(alpha: 0.16)
          : const Color(0x33E0A22E),
      indicatorShape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(14),
      ),
      selectedLabelTextStyle: textTheme.labelLarge?.copyWith(
        fontSize: 15,
        fontWeight: FontWeight.w700,
        color: dark ? PhoenixColors.goldLight : const Color(0xFF3D2A08),
      ),
      unselectedLabelTextStyle: textTheme.labelLarge?.copyWith(
        fontSize: 15,
        fontWeight: FontWeight.w600,
        color: scheme.onSurfaceVariant,
      ),
      selectedIconTheme: IconThemeData(
        size: 23,
        color: dark ? PhoenixColors.gold : const Color(0xFF8A5300),
      ),
      unselectedIconTheme: IconThemeData(
        size: 23,
        color: scheme.onSurfaceVariant,
      ),
    ),
    filledButtonTheme: FilledButtonThemeData(
      style: FilledButton.styleFrom(
        backgroundColor: dark ? PhoenixColors.gold : const Color(0xFFA66200),
        foregroundColor: dark ? const Color(0xFF2B1C00) : Colors.white,
        disabledBackgroundColor: scheme.surfaceContainerHighest,
        disabledForegroundColor: scheme.onSurfaceVariant,
        elevation: 0,
        minimumSize: const Size(64, 46),
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
        shape: buttonShape,
        textStyle: buttonText,
      ),
    ),
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: dark ? const Color(0xFF1B2338) : Colors.white,
        foregroundColor: scheme.onSurface,
        elevation: 0,
        minimumSize: const Size(64, 46),
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
        shape: buttonShape,
        textStyle: buttonText,
      ),
    ),
    outlinedButtonTheme: OutlinedButtonThemeData(
      style: OutlinedButton.styleFrom(
        foregroundColor: dark ? PhoenixColors.goldLight : const Color(0xFF7A4A00),
        side: BorderSide(
          color: (dark ? PhoenixColors.gold : const Color(0xFFB8862F)).withValues(
            alpha: 0.45,
          ),
        ),
        minimumSize: const Size(64, 44),
        padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 12),
        shape: buttonShape,
        textStyle: buttonText,
      ),
    ),
    textButtonTheme: TextButtonThemeData(
      style: TextButton.styleFrom(
        foregroundColor: dark ? PhoenixColors.gold : const Color(0xFF8A5300),
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
        shape: buttonShape,
        textStyle: buttonText,
      ),
    ),
    inputDecorationTheme: InputDecorationThemeData(
      filled: true,
      fillColor: dark
          ? Colors.white.withValues(alpha: 0.045)
          : const Color(0xFFFFFCF6),
      isDense: true,
      contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 13),
      hintStyle: TextStyle(
        fontFamily: font,
        color: scheme.onSurfaceVariant.withValues(alpha: 0.7),
      ),
      labelStyle: TextStyle(fontFamily: font, color: scheme.onSurfaceVariant),
      floatingLabelStyle: TextStyle(
        fontFamily: font,
        color: dark ? PhoenixColors.gold : const Color(0xFF8A5300),
        fontWeight: FontWeight.w600,
      ),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: BorderSide(color: scheme.outlineVariant),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: BorderSide(
          color: scheme.outlineVariant.withValues(alpha: dark ? 0.9 : 1),
        ),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: BorderSide(
          color: dark ? PhoenixColors.gold : const Color(0xFFA66200),
          width: 1.6,
        ),
      ),
      errorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: BorderSide(color: scheme.error),
      ),
      focusedErrorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: BorderSide(color: scheme.error, width: 1.6),
      ),
    ),
    progressIndicatorTheme: ProgressIndicatorThemeData(
      color: dark ? PhoenixColors.gold : const Color(0xFFA66200),
      linearTrackColor: scheme.surfaceContainerHighest,
    ),
    tooltipTheme: TooltipThemeData(
      waitDuration: const Duration(milliseconds: 380),
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: dark ? const Color(0xFF1B2438) : const Color(0xFF2A2115),
        borderRadius: BorderRadius.circular(10),
        border: Border.all(
          color: PhoenixColors.gold.withValues(alpha: 0.25),
        ),
      ),
      textStyle: TextStyle(
        fontFamily: font,
        fontSize: 12,
        fontWeight: FontWeight.w600,
        color: PhoenixColors.cream,
      ),
    ),
    snackBarTheme: SnackBarThemeData(
      behavior: SnackBarBehavior.floating,
      backgroundColor: dark ? const Color(0xFF1B2438) : const Color(0xFF2A2115),
      contentTextStyle: TextStyle(
        fontFamily: font,
        fontWeight: FontWeight.w600,
        color: PhoenixColors.cream,
      ),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
      elevation: 6,
    ),
    popupMenuTheme: PopupMenuThemeData(
      color: dark ? const Color(0xFF141B2D) : const Color(0xFFFFFBF4),
      surfaceTintColor: Colors.transparent,
      textStyle: TextStyle(fontFamily: font, color: scheme.onSurface, fontSize: 14),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
        side: BorderSide(color: scheme.outlineVariant.withValues(alpha: 0.6)),
      ),
    ),
    listTileTheme: ListTileThemeData(
      iconColor: scheme.onSurfaceVariant,
      textColor: scheme.onSurface,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
    ),
  );
}

/// The ambient backdrop behind the shell: deep gradients and warm glows in
/// the dark, an ivory sunrise in the light.
class PhoenixBackdrop extends StatelessWidget {
  const PhoenixBackdrop({super.key, required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    final dark = Theme.of(context).brightness == Brightness.dark;
    return DecoratedBox(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: dark
              ? const [
                  Color(0xFF0D1326),
                  Color(0xFF070A14),
                  Color(0xFF0B0D18),
                ]
              : const [
                  Color(0xFFFFFBF3),
                  Color(0xFFF7EFE2),
                  Color(0xFFF3E8D7),
                ],
        ),
      ),
      child: Stack(
        fit: StackFit.expand,
        children: [
          Positioned(
            top: -180,
            right: -140,
            child: IgnorePointer(
              child: _Glow(
                color: PhoenixColors.gold,
                alpha: dark ? 0.13 : 0.18,
                size: 520,
              ),
            ),
          ),
          Positioned(
            bottom: -220,
            left: 120,
            child: IgnorePointer(
              child: _Glow(
                color: PhoenixColors.ember,
                alpha: dark ? 0.09 : 0.10,
                size: 520,
              ),
            ),
          ),
          Positioned(
            top: 180,
            left: -180,
            child: IgnorePointer(
              child: _Glow(
                color: PhoenixColors.teal,
                alpha: dark ? 0.07 : 0.08,
                size: 420,
              ),
            ),
          ),
          child,
        ],
      ),
    );
  }
}

class _Glow extends StatelessWidget {
  const _Glow({required this.color, required this.alpha, required this.size});

  final Color color;
  final double alpha;
  final double size;

  @override
  Widget build(BuildContext context) => Container(
    width: size,
    height: size,
    decoration: BoxDecoration(
      shape: BoxShape.circle,
      gradient: RadialGradient(
        colors: [color.withValues(alpha: alpha), color.withValues(alpha: 0)],
      ),
    ),
  );
}
