import 'package:flutter/foundation.dart';
import 'package:recipebook/features/recipes/domain/entities/recipe_entity.dart';
import 'package:recipebook/features/recipes/domain/usecases/get_recipes_usecase.dart';
import 'package:recipebook/features/recipes/domain/usecases/add_recipe_usecase.dart';
import 'package:recipebook/features/recipes/domain/usecases/delete_recipe_usecase.dart';
import 'package:recipebook/features/recipes/domain/usecases/update_recipe_usecase.dart';
import 'package:recipebook/features/recipes/domain/usecases/search_recipes_usecase.dart';

class RecipeProvider with ChangeNotifier {
  final GetRecipesUseCase getRecipesUseCase;
  final AddRecipeUseCase addRecipeUseCase;
  final DeleteRecipeUseCase deleteRecipeUseCase;
  final UpdateRecipeUseCase updateRecipeUseCase;
  final SearchRecipesUseCase searchRecipesUseCase;

  RecipeProvider({
    required this.getRecipesUseCase,
    required this.addRecipeUseCase,
    required this.deleteRecipeUseCase,
    required this.updateRecipeUseCase,
    required this.searchRecipesUseCase,
  });

  List<RecipeEntity> _recipes = [];
  List<RecipeEntity> get recipes => _recipes;
  
  bool _isLoading = false;
  bool get isLoading => _isLoading;
  
  String _error = '';
  String get error => _error;
  
  String _searchQuery = '';
  String get searchQuery => _searchQuery;

  Future<void> loadRecipes() async {
    print('🔄 PROVIDER: loadRecipes() INICIADO');
    _isLoading = true;
    _error = '';
    notifyListeners();
    
    try {
      _recipes = await getRecipesUseCase.execute();
      _error = '';
      print('✅ PROVIDER: loadRecipes() COMPLETADO - ${_recipes.length} recetas');
      for (var r in _recipes) {
        print('   📝 ${r.id}: ${r.title}');
      }
    } catch (e) {
      _error = 'Error al cargar las recetas: $e';
      _recipes = [];
      print('❌ PROVIDER: loadRecipes() ERROR: $e');
    } finally {
      _isLoading = false;
      notifyListeners();
      print('🔔 PROVIDER: loadRecipes() - Listeners notificados');
    }
  }

  Future<void> addRecipe(RecipeEntity recipe) async {
    print('🎯 PROVIDER: addRecipe() INICIADO');
    print('📦 PROVIDER: Receta recibida: "${recipe.title}" (ID: ${recipe.id})');
    print('📊 PROVIDER: Lista actual tiene ${_recipes.length} recetas');
    
    _isLoading = true;
    _error = '';
    notifyListeners();
    
    try {
      print('🔄 PROVIDER: Llamando a addRecipeUseCase.execute()...');
      final newRecipe = await addRecipeUseCase.execute(recipe);
      print('✅ PROVIDER: UseCase retornó receta con ID: ${newRecipe.id}');
      
      _recipes.add(newRecipe);
      _error = '';
      
      print('📈 PROVIDER: Receta agregada. Total ahora: ${_recipes.length}');
      
      // Mostrar todas las recetas actuales
      print('📋 PROVIDER: Lista completa de recetas:');
      for (var r in _recipes) {
        print('   - ${r.id}: "${r.title}" (${r.ingredients.length} ingredientes)');
      }
      
    } catch (e) {
      print('❌ PROVIDER: addRecipe() ERROR: $e');
      _error = 'Error al agregar la receta: $e';
      
      // ✅ AÑADE ESTO: Agregar la receta de TODAS FORMAS (modo fallback)
      print('⚠️ PROVIDER: Agregando receta en modo local (sin SQLite)...');
      _recipes.add(recipe);
      print('📈 PROVIDER: Receta agregada localmente. Total: ${_recipes.length}');
      
    } finally {
      _isLoading = false;
      notifyListeners();
      print('🔔 PROVIDER: addRecipe() - Listeners notificados');
      print('🎉 PROVIDER: addRecipe() COMPLETADO');
    }
  }

  Future<void> deleteRecipe(int id) async {
    print('🗑️ PROVIDER: deleteRecipe($id) INICIADO');
    try {
      await deleteRecipeUseCase.execute(id);
      _recipes.removeWhere((recipe) => recipe.id == id);
      print('✅ PROVIDER: Receta $id eliminada');
      notifyListeners();
    } catch (e) {
      _error = 'Error al eliminar la receta: $e';
      print('❌ PROVIDER: deleteRecipe ERROR: $e');
      notifyListeners();
      rethrow;
    }
  }

  Future<void> updateRecipe(RecipeEntity recipe) async {
    print('✏️ PROVIDER: updateRecipe(${recipe.id}) INICIADO');
    try {
      await updateRecipeUseCase.execute(recipe);
      final index = _recipes.indexWhere((r) => r.id == recipe.id);
      if (index != -1) {
        _recipes[index] = recipe;
        print('✅ PROVIDER: Receta ${recipe.id} actualizada');
      }
      notifyListeners();
    } catch (e) {
      _error = 'Error al actualizar la receta: $e';
      print('❌ PROVIDER: updateRecipe ERROR: $e');
      notifyListeners();
      rethrow;
    }
  }

  Future<void> searchRecipes(String query) async {
    print('🔍 PROVIDER: searchRecipes("$query") INICIADO');
    _searchQuery = query;
    if (query.isEmpty) {
      await loadRecipes();
    } else {
      try {
        _recipes = await searchRecipesUseCase.execute(query);
        _error = '';
        print('✅ PROVIDER: Búsqueda completada - ${_recipes.length} resultados');
      } catch (e) {
        _error = 'Error al buscar recetas: $e';
        print('❌ PROVIDER: searchRecipes ERROR: $e');
      }
      notifyListeners();
    }
  }

  Future<void> toggleFavorite(int recipeId) async {
    print('❤️ PROVIDER: toggleFavorite($recipeId) INICIADO');
    final recipe = _recipes.firstWhere((r) => r.id == recipeId);
    final updatedRecipe = recipe.copyWith(isFavorite: !recipe.isFavorite);
    await updateRecipe(updatedRecipe);
    print('✅ PROVIDER: Favorito toggled para receta $recipeId');
  }
}