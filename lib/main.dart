import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:food_recipe/domain/usecases/food_recipe_usecase.dart';
import 'package:food_recipe/presentation/bloc/recipe_bloc.dart';
import 'package:food_recipe/presentation/screens/recipe_screen.dart';
import 'package:food_recipe/data/datasources/remote_data_source.dart';
import 'package:google_generative_ai/google_generative_ai.dart';
import 'data/repositories/recipe_repo_imp.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await dotenv.load(fileName: ".env");

  // Initialize Generative Model
  final apiKey = dotenv.env['GEMINI_API_KEY'] ?? '';
  final model = GenerativeModel(
    model: "models/gemini-2.5-flash",
    apiKey: apiKey,
  );

  // Initialize data layer
  final remoteDataSource = RecipeRemoteDataSourceImpl(model);
  final repository = FoodRepositoryImp(remoteDataSource);

  // Initialize use case
  final generateRecipeUseCase = GenerateRecipeUseCase(repository);

  runApp(MyApp(generateRecipeUseCase: generateRecipeUseCase));
}

class MyApp extends StatelessWidget {
  final GenerateRecipeUseCase generateRecipeUseCase;
  const MyApp({super.key, required this.generateRecipeUseCase});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      // ✅ Provide the BLoC once at the top-level
      create: (_) => RecipeBloc(generateRecipeUseCase),
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'Food Recipe',
        theme: ThemeData(primarySwatch: Colors.blue),
        home: const RecipePage(), // Make RecipePage const if possible
      ),
    );
  }
}
