import 'package:material_ui/material_ui.dart';

/// App colours using Flutter's built-in named colours.
class AppColors {
  static const background = Color(0xFFF7F3ED);
  static const field = Color(0xFFECE5DC);
  static const text = Colors.black87;
  static const muted = Colors.black54;
  static const divider = Colors.black12;
  static const rust = Color(0xFF8A4F32);
  static const orange = Color(0xFFD36B32);
  static const error = Colors.red;
}

class AppTheme {
  static ThemeData get light {
    final base = ThemeData(
      useMaterial3: true,
      scaffoldBackgroundColor: AppColors.background,
      colorScheme: ColorScheme.fromSeed(
        seedColor: AppColors.orange,
        primary: AppColors.orange,
        surface: AppColors.background,
      ),
    );
    return base.copyWith(
      textTheme: base.textTheme.apply(
        fontFamily: 'Poppins',
        bodyColor: AppColors.text,
        displayColor: AppColors.text,
      ),
    );
  }

  /// Serif font for "The Thrift & Vint" and big headings.
  static TextStyle brand({double size = 24, Color? color}) => TextStyle(
    fontFamily: 'DMSerifDisplay',
    fontSize: size,
    color: color ?? AppColors.text,
  );
}
