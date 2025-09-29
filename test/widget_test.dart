import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:google_generative_ai/google_generative_ai.dart';

import 'package:food_recipe/main.dart';
import 'package:food_recipe/data/datasources/remote_data_source.dart';
import 'package:food_recipe/data/repositories/recipe_repo_imp.dart';
import 'package:food_recipe/domain/usecases/food_recipe_usecase.dart';
import 'package:food_recipe/presentation/bloc/recipe_bloc.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  testWidgets('App loads RecipePage', (WidgetTester tester) async {
    // load .env (for apiKey)
    await dotenv.load(fileName: ".env");

    final apiKey = dotenv.env['GEMINI_API_KEY'] ?? '';
    final model = GenerativeModel(
      model: "models/gemini-2.5-flash",
      apiKey: apiKey,
    );

    // setup data layer same as main.dart
    final remoteDataSource = RecipeRemoteDataSourceImpl(model);
    final repository = FoodRepositoryImp(remoteDataSource);
    final generateRecipeUseCase = GenerateRecipeUseCase(repository);

    await tester.pumpWidget(
      BlocProvider(
        create: (_) => RecipeBloc(generateRecipeUseCase),
        child: MaterialApp(
          home: MyApp(generateRecipeUseCase: generateRecipeUseCase),
        ),
      ),
    );

    // Verify initial text
    expect(find.text("Enter a prompt or select an image to generate a recipe"), findsOneWidget);
  });
}
