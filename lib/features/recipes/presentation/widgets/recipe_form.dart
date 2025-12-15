import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:recipebook/features/recipes/domain/entities/recipe_entity.dart';
import 'package:recipebook/features/recipes/presentation/providers/recipe_provider.dart';
import 'package:recipebook/core/constants/app_constants.dart';

class RecipeForm extends StatefulWidget {
  const RecipeForm({super.key});

  @override
  State<RecipeForm> createState() => _RecipeFormState();
}

class _RecipeFormState extends State<RecipeForm> {
  final _formKey = GlobalKey<FormState>();
  final _titleController = TextEditingController();
  final _descriptionController = TextEditingController();
  final _ingredientController = TextEditingController();
  final _stepController = TextEditingController();

  List<String> _ingredients = [];
  List<String> _steps = [];
  String _selectedCategory = AppConstants.recipeCategories.first;
  int _selectedTime = 20;
  String _selectedDifficulty = 'easy';

  void _saveRecipe(BuildContext context) {
    print('🎯 BOTÓN GUARDAR PRESIONADO');
    
    // 1. Validar formulario
    if (!_formKey.currentState!.validate()) {
      print('❌ Validación de formulario falló');
      return;
    }
    print('✅ Validación de formulario pasó');
    
    // 2. Validar ingredientes
    if (_ingredients.isEmpty) {
      print('❌ No hay ingredientes');
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Agrega al menos un ingrediente')),
      );
      return;
    }
    print('✅ Ingredientes: ${_ingredients.length}');
    
