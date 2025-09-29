import 'dart:io';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import '../models/recipe_model.dart';
import 'package:google_generative_ai/google_generative_ai.dart';

abstract class RecipeRemoteDataSource {
  Future<RecipeModel> generateRecipe({String? prompt, String? imagePath});
}

class RecipeRemoteDataSourceImpl implements RecipeRemoteDataSource {
  final GenerativeModel model;

  RecipeRemoteDataSourceImpl(this.model);

  @override
  Future<RecipeModel> generateRecipe({String? prompt, String? imagePath}) async {
    try {
      final content = <Content>[];

      // Add user prompt if provided
      if (prompt != null && prompt.isNotEmpty) {
        content.add(Content.text(
            "Generate a clear recipe for $prompt in JSON format with fields: title, ingredients, and steps. "
                "If an image is provided, use it; otherwise rely on the text prompt."
        ));
      }

      // Add image if provided
      if (imagePath != null && imagePath.isNotEmpty) {
        content.add(
          Content.data("image/jpeg", await File(imagePath).readAsBytes()),
        );
      }

      final response = await model.generateContent(content);

      final text = response.text ?? "Recipe not generated";
      print("🔹 Gemini raw response: $text"); // Debugging log

      return RecipeModel.fromGeminiResponse(text);
    } catch (e) {
      print("❌ Error generating recipe: $e");
      return RecipeModel(
        title: "Error",
        ingredients: [],
        steps: [],
      );
    }
  }
}
