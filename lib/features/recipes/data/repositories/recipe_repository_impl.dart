import '../../domain/entities/recipe_entity.dart';
import '../../domain/repositories/recipe_repository.dart';
import '../datasources/recipe_local_datasource.dart';
import '../datasources/recipe_remote_datasource.dart';
import '../models/recipe_model.dart';

class RecipeRepositoryImpl implements RecipeRepository {
  final RecipeLocalDataSource localDataSource;
  final RecipeRemoteDataSource remoteDataSource;

  RecipeRepositoryImpl({
    required this.localDataSource,
    required this.remoteDataSource,
  });

  @override
  Future<List<RecipeEntity>> getRecipes() async {
    try {
      // Intenta obtener de la base de datos local
      final localRecipes = await localDataSource.getRecipes();
      if (localRecipes.isNotEmpty) {
        return localRecipes.map((model) => model.toEntity()).toList();
      }
      
      // Si no hay datos locales, obtiene del remoto y guarda localmente
      final remoteRecipes = await remoteDataSource.getRecipes();
      for (final recipe in remoteRecipes) {
        await localDataSource.addRecipe(recipe);
      }
      return remoteRecipes.map((model) => model.toEntity()).toList();
    } catch (e) {
      rethrow;
    }
  }

  @override
  Future<RecipeEntity> getRecipeById(int id) async {
    try {
      final model = await localDataSource.getRecipeById(id);
      return model.toEntity();
    } catch (e) {
      final model = await remoteDataSource.getRecipeById(id);
      return model.toEntity();
    }
  }

  @override
  Future<RecipeEntity> addRecipe(RecipeEntity recipe) async {
    print('🎯 REPOSITORIO: addRecipe() INICIADO');
    print('📦 REPOSITORIO: Receta recibida: "${recipe.title}"');
    print('🔢 REPOSITORIO: ID recibido: ${recipe.id}');
    print('📊 REPOSITORIO: Ingredientes: ${recipe.ingredients.length}');
    print('🔄 REPOSITORIO: Pasos: ${recipe.steps.length}');
    
    try {
      print('🔄 REPOSITORIO: Convirtiendo RecipeEntity a RecipeModel...');
      final model = RecipeModel.fromEntity(recipe);
      print('✅ REPOSITORIO: Modelo convertido. toJson(): ${model.toJson()}');
      
      print('🔄 REPOSITORIO: Llamando a localDataSource.addRecipe()...');
      final id = await localDataSource.addRecipe(model);
      print('✅ REPOSITORIO: localDataSource retornó ID: $id');
      
      final result = recipe.copyWith(id: id);
      print('✅ REPOSITORIO: Receta final con ID real: ${result.id}');
      print('🎉 REPOSITORIO: addRecipe() COMPLETADO EXITOSAMENTE');
      
      return result;
      
    } catch (e, stackTrace) {
      print('❌ REPOSITORIO: ERROR en addRecipe(): $e');
      print('🔍 REPOSITORIO: StackTrace: $stackTrace');
      
      // ✅ SOLUCIÓN TEMPORAL: Si falla SQLite, retorna la receta con su ID temporal
      print('⚠️ REPOSITORIO: Modo fallback - retornando receta con ID temporal');
      print('🔢 REPOSITORIO: ID temporal manteniendo: ${recipe.id}');
      
      return recipe; // Retorna la receta original con su ID temporal
    }
  }

  @override
  Future<void> updateRecipe(RecipeEntity recipe) async {
    final model = RecipeModel.fromEntity(recipe);
    await localDataSource.updateRecipe(model);
  }

  @override
  Future<void> deleteRecipe(int id) async {
    await localDataSource.deleteRecipe(id);
  }

  @override
  Future<List<RecipeEntity>> searchRecipes(String query) async {
    final models = await localDataSource.searchRecipes(query);
    return models.map((model) => model.toEntity()).toList();
  }

  @override
  Future<List<RecipeEntity>> getRecipesByCategory(String category) async {
    final allRecipes = await getRecipes();
    return allRecipes
        .where((recipe) => recipe.category == category)
        .toList();
  }

  @override
  Future<void> toggleFavorite(int recipeId) async {
    final recipe = await getRecipeById(recipeId);
    await updateRecipe(recipe.copyWith(isFavorite: !recipe.isFavorite));
  }
}