import 'package:recipebook/features/recipes/domain/entities/recipe_entity.dart';

class RecipeModel extends RecipeEntity {
  RecipeModel({
    required super.id,
    required super.title,
    required super.description,
    required super.ingredients,
    required super.steps,
    required super.category,
    required super.preparationTime,
    required super.difficulty, // ✅ Ahora es String
    super.rating = 0.0,
    required super.createdAt,
    super.isFavorite = false,
    
  });

  factory RecipeModel.fromJson(Map<String, dynamic> json) {
  return RecipeModel(
    id: json['id'],
    title: json['title'],
    description: json['description'],
    ingredients: (json['ingredients'] as String).split('|'), // ✅ String a List
    steps: (json['steps'] as String).split('|'), // ✅ String a List
    category: json['category'],
    preparationTime: json['preparationTime'],
    difficulty: json['difficulty'] as String,
    rating: (json['rating'] as num).toDouble(),
    createdAt: DateTime.parse(json['createdAt']),
    isFavorite: (json['isFavorite'] as int) == 1, // ✅ int a bool
    
  );
}

  Map<String, dynamic> toJson() {
  return {
    'id': id,
    'title': title,
    'description': description,
    'ingredients': ingredients.join('|'), // ✅ Convierte List a String
    'steps': steps.join('|'), // ✅ Convierte List a String
    'category': category,
    'preparationTime': preparationTime,
    'difficulty': difficulty,
    'rating': rating,
    'createdAt': createdAt.toIso8601String(),
    'isFavorite': isFavorite ? 1 : 0, // ✅ bool a int (1=true, 0=false)
   
  };
}

  RecipeEntity toEntity() {
    return RecipeEntity(
      id: id,
      title: title,
      description: description,
      ingredients: ingredients,
      steps: steps,
      category: category,
      preparationTime: preparationTime,
      difficulty: difficulty, // ✅ Simple String
      rating: rating,
      createdAt: createdAt,
      isFavorite: isFavorite,
     
    );
  }

  static RecipeModel fromEntity(RecipeEntity entity) {
    return RecipeModel(
      id: entity.id,
      title: entity.title,
      description: entity.description,
      ingredients: entity.ingredients,
      steps: entity.steps,
      category: entity.category,
      preparationTime: entity.preparationTime,
      difficulty: entity.difficulty, // ✅ Simple String
      rating: entity.rating,
      createdAt: entity.createdAt,
      isFavorite: entity.isFavorite,
     
    );
  }
}