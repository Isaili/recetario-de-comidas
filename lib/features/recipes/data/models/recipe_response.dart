import 'package:recipebook/features/recipes/data/models/recipe_model.dart';

class RecipeResponse {
  final List<RecipeModel> recipes;
  final int total;
  final int page;
  final int totalPages;
  final bool hasMore;

  RecipeResponse({
    required this.recipes,
    required this.total,
    this.page = 1,
    this.totalPages = 1,
    this.hasMore = false,
  });

  factory RecipeResponse.fromJson(Map<String, dynamic> json) {
    return RecipeResponse(
      recipes: (json['recipes'] as List<dynamic>)
          .map((item) => RecipeModel.fromJson(item as Map<String, dynamic>))
          .toList(),
      total: json['total'] as int,
      page: json['page'] as int? ?? 1,
      totalPages: json['totalPages'] as int? ?? 1,
      hasMore: json['hasMore'] as bool? ?? false,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'recipes': recipes.map((recipe) => recipe.toJson()).toList(),
      'total': total,
      'page': page,
      'totalPages': totalPages,
      'hasMore': hasMore,
    };
  }

  // Para simular respuestas de API
  static RecipeResponse empty() {
    return RecipeResponse(
      recipes: [],
      total: 0,
      page: 1,
      totalPages: 0,
      hasMore: false,
    );
  }

  // Para mock data
  static RecipeResponse mock() {
    return RecipeResponse(
      recipes: [
        RecipeModel(
          id: 1,
          title: 'Ensalada César',
          description: 'Ensalada clásica con pollo y aderezo césar',
          ingredients: [
            'Lechuga romana',
            'Pollo a la parrilla',
            'Crutones',
            'Queso parmesano',
            'Aderezo césar'
          ],
          steps: [
            'Lavar y cortar la lechuga',
            'Cocinar el pollo',
            'Mezclar todos los ingredientes',
            'Agregar aderezo al gusto'
          ],
          category: 'Ensaladas',
          preparationTime: 20,
         difficulty: 'easy',
          rating: 4.5,
          createdAt: DateTime.now().subtract(const Duration(days: 10)),
          isFavorite: true,
        ),
        RecipeModel(
          id: 2,
          title: 'Pasta Carbonara',
          description: 'Pasta italiana clásica con huevo y panceta',
          ingredients: [
            'Spaghetti',
            'Huevos',
            'Panceta',
            'Queso pecorino',
            'Pimienta negra'
          ],
          steps: [
            'Cocinar la pasta al dente',
            'Dorar la panceta',
            'Batir los huevos con el queso',
            'Mezclar todo fuera del fuego'
          ],
          category: 'Pastas',
          preparationTime: 30,
        difficulty: 'medium',
          rating: 4.8,
          createdAt: DateTime.now().subtract(const Duration(days: 5)),
          isFavorite: false,
        ),
        RecipeModel(
  id: 3,
  title: 'Brownie de Chocolate',
  description: 'Brownie húmedo y esponjoso',
  ingredients: [
    'Chocolate negro',
    'Mantequilla',
    'Azúcar',
    'Huevos',
    'Harina',
    'Nueces'
  ],
  steps: [
    'Derretir chocolate y mantequilla',
    'Batir huevos con azúcar',
    'Mezclar todos los ingredientes',
    'Hornear a 180°C por 25 minutos'
  ],
  category: 'Postres',
  preparationTime: 40,
  difficulty: 'easy', // ✅ AÑADE ESTA LÍNEA (o 'medium' según prefieras)
  rating: 4.9,
  createdAt: DateTime.now().subtract(const Duration(days: 2)),
  isFavorite: true,
),
      ],
      total: 3,
      page: 1,
      totalPages: 1,
      hasMore: false,
    );
  }
}

// Enum para Difficulty (si no lo tienes en recipe_model.dart)
enum Difficulty {
  easy('Fácil'),
  medium('Media'),
  hard('Difícil');

  final String label;
  const Difficulty(this.label);
}