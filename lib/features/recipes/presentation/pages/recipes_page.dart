import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:go_router/go_router.dart';
import 'package:recipebook/features/recipes/presentation/widgets/recipe_form.dart';
import '../providers/recipe_provider.dart';
import '../widgets/recipe_card.dart';
import '../widgets/recipe_list.dart';
import '../../../../core/widgets/loading_widget.dart';
import '../../../../core/widgets/empty_state.dart';

class RecipesPage extends StatefulWidget {
  const RecipesPage({super.key});

  @override
  State<RecipesPage> createState() => _RecipesPageState();
}

class _RecipesPageState extends State<RecipesPage> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<RecipeProvider>().loadRecipes();
    });
  }

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<RecipeProvider>();
    
    return Scaffold(
      appBar: AppBar(
        title: const Text('RecipeBook'),
        actions: [
          IconButton(
            icon: const Icon(Icons.search),
            onPressed: () => _showSearchDialog(context, provider),
          ),
        ],
      ),
      body: _buildBody(provider),
      floatingActionButton: FloatingActionButton(
        onPressed: () => _showAddRecipeDialog(context),
        child: const Icon(Icons.add),
      ),
    );
  }

  Widget _buildBody(RecipeProvider provider) {
    if (provider.isLoading) {
      return const LoadingWidget();
    }
    
    if (provider.error.isNotEmpty) {
      return Center(
        child: Text(provider.error),
      );
    }
    
    if (provider.recipes.isEmpty) {
      return EmptyState(
        icon: Icons.restaurant_menu,
        title: 'No hay recetas',
        subtitle: 'Agrega tu primera receta',
        actionText: 'Agregar Receta',
        onAction: () => _showAddRecipeDialog(context),
      );
    }
    
    return RecipeList(recipes: provider.recipes);
  }

  void _showSearchDialog(BuildContext context, RecipeProvider provider) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Buscar recetas'),
        content: TextField(
          autofocus: true,
          decoration: const InputDecoration(
            hintText: 'Nombre o ingrediente...',
          ),
          onChanged: (value) {
            provider.searchRecipes(value);
          },
        ),
        actions: [
          TextButton(
            onPressed: () {
              provider.searchRecipes('');
              Navigator.pop(context);
            },
            child: const Text('Limpiar'),
          ),
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cerrar'),
          ),
        ],
      ),
    );
  }

  void _showAddRecipeDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Nueva Receta'),
        content: SizedBox(
          width: double.maxFinite,
          child: RecipeForm(),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancelar'),
          ),
          // ⚠️ NO hay botón "Guardar" aquí - Ahora está DENTRO de RecipeForm
        ],
      ),
    );
  }
}