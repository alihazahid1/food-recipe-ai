


import 'package:food_recipe/data/datasources/remote_data_source.dart';
import 'package:food_recipe/domain/entity/food_recipe_entity.dart';
import 'package:food_recipe/domain/repository/food_recipe_repo.dart';

class FoodRepositoryImp extends FoodRepository{
  final RecipeRemoteDataSource remoteDataSource;

  FoodRepositoryImp(this.remoteDataSource);
  @override
  Future<FoodRecipeEntity> getFoodRecipe({String? prompt, String?imagePath}) async{
    final model = await remoteDataSource.generateRecipe(prompt: prompt, imagePath: imagePath);
    return model.toEntity();
  }
}

