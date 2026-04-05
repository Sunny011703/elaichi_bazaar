import 'package:inox_project/data/models/dummy_category_model.dart';

abstract class ICategoryRepository {
  Future<List<CategoryModel>> getCategories();
  Future<CategoryModel> getCategoryByName(String name);
}