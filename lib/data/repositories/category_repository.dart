import 'package:inox_project/data/dummy/dummy_category.dart';
import 'package:inox_project/data/models/dummy_category_model.dart';
import 'package:inox_project/domain/repositories/i_category_repository.dart';

class CategoryRepository implements ICategoryRepository {
  final CategoryLocalDataSource localDataSource;

  CategoryRepository({required this.localDataSource});

  @override
  Future<List<CategoryModel>> getCategories() async {
    try {
      return await localDataSource.getCategories();
    } catch (e) {
      throw Exception('Failed to fetch categories: $e');
    }
  }

  @override
  Future<CategoryModel> getCategoryByName(String name) async {
    try {
      return await localDataSource.getCategoryByName(name);
    } catch (e) {
      throw Exception('Failed to fetch category: $e');
    }
  }
}