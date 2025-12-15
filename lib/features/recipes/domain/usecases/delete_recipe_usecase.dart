import '../repositories/recipe_repository.dart';

class DeleteRecipeUseCase {
  final RecipeRepository repository;

  DeleteRecipeUseCase(this.repository);

  Future<void> execute(int recipeId) async {
    if (recipeId <= 0) {
      throw Exception('Invalid recipe ID');
    }

    await repository.deleteRecipe(recipeId);
  }
}