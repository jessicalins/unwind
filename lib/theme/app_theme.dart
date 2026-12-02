import 'package:material_ui/material_ui.dart';

import 'tokens.dart';

ThemeData buildUnwindTheme() {
  final base = ThemeData(useMaterial3: true, brightness: Brightness.light);
  return base.copyWith(
    scaffoldBackgroundColor: UnwindColors.backgroundPrimary,
    colorScheme: const ColorScheme.light(
      primary: UnwindColors.accentSage,
      onPrimary: UnwindColors.textPrimary,
      secondary: UnwindColors.accentBlue,
      onSecondary: UnwindColors.textPrimary,
      surface: UnwindColors.backgroundPrimary,
      onSurface: UnwindColors.textPrimary,
    ),
    textTheme: base.textTheme.copyWith(
      displayLarge: UnwindText.displayXL,
      displayMedium: UnwindText.displayLg,
      displaySmall: UnwindText.displayL,
      headlineSmall: UnwindText.displayS,
      titleLarge: UnwindText.headingM,
      titleMedium: UnwindText.headingS,
      bodyLarge: UnwindText.bodyM,
      bodyMedium: UnwindText.bodyS,
      labelLarge: UnwindText.button,
      labelMedium: UnwindText.uiLabel,
      labelSmall: UnwindText.metaXS,
    ),
    sliderTheme: const SliderThemeData(
      activeTrackColor: UnwindColors.accentSage,
      inactiveTrackColor: UnwindColors.surfaceSageDark,
      thumbColor: UnwindColors.accentSage,
      trackHeight: 3,
      thumbShape: RoundSliderThumbShape(enabledThumbRadius: 5),
      overlayShape: RoundSliderOverlayShape(overlayRadius: 14),
    ),
    splashFactory: NoSplash.splashFactory,
    highlightColor: Colors.transparent,
  );
}
