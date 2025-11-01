import 'package:flutter/material.dart';

/// Paleta y estilos globales de EAMUT.
/// Usala en toda la app para que se vea consistente con tu marca.
class BrandColors {
  // Azul principal del logo sobre fondos claros/rosa
  static const Color blue = Color(0xFF0000E0);

  // Rosa/lila pastel que usás de fondo y también como texto sobre azul
  static const Color pink = Color(0xFFF0C0E0);

  // Naranja alternativo del logo sobre negro
  static const Color orange = Color(0xFFF06000);

  // Neutros / fondos
  static const Color black = Color(0xFF000000);
  static const Color white = Color(0xFFFFFFFF);

  // Un gris suave para textos secundarios
  static const Color textSecondary = Color(0xFF707070);

  // Fondo claro base de la app
  static const Color backgroundLight = white;

  // Fondo dark (por ejemplo para pantallas tipo “modo escenario”)
  static const Color backgroundDark = black;
}

/// Espaciados y radios globales.
/// Útil para que todos los paddings / bordes tengan el mismo criterio visual.
class AppLayout {
  static const double padding = 16.0;
  static const double radius = 12.0;
  static const double buttonHeight = 50.0;
}

/// Tipografía base reutilizable.
/// (No fuerzo GoogleFonts así no rompemos nada. Si después querés usar una fuente
/// custom tipo Poppins / Inter, acá es donde la enchufamos.)
class BrandTextStyles {
  // Título grande (ej: headers tipo "Panel de Administrador")
  static const TextStyle headline = TextStyle(
    fontSize: 24,
    fontWeight: FontWeight.bold,
    color: BrandColors.blue,
    letterSpacing: -0.2,
  );

  // Subtítulo o secciones ("Gestión de Usuarios", etc.)
  static const TextStyle sectionTitle = TextStyle(
    fontSize: 18,
    fontWeight: FontWeight.w600,
    color: BrandColors.black,
  );

  // Texto normal primario
  static const TextStyle body = TextStyle(
    fontSize: 16,
    fontWeight: FontWeight.w400,
    color: BrandColors.black,
  );

  // Texto secundario / descripciones
  static const TextStyle bodySecondary = TextStyle(
    fontSize: 14,
    fontWeight: FontWeight.w400,
    color: BrandColors.textSecondary,
  );

  // Texto sobre fondos oscuros (ej: negro o azul full)
  static const TextStyle bodyOnDark = TextStyle(
    fontSize: 16,
    fontWeight: FontWeight.w400,
    color: BrandColors.white,
  );

  // Texto destacado sobre azul marca con rosa pastel (como tu logo inverso)
  static const TextStyle accentOnBlue = TextStyle(
    fontSize: 16,
    fontWeight: FontWeight.w600,
    color: BrandColors.pink,
  );
}

/// ThemeData general de la app.
/// Poné `theme: AppTheme.themeData` en tu MaterialApp.
class AppTheme {
  static ThemeData get themeData {
    // Seed = azul marca, para que Material3 derive tonalidades coherentes.
    final colorScheme = ColorScheme.fromSeed(
      seedColor: BrandColors.blue,
      primary: BrandColors.blue,
      secondary: BrandColors.orange,
     surface: BrandColors.backgroundLight, // ✅ reemplazo correcto
     brightness: Brightness.light,
  );

    return ThemeData(
      useMaterial3: true,
      colorScheme: colorScheme,
      scaffoldBackgroundColor: BrandColors.backgroundLight,
      appBarTheme: const AppBarTheme(
        backgroundColor: BrandColors.blue,
        foregroundColor: BrandColors.white,
        centerTitle: true,
        elevation: 0,
        titleTextStyle: TextStyle(
          fontSize: 18,
          fontWeight: FontWeight.w600,
          color: BrandColors.white,
        ),
      ),
      textTheme: const TextTheme(
        headlineSmall: BrandTextStyles.headline,
        titleMedium: BrandTextStyles.sectionTitle,
        bodyMedium: BrandTextStyles.body,
        bodySmall: BrandTextStyles.bodySecondary,
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: BrandColors.blue,
          foregroundColor: BrandColors.white,
          minimumSize: const Size(double.infinity, AppLayout.buttonHeight),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(AppLayout.radius),
          ),
          textStyle: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: BrandColors.blue,
          side: const BorderSide(color: BrandColors.blue, width: 1.4),
          minimumSize: const Size(double.infinity, AppLayout.buttonHeight),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(AppLayout.radius),
          ),
          textStyle: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppLayout.radius),
          borderSide: const BorderSide(color: BrandColors.blue, width: 1),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppLayout.radius),
          borderSide: const BorderSide(color: BrandColors.blue, width: 2),
        ),
        labelStyle: const TextStyle(
          color: BrandColors.blue,
          fontSize: 14,
        ),
      ),
      cardTheme: const CardThemeData(
  color: BrandColors.white,
  elevation: 3,
  shape: RoundedRectangleBorder(
    borderRadius: BorderRadius.all(Radius.circular(AppLayout.radius)),
        ),
      ),
    );
  }
}
