import 'package:equatable/equatable.dart';
import '../../../domain/entity/food_recipe_entity.dart';

abstract class RecipeState extends Equatable {
  @override
  List<Object?> get props => [];
}

class RecipeInitial extends RecipeState {}

class RecipeLoading extends RecipeState {}

class RecipeLoaded extends RecipeState {
  final FoodRecipeEntity recipe;

  RecipeLoaded(this.recipe);

  @override
  List<Object?> get props => [recipe];
}

class RecipeError extends RecipeState {
  final String message;

  RecipeError(this.message);

  @override
  List<Object?> get props => [message];
}
