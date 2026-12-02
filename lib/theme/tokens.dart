import 'package:material_ui/material_ui.dart';
import 'package:google_fonts/google_fonts.dart';

/// Design tokens from the Unwind Figma file.
///
/// Values marked `// Figma variable` come straight from the file's variables.
/// Values marked `// measured` are not bound to a variable in Figma and were
/// read from the screen screenshots (430 × 932 frames, 1:1).
abstract final class UnwindColors {
  // Background
  static const backgroundPrimary = Color(0xFFF9F7F5); // Figma variable
  static const backgroundSecondary = Color(0xFFF3F1EF); // Figma variable

  // Surface
  static const surfaceSage = Color(0xFFE8EEEB); // Figma variable
  static const surfaceSageDark = Color(0xFFDAE3DC); // Figma variable
  static const surfaceLavender = Color(0xFFEDE9EE); // Figma variable

  // Accent
  static const accentSage = Color(0xFFA8BDB0); // Figma variable
  static const accentSageHover = Color(0xFF9BB5A8); // Figma variable
  static const accentBlue = Color(0xFFB4C7D4); // Figma variable
  static const accentLavender = Color(0xFFC8D6CE); // Figma variable

  // Text
  static const textPrimary = Color(0xFF3D4A45); // Figma variable
  static const textSecondary = Color(0xFF6B7A75); // Figma variable
  static const textTertiary = Color(0xFF8B9A95); // Figma variable

  // Not bound to variables in Figma
  static const successTeal =
      Color(0xFF00999E); // measured – "Gut gemacht" check
  static const premiumBanner =
      Color(0xFFDCE5DF); // measured – paywall offer band
  static const scrim =
      Color(0x99F9F7F5); // measured – faded screen behind modal
  static const white = Color(0xFFFFFFFF); // Figma variable system/white
}

abstract final class UnwindRadii {
  static const pill = 999.0;
  static const chip = 10.0; // measured
  static const cardLarge = 40.0; // measured – Home & Loslassen cards
  static const modal = 40.0; // measured – "Für morgen geparkt"
  static const input = 40.0; // measured – Gedanken abladen text area
  static const cardSmall = 20.0; // measured – suggestion card, plan cards
}

abstract final class UnwindSpacing {
  static const screenH = 36.0; // measured – left edge of titles/back button
  static const backButtonTop = 12.0; // measured – below the status bar
  static const navBarHeight = 115.0; // Figma "Menu List"
  static const buttonHeight = 40.0; // Figma "btn-sm-10"
  static const chipHeight = 20.0; // Figma "btn-sm-13"
}

abstract final class UnwindShadows {
  /// Figma effect "Light Dropshadow".
  static const light = [
    BoxShadow(color: Color(0x1A000000), offset: Offset(0, 2), blurRadius: 4),
  ];
}

/// Text styles. Body/Meta/UI/Heading styles are Figma text styles; the large
/// serif titles are not bound to a style in Figma, so their sizes are measured.
abstract final class UnwindText {
  static TextStyle _serif(double size, double height) =>
      GoogleFonts.dmSerifDisplay(
        fontSize: size,
        height: height / size,
        color: UnwindColors.textPrimary,
      );

  static TextStyle _sans(double size, double height, FontWeight w,
          [double ls = 0]) =>
      GoogleFonts.dmSans(
        fontSize: size,
        height: height / size,
        fontWeight: w,
        letterSpacing: ls,
        color: UnwindColors.textPrimary,
      );

  // Serif display (measured)
  static TextStyle get displayXL =>
      _serif(48, 50); // "Hallo Luma,", "Loslassen.", …
  static TextStyle get displayLg => _serif(42, 50); // "Kurz einchecken."
  static TextStyle get displayL =>
      _serif(32, 38); // Figma "Display/L": "Gut gemacht.", …
  static TextStyle get displayS => _serif(22, 28); // "Atme ein."

  // Sans (Figma text styles)
  static TextStyle get headingM => _sans(20, 26, FontWeight.w500); // Heading/M
  static TextStyle get headingS => _sans(17, 24, FontWeight.w500); // Heading/S
  static TextStyle get bodyM => _sans(16, 26, FontWeight.w400); // Body/M
  static TextStyle get bodyS => _sans(14, 22, FontWeight.w400); // Body/S
  static TextStyle get uiLabel =>
      _sans(13, 18, FontWeight.w500, 0.3); // UI/Label
  static TextStyle get metaXS => _sans(12, 16, FontWeight.w500, 0.4); // Meta/XS

  // Measured
  static TextStyle get bodyL =>
      _sans(19, 26, FontWeight.w400); // "Der Rest kann warten."
  static TextStyle get caption =>
      _sans(11, 15, FontWeight.w400); // card sub-lines
  static TextStyle get navLabel => _sans(13, 18, FontWeight.w400);

  /// Buttons use a geometric sans in Figma (looks like Montserrat SemiBold).
  static TextStyle get button => GoogleFonts.montserrat(
        fontSize: 15,
        height: 20 / 15,
        fontWeight: FontWeight.w600,
        color: UnwindColors.textPrimary,
      );
}
