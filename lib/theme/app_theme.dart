import 'package:flutter/material.dart';
import 'package:sakuga_vfx/theme/sakura_theme_extension.dart';

/// Token thiết kế "Modern Dark Utility" — theo Apple HIG dark-mode.
///
/// Dark-first, semantic colors từ ColorScheme, accent duy nhất là
/// emerald-green chỉ dùng cho primary action và status connected.
/// Technical data dùng JetBrains Mono.
abstract final class AppColors {
  // --- Dark surfaces ---
  static const bg = Color(0xFF0B0F0E);
  static const surface = Color(0xFF111714);
  static const surfaceHigh = Color(0xFF181F1B);
  static const surfaceHighest = Color(0xFF1E2722);
  static const border = Color(0xFF252E28);
  static const borderStrong = Color(0xFF323D36);

  // --- Light surfaces ---
  static const bgLight = Color(0xFFEDEFE9);
  static const surfaceLight = Color(0xFFF7F9F6);
  static const surfaceHighLight = Color(0xFFEEF1EC);
  static const borderLight = Color(0xFFD3D9D2);

  // --- Text (dark) ---
  static const textHigh = Color(0xFFE6EBE6);
  static const textMid = Color(0xFF9AA49A);
  static const textLow = Color(0xFF616B63);
  static const textQuiet = Color(0xFF424B44);

  // --- Text (light) ---
  static const textHighLight = Color(0xFF141C17);
  static const textMidLight = Color(0xFF4A544D);
  static const textLowLight = Color(0xFF6E7870);

  // --- Accent (emerald utility) ---
  static const accent = Color(0xFF2DD4A0);
  static const accentDeep = Color(0xFF0FA878);
  static const accentMuted = Color(0xFF1A4A3A);

  // --- Signal colors ---
  static const amber = Color(0xFFFFB84D);
  static const amberMuted = Color(0xFF3D2A0A);
  static const coral = Color(0xFFFF6B6B);
  static const coralMuted = Color(0xFF3D1212);

  static Color signalColor(bool isDark, String state) {
    switch (state) {
      case 'connected':
        return isDark ? accent : accentDeep;
      case 'connecting':
        return amber;
      case 'error':
        return coral;
      default:
        return isDark ? textLow : textLowLight;
    }
  }

  static Color signalBackground(bool isDark, String state) {
    final c = signalColor(isDark, state);
    return isDark ? c.withAlpha(22) : c.withAlpha(14);
  }
}

abstract final class AppFonts {
  static const display = 'SpaceGrotesk';
  static const body = 'Inter';
  static const mono = 'JetBrainsMono';
}

