import 'package:equatable/equatable.dart';

abstract class RecipeEvent extends Equatable {
  @override
  List<Object?> get props => [];
}

class GenerateRecipeEvent extends RecipeEvent {
  final String? prompt;
  final String? imagePath;

  GenerateRecipeEvent({this.prompt, this.imagePath});

  @override
  List<Object?> get props => [prompt, imagePath];
}
