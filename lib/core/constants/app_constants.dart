class AppConstants {
  // Categorías de recetas
  static const List<String> recipeCategories = [
    'Desayunos',
    'Almuerzos',
    'Cenas',
    'Postres',
    'Ensaladas',
    'Sopas',
    'Bebidas',
    'Aperitivos',
    'Vegetariano',
    'Vegano',
    'Sin Gluten',
    'Rápido',
    'Saludable',
  ];

  // Tiempos de preparación
  static const List<int> preparationTimes = [
    5, 10, 15, 20, 30, 45, 60, 90, 120
  ];

  // Dificultades
  static const Map<String, String> difficulties = {
    'easy': 'Fácil',
    'medium': 'Media',
    'hard': 'Difícil',
  };

  // Rutas de la app
  static const String initialRoute = '/recipes';
  static const String recipeDetailRoute = '/recipe/:id';

  // Base de datos
  static const String databaseName = 'recipebook.db';
  static const int databaseVersion = 1;
  static const String recipesTable = 'recipes';

  // Preferencias
  static const String themeKey = 'theme_mode';
  static const String languageKey = 'language';

  // API (simulada)
  static const String baseUrl = 'https://api.recipebook.com';
  static const Duration apiTimeout = Duration(seconds: 30);
  static const int itemsPerPage = 20;
}

