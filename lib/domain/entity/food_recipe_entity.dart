class FoodRecipeEntity {
  final String title;
  final List<String> ingredients;
  final List<String> steps;

  const FoodRecipeEntity({
    required this.title,
    required this.ingredients,
    required this.steps,
  });
}
