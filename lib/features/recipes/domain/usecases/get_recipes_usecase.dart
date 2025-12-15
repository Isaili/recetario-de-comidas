import '../entities/recipe_entity.dart';
import '../repositories/recipe_repository.dart';

class GetRecipesUseCase {
  final RecipeRepository repository;

  GetRecipesUseCase(this.repository);

  Future<List<RecipeEntity>> execute() async {
    return await repository.getRecipes();
  }
}