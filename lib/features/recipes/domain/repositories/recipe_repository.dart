import '../entities/recipe_entity.dart';

abstract class RecipeRepository {
  Future<List<RecipeEntity>> getRecipes();
  Future<RecipeEntity> getRecipeById(int id);
  Future<RecipeEntity> addRecipe(RecipeEntity recipe);
  Future<void> updateRecipe(RecipeEntity recipe);
  Future<void> deleteRecipe(int id);
  Future<List<RecipeEntity>> searchRecipes(String query);
  Future<List<RecipeEntity>> getRecipesByCategory(String category);
  Future<void> toggleFavorite(int recipeId);
}