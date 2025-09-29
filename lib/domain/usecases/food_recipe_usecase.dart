import 'package:food_recipe/domain/entity/food_recipe_entity.dart';
import 'package:food_recipe/domain/repository/food_recipe_repo.dart';

class GenerateRecipeUseCase{
  final FoodRepository foodRepository;
  GenerateRecipeUseCase(this.foodRepository);

  Future<FoodRecipeEntity> call({String?prompt, String?imagePath}){
    return foodRepository.getFoodRecipe(prompt: prompt, imagePath: imagePath);
  }
}