    // 3. Validar pasos
    if (_steps.isEmpty) {
      print('❌ No hay pasos');
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Agrega al menos un paso')),
      );
      return;
    }
    print('✅ Pasos: ${_steps.length}');
    
    // 4. Crear receta con ID temporal único
    final recipe = RecipeEntity(
      id: DateTime.now().millisecondsSinceEpoch, // ✅ ID TEMPORAL ÚNICO
      title: _titleController.text.trim(),
      description: _descriptionController.text.trim(),
      ingredients: _ingredients,
      steps: _steps,
      category: _selectedCategory,
      preparationTime: _selectedTime,
      difficulty: _selectedDifficulty,
      rating: 0.0,
      createdAt: DateTime.now(),
      isFavorite: false,
    );
    
    print('📦 RECETA CREADA:');
    print('   📝 Título: ${recipe.title}');
    print('   🔢 ID: ${recipe.id}');
    print('   🛒 Ingredientes: ${recipe.ingredients.length}');
    print('   🔄 Pasos: ${recipe.steps.length}');
    print('   🏷️ Categoría: ${recipe.category}');
    print('   ⏱️ Tiempo: ${recipe.preparationTime}min');
    print('   📊 Dificultad: ${recipe.difficulty}');
    
    // 5. Intentar guardar usando Provider
    try {
      print('🔄 LLAMANDO A RecipeProvider.addRecipe()...');
      Provider.of<RecipeProvider>(context, listen: false).addRecipe(recipe);
      print('✅ RecipeProvider.addRecipe() llamado exitosamente');
      
      // Mostrar mensaje de éxito
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('✅ Receta "${recipe.title}" guardada'),
          duration: const Duration(seconds: 2),
          backgroundColor: Colors.green,
        ),
      );
    } catch (e) {
      print('❌ ERROR en RecipeProvider.addRecipe(): $e');
      
      // Mostrar error
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('❌ Error: ${e.toString()}'),
          duration: const Duration(seconds: 3),
          backgroundColor: Colors.red,
        ),
      );
    }
    
    // 6. Cerrar el diálogo
    print('🚪 CERRANDO DIÁLOGO...');
    Navigator.of(context).pop();
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Form(
        key: _formKey,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextFormField(
              controller: _titleController,
              decoration: const InputDecoration(
                labelText: 'Título de la receta *',
                hintText: 'Ej: Ensalada César',
                border: OutlineInputBorder(),
              ),
              validator: (value) {
                if (value == null || value.trim().isEmpty) {
                  return 'El título es requerido';
                }
                return null;
              },
            ),
            const SizedBox(height: 16),
            
            TextFormField(
              controller: _descriptionController,
              decoration: const InputDecoration(
                labelText: 'Descripción *',
                hintText: 'Describe brevemente la receta',
                border: OutlineInputBorder(),
              ),
              maxLines: 3,
              validator: (value) {
                if (value == null || value.trim().isEmpty) {
                  return 'La descripción es requerida';
                }
                return null;
              },
            ),
            const SizedBox(height: 16),

            // SECCIÓN INGREDIENTES
            Card(
              elevation: 2,
              child: Padding(
                padding: const EdgeInsets.all(12),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Ingredientes *',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 8),
                    const Text(
                      'Agrega cada ingrediente por separado',
                      style: TextStyle(fontSize: 12, color: Colors.grey),
                    ),
                    const SizedBox(height: 12),
                    
                    Row(
                      children: [
                        Expanded(
                          child: TextFormField(
                            controller: _ingredientController,
                            decoration: InputDecoration(
                              hintText: 'Ej: 2 huevos, 1 cebolla...',
                              border: const OutlineInputBorder(),
                              suffixIcon: IconButton(
                                icon: const Icon(Icons.add),
                                onPressed: () {
                                  if (_ingredientController.text.trim().isNotEmpty) {
                                    setState(() {
                                      _ingredients.add(_ingredientController.text.trim());
                                      _ingredientController.clear();
                                    });
                                  }
                                },
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                    
                    if (_ingredients.isNotEmpty) ...[
                      const SizedBox(height: 12),
                      const Text(
                        'Ingredientes agregados:',
                        style: TextStyle(fontSize: 14, fontWeight: FontWeight.w500),
                      ),
                      const SizedBox(height: 8),
                      Wrap(
                        spacing: 8,
                        runSpacing: 8,
                        children: _ingredients.map((ingredient) {
                          return Chip(
                            label: Text(ingredient),
                            onDeleted: () {
                              setState(() {
                                _ingredients.remove(ingredient);
                              });
                            },
                            deleteIcon: const Icon(Icons.close, size: 16),
                          );
                        }).toList(),
                      ),
                    ],
                    
                    if (_ingredients.isEmpty) ...[
                      const SizedBox(height: 8),
                      const Center(
                        child: Text(
                          'No hay ingredientes aún',
                          style: TextStyle(fontStyle: FontStyle.italic, color: Colors.grey),
                        ),
                      ),
                    ],
                  ],
                ),
              ),
            ),
            const SizedBox(height: 16),

            // SECCIÓN PASOS
            Card(
              elevation: 2,
              child: Padding(
                padding: const EdgeInsets.all(12),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Pasos de preparación *',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 8),
                    const Text(
                      'Agrega los pasos en orden',
                      style: TextStyle(fontSize: 12, color: Colors.grey),
                    ),
                    const SizedBox(height: 12),
                    
                    Row(
                      children: [
                        Expanded(
                          child: TextFormField(
                            controller: _stepController,
                            decoration: InputDecoration(
                              hintText: 'Ej: Batir los huevos, cortar verduras...',
                              border: const OutlineInputBorder(),
                              suffixIcon: IconButton(
                                icon: const Icon(Icons.add),
                                onPressed: () {
                                  if (_stepController.text.trim().isNotEmpty) {
                                    setState(() {
                                      _steps.add(_stepController.text.trim());
                                      _stepController.clear();
                                    });
                                  }
                                },
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                    
                    if (_steps.isNotEmpty) ...[
                      const SizedBox(height: 12),
                      const Text(
                        'Pasos agregados:',
                        style: TextStyle(fontSize: 14, fontWeight: FontWeight.w500),
                      ),
                      const SizedBox(height: 8),
                      ..._steps.asMap().entries.map((entry) {
                        final index = entry.key + 1;
                        final step = entry.value;
                        return Card(
                          margin: const EdgeInsets.only(bottom: 8),
                          elevation: 1,
                          child: ListTile(
                            leading: CircleAvatar(
                              radius: 14,
                              backgroundColor: Theme.of(context).colorScheme.primary,
                              child: Text(
                                '$index',
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontSize: 12,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                            title: Text(step),
                            trailing: IconButton(
                              icon: const Icon(Icons.delete, size: 18, color: Colors.red),
                              onPressed: () {
                                setState(() {
                                  _steps.removeAt(entry.key);
                                });
                              },
                            ),
                          ),
                        );
                      }).toList(),
                    ],
                    
                    if (_steps.isEmpty) ...[
                      const SizedBox(height: 8),
                      const Center(
                        child: Text(
                          'No hay pasos aún',
                          style: TextStyle(fontStyle: FontStyle.italic, color: Colors.grey),
                        ),
                      ),
                    ],
                  ],
                ),
              ),
            ),
            const SizedBox(height: 16),

            // SECCIÓN OPCIONES
            Card(
              elevation: 2,
              child: Padding(
                padding: const EdgeInsets.all(12),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Opciones de la receta',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 16),
                    
                    // CATEGORÍA
                    DropdownButtonFormField<String>(
                      value: _selectedCategory,
                      decoration: const InputDecoration(
                        labelText: 'Categoría',
                        border: OutlineInputBorder(),
                        filled: true,
                        fillColor: Colors.white,
                      ),
                      items: AppConstants.recipeCategories.map((category) {
                        return DropdownMenuItem(
                          value: category,
                          child: Text(category),
                        );
                      }).toList(),
                      onChanged: (value) {
                        setState(() {
                          _selectedCategory = value!;
                        });
                      },
                    ),
                    const SizedBox(height: 16),
                    
                    // TIEMPO
                    DropdownButtonFormField<int>(
                      value: _selectedTime,
                      decoration: const InputDecoration(
                        labelText: 'Tiempo de preparación (minutos)',
                        border: OutlineInputBorder(),
                        filled: true,
                        fillColor: Colors.white,
                      ),
                      items: AppConstants.preparationTimes.map((time) {
                        return DropdownMenuItem(
                          value: time,
                          child: Text('$time minutos'),
                        );
                      }).toList(),
                      onChanged: (value) {
                        setState(() {
                          _selectedTime = value!;
                        });
                      },
                    ),
                    const SizedBox(height: 16),
                    
                    // DIFICULTAD
                    DropdownButtonFormField<String>(
                      value: _selectedDifficulty,
                      decoration: const InputDecoration(
                        labelText: 'Dificultad',
                        border: OutlineInputBorder(),
                        filled: true,
                        fillColor: Colors.white,
                      ),
                      items: const [
                        DropdownMenuItem(
                          value: 'easy',
                          child: Row(
                            children: [
                              Icon(Icons.emoji_emotions, color: Colors.green),
                              SizedBox(width: 8),
                              Text('Fácil'),
                            ],
                          ),
                        ),
                        DropdownMenuItem(
                          value: 'medium',
                          child: Row(
                            children: [
                              Icon(Icons.emoji_objects, color: Colors.orange),
                              SizedBox(width: 8),
                              Text('Media'),
                            ],
                          ),
                        ),
                        DropdownMenuItem(
                          value: 'hard',
                          child: Row(
                            children: [
                              Icon(Icons.emoji_flags, color: Colors.red),
                              SizedBox(width: 8),
                              Text('Difícil'),
                            ],
                          ),
                        ),
                      ],
                      onChanged: (value) {
                        setState(() {
                          _selectedDifficulty = value!;
                        });
                      },
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 24),

            // BOTÓN GUARDAR
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () => _saveRecipe(context),
                style: ElevatedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(vertical: 18),
                  backgroundColor: Theme.of(context).colorScheme.primary,
                  foregroundColor: Theme.of(context).colorScheme.onPrimary,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  elevation: 4,
                ),
                child: const Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.save, size: 20),
                    SizedBox(width: 12),
                    Text(
                      'GUARDAR RECETA',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 8),
          ],
        ),
      ),
    );
  }

  @override
  void dispose() {
    _titleController.dispose();
    _descriptionController.dispose();
    _ingredientController.dispose();
    _stepController.dispose();
    super.dispose();
  }
}