ThemeData buildAppTheme(Brightness brightness) {
  final isDark = brightness == Brightness.dark;

  final scheme = ColorScheme(
    brightness: brightness,
    // Primary = accent emerald
    primary: isDark ? AppColors.accent : AppColors.accentDeep,
    onPrimary: isDark ? const Color(0xFF041F16) : Colors.white,
    primaryContainer: isDark
        ? AppColors.accentMuted
        : AppColors.accent.withAlpha(18),
    onPrimaryContainer: isDark ? AppColors.accent : AppColors.accentDeep,

    // Secondary = muted utility
    secondary: isDark ? AppColors.surfaceHigh : AppColors.surfaceHighLight,
    onSecondary: isDark ? AppColors.textMid : AppColors.textMidLight,
    secondaryContainer: isDark
        ? AppColors.surfaceHigh
        : AppColors.surfaceHighLight,
    onSecondaryContainer: isDark ? AppColors.textMid : AppColors.textMidLight,

    // Tertiary = amber (warning/connecting)
    tertiary: AppColors.amber,
    onTertiary: const Color(0xFF2A1A00),
    tertiaryContainer: isDark
        ? AppColors.amberMuted
        : AppColors.amber.withAlpha(14),
    onTertiaryContainer: isDark ? AppColors.amber : const Color(0xFF2A1A00),

    // Error = coral
    error: AppColors.coral,
    onError: const Color(0xFF3D0A0A),
    errorContainer: isDark
        ? AppColors.coralMuted
        : AppColors.coral.withAlpha(12),
    onErrorContainer: isDark ? AppColors.coral : const Color(0xFF3D0A0A),

    // Surfaces
    surface: isDark ? AppColors.bg : AppColors.bgLight,
    onSurface: isDark ? AppColors.textHigh : AppColors.textHighLight,
    surfaceContainerLowest: isDark ? AppColors.bg : AppColors.bgLight,
    surfaceContainerLow: isDark ? AppColors.surface : AppColors.surfaceLight,
    surfaceContainer: isDark
        ? AppColors.surfaceHigh
        : AppColors.surfaceHighLight,
    surfaceContainerHigh: isDark
        ? AppColors.surfaceHighest
        : AppColors.surfaceHighLight,
    surfaceContainerHighest: isDark
        ? AppColors.surfaceHighest
        : AppColors.surfaceHighLight,
    onSurfaceVariant: isDark ? AppColors.textMid : AppColors.textMidLight,

    // Outlines
    outline: isDark ? AppColors.borderStrong : AppColors.borderLight,
    outlineVariant: isDark ? AppColors.border : AppColors.borderLight,

    // Misc
    shadow: Colors.black,
    scrim: Colors.black54,
    inverseSurface: isDark ? AppColors.surfaceLight : AppColors.bg,
    onInverseSurface: isDark ? AppColors.textHighLight : AppColors.textHigh,
    inversePrimary: isDark ? AppColors.accentDeep : AppColors.accent,
  );

  final base = ThemeData(
    useMaterial3: true,
    colorScheme: scheme,
    brightness: brightness,
    scaffoldBackgroundColor: scheme.surfaceContainerLowest,
  );

  // Sakura VFX theme tokens — mapped onto the app's emerald palette so the
  // sakuga controls keep their spring/impact chrome while matching this app.
  final sakura = _sakuraTokens(isDark);

  final monoLabel = TextStyle(
    fontFamily: AppFonts.mono,
    fontSize: 11,
    fontWeight: FontWeight.w500,
    letterSpacing: 0.9,
    height: 1.3,
    color: scheme.onSurfaceVariant,
  );

  return base.copyWith(
    textTheme: base.textTheme.copyWith(
      // Display: brand & titles
      displayLarge: base.textTheme.displayLarge?.copyWith(
        fontFamily: AppFonts.display,
        fontWeight: FontWeight.w700,
        letterSpacing: -0.8,
        height: 1.1,
      ),
      displayMedium: base.textTheme.displayMedium?.copyWith(
        fontFamily: AppFonts.display,
        fontWeight: FontWeight.w600,
        letterSpacing: -0.5,
        height: 1.15,
      ),
      // Headlines
      headlineSmall: base.textTheme.headlineSmall?.copyWith(
        fontFamily: AppFonts.display,
        fontWeight: FontWeight.w600,
        letterSpacing: -0.3,
        height: 1.2,
      ),
      // Titles
      titleMedium: base.textTheme.titleMedium?.copyWith(
        fontWeight: FontWeight.w600,
        letterSpacing: -0.1,
        height: 1.3,
      ),
      titleSmall: base.textTheme.titleSmall?.copyWith(
        fontWeight: FontWeight.w600,
        height: 1.3,
      ),
      // Body
      bodyLarge: base.textTheme.bodyLarge?.copyWith(height: 1.5),
      bodyMedium: base.textTheme.bodyMedium?.copyWith(height: 1.45),
      bodySmall: base.textTheme.bodySmall?.copyWith(height: 1.4),
      // Labels
      labelLarge: base.textTheme.labelLarge?.copyWith(
        fontWeight: FontWeight.w600,
        letterSpacing: 0.15,
        height: 1.4,
      ),
      labelMedium: monoLabel,
      labelSmall: monoLabel.copyWith(fontSize: 10, letterSpacing: 1.0),
    ),

    // --- AppBar ---
    appBarTheme: AppBarTheme(
      backgroundColor: Colors.transparent,
      foregroundColor: scheme.onSurface,
      elevation: 0,
      scrolledUnderElevation: 0,
      centerTitle: false,
      titleTextStyle: TextStyle(
        fontFamily: AppFonts.display,
        fontSize: 16,
        fontWeight: FontWeight.w700,
        letterSpacing: -0.4,
        color: scheme.onSurface,
      ),
    ),

    // --- Buttons ---
    filledButtonTheme: FilledButtonThemeData(
      style: FilledButton.styleFrom(
        backgroundColor: scheme.primary,
        foregroundColor: scheme.onPrimary,
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        textStyle: const TextStyle(
          fontFamily: AppFonts.body,
          fontSize: 13.5,
          fontWeight: FontWeight.w600,
          letterSpacing: 0.1,
        ),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
        elevation: 0,
      ),
    ),

    // --- Outlined button ---
    outlinedButtonTheme: OutlinedButtonThemeData(
      style: OutlinedButton.styleFrom(
        foregroundColor: scheme.onSurface,
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
        textStyle: const TextStyle(
          fontFamily: AppFonts.body,
          fontSize: 13,
          fontWeight: FontWeight.w500,
        ),
        side: BorderSide(color: scheme.outlineVariant, width: 1),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      ),
    ),

    // --- Text button ---
    textButtonTheme: TextButtonThemeData(
      style: TextButton.styleFrom(
        foregroundColor: scheme.onSurface,
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        textStyle: const TextStyle(
          fontFamily: AppFonts.body,
          fontSize: 13,
          fontWeight: FontWeight.w500,
        ),
      ),
    ),

    // --- Divider ---
    dividerTheme: DividerThemeData(
      color: scheme.outlineVariant,
      thickness: 1,
      space: 1,
    ),

    // --- Switch ---
    switchTheme: SwitchThemeData(
      thumbColor: WidgetStateProperty.resolveWith(
        (states) => states.contains(WidgetState.selected)
            ? scheme.onPrimary
            : (isDark ? AppColors.textLow : AppColors.textMidLight),
      ),
      trackColor: WidgetStateProperty.resolveWith(
        (states) => states.contains(WidgetState.selected)
            ? scheme.primary
            : (isDark ? AppColors.border : AppColors.borderLight),
      ),
      trackOutlineColor: WidgetStateProperty.resolveWith(
        (states) => states.contains(WidgetState.selected)
            ? Colors.transparent
            : scheme.outlineVariant,
      ),
    ),

    // --- Slider ---
    sliderTheme: SliderThemeData(
      activeTrackColor: scheme.primary,
      inactiveTrackColor: isDark ? AppColors.border : AppColors.borderLight,
      thumbColor: scheme.primary,
      overlayColor: scheme.primary.withAlpha(30),
      trackHeight: 3,
      thumbShape: const RoundSliderThumbShape(enabledThumbRadius: 7),
    ),

    // --- Dropdown ---
    dropdownMenuTheme: DropdownMenuThemeData(
      menuStyle: MenuStyle(
        backgroundColor: WidgetStatePropertyAll(
          isDark ? AppColors.surfaceHigh : AppColors.surfaceLight,
        ),
        elevation: WidgetStatePropertyAll(8),
        padding: WidgetStatePropertyAll(
          const EdgeInsets.symmetric(vertical: 6),
        ),
        shape: WidgetStatePropertyAll(
          RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
        ),
      ),
    ),

    // --- Input ---
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: isDark ? AppColors.surface : AppColors.surfaceLight,
      hintStyle: TextStyle(
        color: scheme.onSurfaceVariant.withAlpha(160),
        fontFamily: AppFonts.body,
        fontSize: 13,
      ),
      contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(10),
        borderSide: BorderSide(color: scheme.outlineVariant),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(10),
        borderSide: BorderSide(color: scheme.outlineVariant),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(10),
        borderSide: BorderSide(color: scheme.primary, width: 1.5),
      ),
      errorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(10),
        borderSide: BorderSide(color: scheme.error),
      ),
    ),

    // --- Tooltip ---
    tooltipTheme: TooltipThemeData(
      decoration: BoxDecoration(
        color: isDark ? AppColors.surfaceHighest : AppColors.textHighLight,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: scheme.outlineVariant),
      ),
      textStyle: TextStyle(
        fontFamily: AppFonts.body,
        fontSize: 12,
        color: isDark ? AppColors.textHigh : AppColors.bgLight,
      ),
      waitDuration: const Duration(milliseconds: 400),
    ),

    // --- SnackBar ---
    snackBarTheme: SnackBarThemeData(
      backgroundColor: isDark
          ? AppColors.surfaceHighest
          : AppColors.textHighLight,
      contentTextStyle: TextStyle(
        color: scheme.onSurface,
        fontSize: 13,
        fontFamily: AppFonts.body,
      ),
      behavior: SnackBarBehavior.floating,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
    ),

    // --- Progress ---
    progressIndicatorTheme: ProgressIndicatorThemeData(
      color: scheme.primary,
      linearTrackColor: scheme.outlineVariant,
    ),

    // --- Card ---
    cardTheme: CardThemeData(
      color: isDark ? AppColors.surface : AppColors.surfaceLight,
      elevation: 0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
        side: BorderSide(color: scheme.outlineVariant, width: 1),
      ),
      margin: EdgeInsets.zero,
    ),

    // --- List tile ---
    extensions: [sakura],

    listTileTheme: ListTileThemeData(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 4),
    ),
  );
}

