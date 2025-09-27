import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

const Color kBackground = Color(0xFF0B1220);
const Color kSurface = Color(0xFF0F1724);
const Color kPrimary = Color(0xFF7C3AED);
const Color kAccent = Color(0xFF00FFA3);
const Color kTextMain = Color(0xFFE6EEF3);
const Color kTextMuted = Color(0xFF9AA7B2);

ThemeData buildVitalTheme() {
  final base = ThemeData.dark(useMaterial3: true);
  return base.copyWith(
    scaffoldBackgroundColor: kBackground,
    colorScheme: base.colorScheme.copyWith(
      primary: kPrimary,
      secondary: kAccent,
      surface: kSurface,
      onPrimary: Colors.white,
      onSecondary: Colors.black,
      onSurface: kTextMain,
    ),
    textTheme: GoogleFonts.poppinsTextTheme(base.textTheme).apply(
      bodyColor: kTextMain,
      displayColor: kTextMain,
    ),
    appBarTheme: const AppBarTheme(
      backgroundColor: kBackground,
      elevation: 0,
      surfaceTintColor: Colors.transparent,
    ),
    cardTheme: CardThemeData(
      color: kSurface,
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      shadowColor: Colors.black.withValues(alpha: 0.4),
    ),
    dividerTheme: const DividerThemeData(color: Color(0xFF1E2635)),
  );
}

LinearGradient ctaGradient() => const LinearGradient(
      colors: [kPrimary, kAccent],
      begin: Alignment.centerLeft,
      end: Alignment.centerRight,
    );

ButtonStyle primaryButtonStyle() {
  return ButtonStyle(
    padding: WidgetStateProperty.all(
        const EdgeInsets.symmetric(horizontal: 18, vertical: 12)),
    minimumSize: WidgetStateProperty.all(const Size(0, 40)),
    tapTargetSize: MaterialTapTargetSize.shrinkWrap,
    shape: WidgetStateProperty.all(
      RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
    ),
    backgroundColor:
        WidgetStateProperty.resolveWith((states) => Colors.transparent),
    foregroundColor: WidgetStateProperty.all(Colors.black),
    overlayColor: WidgetStateProperty.all(Colors.white.withValues(alpha: 0.06)),
  );
}

class GradientButton extends StatelessWidget {
  final VoidCallback? onPressed;
  final Widget child;
  const GradientButton(
      {super.key, required this.onPressed, required this.child});

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: BoxDecoration(
        gradient: ctaGradient(),
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
              color: kPrimary.withValues(alpha: 0.35),
              blurRadius: 12,
              offset: const Offset(0, 6)),
        ],
      ),
      child: ElevatedButton(
        onPressed: onPressed,
        style: primaryButtonStyle().copyWith(
          shadowColor: WidgetStateProperty.all(Colors.transparent),
          elevation: WidgetStateProperty.all(0),
          backgroundColor: WidgetStateProperty.all(Colors.transparent),
        ),
        child: child,
      ),
    );
  }
}
