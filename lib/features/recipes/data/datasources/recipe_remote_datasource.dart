import '../models/recipe_model.dart';
import 'dart:async';

abstract class RecipeRemoteDataSource {
  Future<List<RecipeModel>> getRecipes();
  Future<RecipeModel> getRecipeById(int id);
}

class RecipeRemoteDataSourceImpl implements RecipeRemoteDataSource {
  final List<RecipeModel> _mockRecipes = [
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
      difficulty: 'easy', // ✅ Usando String directamente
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
      difficulty: 'medium', // ✅ Usando String directamente
      rating: 4.8,
      createdAt: DateTime.now().subtract(const Duration(days: 5)),
      isFavorite: false,
    ),
  ];

  @override
  Future<List<RecipeModel>> getRecipes() async {
    await Future.delayed(const Duration(seconds: 1)); // Simula delay de red
    return _mockRecipes;
  }

  @override
  Future<RecipeModel> getRecipeById(int id) async {
    await Future.delayed(const Duration(milliseconds: 500));
    final recipe = _mockRecipes.firstWhere(
      (recipe) => recipe.id == id,
      orElse: () => throw Exception('Recipe not found'),
    );
    return recipe;
  }
}