/// Map the Sakura VFX control palette onto this app's "Modern Dark Utility"
/// emerald tokens, so sakuga controls inherit the app's surfaces instead of
/// the gallery's pink/violet defaults.
SakuraThemeExtension _sakuraTokens(bool isDark) {
  final fill = isDark ? AppColors.surfaceHigh : AppColors.surfaceLight;
  final ink = isDark ? AppColors.textHigh : AppColors.textHighLight;
  final shade = isDark ? AppColors.accentMuted : AppColors.accent.withAlpha(60);
  final shadeDeep = AppColors.accentDeep;
  final dim = isDark ? AppColors.textMid : AppColors.textMidLight;

  return SakuraThemeExtension(
    page: isDark ? AppColors.bg : AppColors.bgLight,
    text: ink,
    mute: dim,
    line: isDark ? AppColors.border : AppColors.borderLight,
    chip: isDark ? AppColors.surface : AppColors.surfaceHighLight,
    acc: AppColors.accent,
    fill: fill,
    shade: shade,
    shadeDeep: shadeDeep,
    lineInk: shadeDeep,
    ink: ink,
    dim: dim,
    track: isDark ? AppColors.borderStrong : AppColors.borderLight,
    newBg: AppColors.accentMuted,
    newBorder: AppColors.accent.withAlpha(120),
    fontFamily: AppFonts.body,
    displayFamily: AppFonts.display,
    italicDisplay: TextStyle(
      fontFamily: AppFonts.display,
      fontSize: 30,
      height: 1.1,
      fontWeight: FontWeight.w800,
      fontStyle: FontStyle.italic,
      letterSpacing: -0.01,
      color: ink,
    ),
    secHead: TextStyle(
      fontFamily: AppFonts.display,
      fontSize: 18,
      height: 1.1,
      fontWeight: FontWeight.w800,
      fontStyle: FontStyle.italic,
      color: ink,
    ),
    lede: TextStyle(
      fontSize: 15,
      height: 1.45,
      fontWeight: FontWeight.w500,
      color: dim,
    ),
    pillLabel: TextStyle(fontSize: 13, fontWeight: FontWeight.w600, color: ink),
  );
}
