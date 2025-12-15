import 'package:get_it/get_it.dart';
import 'package:recipebook/features/recipes/data/datasources/recipe_local_datasource.dart';
import 'package:recipebook/features/recipes/data/datasources/recipe_remote_datasource.dart';
import 'package:recipebook/features/recipes/data/repositories/recipe_repository_impl.dart';
import 'package:recipebook/features/recipes/domain/repositories/recipe_repository.dart';
import 'package:recipebook/features/recipes/domain/usecases/add_recipe_usecase.dart';
import 'package:recipebook/features/recipes/domain/usecases/delete_recipe_usecase.dart';
import 'package:recipebook/features/recipes/domain/usecases/get_recipes_usecase.dart';
import 'package:recipebook/features/recipes/domain/usecases/search_recipes_usecase.dart';
import 'package:recipebook/features/recipes/domain/usecases/update_recipe_usecase.dart';
import 'package:recipebook/features/recipes/presentation/providers/recipe_provider.dart';

final getIt = GetIt.instance;

Future<void> setupServiceLocator() async {
  // Datasources
  getIt.registerLazySingleton<RecipeLocalDataSource>(
    () => RecipeLocalDataSourceImpl(),
  );
  getIt.registerLazySingleton<RecipeRemoteDataSource>(
    () => RecipeRemoteDataSourceImpl(),
  );

  // Repository
  getIt.registerLazySingleton<RecipeRepository>(
    () => RecipeRepositoryImpl(
      localDataSource: getIt(),
      remoteDataSource: getIt(),
    ),
  );

  // Use Cases
  getIt.registerLazySingleton(() => GetRecipesUseCase(getIt()));
  getIt.registerLazySingleton(() => AddRecipeUseCase(getIt()));
  getIt.registerLazySingleton(() => DeleteRecipeUseCase(getIt()));
  getIt.registerLazySingleton(() => UpdateRecipeUseCase(getIt()));
  getIt.registerLazySingleton(() => SearchRecipesUseCase(getIt()));

  // Provider
  getIt.registerFactory(() => RecipeProvider(
    getRecipesUseCase: getIt(),
    addRecipeUseCase: getIt(),
    deleteRecipeUseCase: getIt(),
    updateRecipeUseCase: getIt(),
    searchRecipesUseCase: getIt(),
  ));
}