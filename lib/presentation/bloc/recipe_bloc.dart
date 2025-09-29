import 'package:bloc/bloc.dart';
import '../../domain/usecases/food_recipe_usecase.dart';
import 'recipe_event.dart';
import 'recipe_state.dart';

class RecipeBloc extends Bloc<RecipeEvent, RecipeState> {
  final GenerateRecipeUseCase generateRecipe;

  RecipeBloc(this.generateRecipe) : super(RecipeInitial()) {
    on<GenerateRecipeEvent>(_onGenerateRecipe);
  }

  Future<void> _onGenerateRecipe(
      GenerateRecipeEvent event, Emitter<RecipeState> emit) async {
    emit(RecipeLoading());
    try {
      final recipe = await generateRecipe(
        prompt: event.prompt,
        imagePath: event.imagePath,
      );
      emit(RecipeLoaded(recipe));
    } catch (e) {
      emit(RecipeError(e.toString()));
    }
  }
}
