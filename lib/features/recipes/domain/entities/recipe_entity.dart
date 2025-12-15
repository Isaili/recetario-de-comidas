class RecipeEntity {
  final int id;
  final String title;
  final String description;
  final List<String> ingredients;
  final List<String> steps;
  final String category;
  final int preparationTime; // en minutos
  final String difficulty; // ⚠️ CAMBIADO: Ahora es String
  final double rating;
  final DateTime createdAt;
  final bool isFavorite;
  

  RecipeEntity({
    required this.id,
    required this.title,
    required this.description,
    required this.ingredients,
    required this.steps,
    required this.category,
    required this.preparationTime,
    required this.difficulty, // ⚠️ CAMBIADO: Ahora es String
    this.rating = 0.0,
    required this.createdAt,
    this.isFavorite = false,
   
  });

  RecipeEntity copyWith({
    int? id,
    String? title,
    String? description,
    List<String>? ingredients,
    List<String>? steps,
    String? category,
    int? preparationTime,
    String? difficulty, // ⚠️ CAMBIADO: Ahora es String
    double? rating,
    DateTime? createdAt,
    bool? isFavorite,
    
  }) {
    return RecipeEntity(
      id: id ?? this.id,
      title: title ?? this.title,
      description: description ?? this.description,
      ingredients: ingredients ?? this.ingredients,
      steps: steps ?? this.steps,
      category: category ?? this.category,
      preparationTime: preparationTime ?? this.preparationTime,
      difficulty: difficulty ?? this.difficulty, // ⚠️ CAMBIADO
      rating: rating ?? this.rating,
      createdAt: createdAt ?? this.createdAt,
      isFavorite: isFavorite ?? this.isFavorite,
     
    );
  }
}

