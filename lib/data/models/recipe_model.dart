import 'dart:convert';
import '../../domain/entity/food_recipe_entity.dart';

class RecipeModel {
  final String title;
  final List<String> ingredients;
  final List<String> steps;

  const RecipeModel({
    required this.title,
    required this.ingredients,
    required this.steps,
  });

  factory RecipeModel.fromGeminiResponse(String responseText) {
    // Remove ```json and ``` if present
    String cleaned = responseText.replaceAll(RegExp(r'```json'), '')
        .replaceAll('```', '')
        .trim();

    Map<String, dynamic> jsonData;
    try {
      jsonData = json.decode(cleaned);
    } catch (e) {
      // If decoding fails, return empty recipe
      return RecipeModel(title: "Untitled Recipe", ingredients: [], steps: []);
    }

    final title = jsonData['title'] ?? "Untitled Recipe";

    // Ingredients
    List<String> ingredients = [];
    if (jsonData['ingredients'] != null) {
      if (jsonData['ingredients'] is List) {
        for (var item in jsonData['ingredients']) {
          if (item is String) {
            ingredients.add(item);
          } else if (item is Map && item['items'] != null) {
            ingredients.addAll(List<String>.from(item['items']));
          }
        }
      }
    }

    // Steps
    List<String> steps = [];
    if (jsonData['steps'] != null) {
      steps = List<String>.from(jsonData['steps']);
    }

    return RecipeModel(
      title: title,
      ingredients: ingredients,
      steps: steps,
    );
  }

  FoodRecipeEntity toEntity() {
    return FoodRecipeEntity(
      title: title,
      ingredients: ingredients,
      steps: steps,
    );
  }
}
