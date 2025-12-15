import 'package:go_router/go_router.dart';
import 'package:recipebook/features/recipes/presentation/pages/recipes_page.dart';
import 'package:recipebook/features/recipes/presentation/pages/recipe_detail_page.dart';

final router = GoRouter(
  initialLocation: '/recipes',
  routes: [
    GoRoute(
      path: '/recipes',
      name: 'recipes',
      builder: (context, state) => const RecipesPage(),
    ),
    GoRoute(
      path: '/recipe/:id',
      name: 'recipe-detail',
      builder: (context, state) {
        final id = state.pathParameters['id'] ?? '0';
        return RecipeDetailPage(recipeId: int.parse(id));
      },
    ),
  ],
);