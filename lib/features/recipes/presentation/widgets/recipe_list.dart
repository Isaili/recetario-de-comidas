import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/recipe_provider.dart';
import 'recipe_card.dart';

class RecipeList extends StatelessWidget {
  final List<dynamic> recipes;

  const RecipeList({super.key, required this.recipes});

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: recipes.length,
      itemBuilder: (context, index) {
        final recipe = recipes[index];
        return RecipeCard(
          recipe: recipe,
          onDelete: () => _confirmDelete(context, recipe.id),
          onToggleFavorite: () =>
              context.read<RecipeProvider>().toggleFavorite(recipe.id),
        );
      },
    );
  }

  void _confirmDelete(BuildContext context, int recipeId) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Eliminar receta'),
        content: const Text('¿Estás seguro de que quieres eliminar esta receta?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancelar'),
          ),
          TextButton(
            onPressed: () {
              context.read<RecipeProvider>().deleteRecipe(recipeId);
              Navigator.pop(context);
            },
            child: const Text('Eliminar', style: TextStyle(color: Colors.red)),
          ),
        ],
      ),
    );
  }
}