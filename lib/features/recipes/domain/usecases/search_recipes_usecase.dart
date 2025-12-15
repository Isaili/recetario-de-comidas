import '../entities/recipe_entity.dart';
import '../repositories/recipe_repository.dart';

class SearchRecipesUseCase {
  final RecipeRepository repository;

  SearchRecipesUseCase(this.repository);

  Future<List<RecipeEntity>> execute(String query) async {
    if (query.isEmpty) return await repository.getRecipes();
    return await repository.searchRecipes(query);
  }
}