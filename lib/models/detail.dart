class MealDetail {
  final String id;
  final String name;
  final String instructions;
  final String thumb;
  final String youtube;
  final List<Map<String, String>> ingredients; // [{ingredient, measure}, ...]

  MealDetail({
    required this.id,
    required this.name,
    required this.instructions,
    required this.thumb,
    required this.youtube,
    required this.ingredients,
  });

  factory MealDetail.fromJson(Map<String, dynamic> json) {
    final ingredients = <Map<String, String>>[];
    for (int i = 1; i <= 20; i++) {
      final ing = json['strIngredient$i']?.toString().trim() ?? '';
      final mea = json['strMeasure$i']?.toString().trim() ?? '';
      if (ing.isNotEmpty) {
        ingredients.add({'ingredient': ing, 'measure': mea});
      }
    }
    return MealDetail(
      id: json['idMeal'] ?? '',
      name: json['strMeal'] ?? '',
      instructions: json['strInstructions'] ?? '',
      thumb: json['strMealThumb'] ?? '',
      youtube: json['strYoutube'] ?? '',
      ingredients: ingredients,
    );
  }
}
