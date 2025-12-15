import '../entities/recipe_entity.dart';
import '../repositories/recipe_repository.dart';

class UpdateRecipeUseCase {
  final RecipeRepository repository;

  UpdateRecipeUseCase(this.repository);

  Future<void> execute(RecipeEntity recipe) async {
    if (recipe.id <= 0) {
      throw Exception('Recipe ID is required');
    }

    if (recipe.title.isEmpty) {
      throw Exception('Recipe title is required');
    }

    if (recipe.description.isEmpty) {
      throw Exception('Recipe description is required');
    }

    if (recipe.ingredients.isEmpty) {
      throw Exception('Recipe must have at least one ingredient');
    }

    if (recipe.steps.isEmpty) {
      throw Exception('Recipe must have at least one step');
    }

    if (recipe.preparationTime <= 0) {
      throw Exception('Preparation time must be positive');
    }

    await repository.updateRecipe(recipe);
  }
}