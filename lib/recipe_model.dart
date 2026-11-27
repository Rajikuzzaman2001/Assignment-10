class RecipeResponse {
  final List<Recipe> recipes;

  RecipeResponse({required this.recipes});

  factory RecipeResponse.fromJson(Map<String, dynamic> json) {
    final list = (json['recipes'] as List<dynamic>? ?? [])
        .map((item) => Recipe.fromJson(item as Map<String, dynamic>))
        .toList();

    return RecipeResponse(recipes: list);
  }
}

class Recipe {
  final String title;
  final String description;
  final List<String> ingredients;

  Recipe({
    required this.title,
    required this.description,
    required this.ingredients,
  });

  factory Recipe.fromJson(Map<String, dynamic> json) {
    return Recipe(
      title: json['title'] as String? ?? '',
      description: json['description'] as String? ?? '',
      ingredients: List<String>.from(json['ingredients'] as List<dynamic>? ?? []),
    );
  }
}