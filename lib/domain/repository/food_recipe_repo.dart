import 'package:food_recipe/domain/entity/food_recipe_entity.dart';


abstract class FoodRepository{
  Future<FoodRecipeEntity> getFoodRecipe({String? prompt, String?imagePath});
}
