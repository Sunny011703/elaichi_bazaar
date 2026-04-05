import 'package:inox_project/core/constants/app_images.dart';
import 'package:inox_project/data/models/dummy_category_model.dart';

class CategoryLocalDataSource {
  static final List<CategoryModel> _categories = [
    CategoryModel(
      name: "Green Elaichi Essentials",
      image: AppAssets.elaichiImg2,
    ),
    CategoryModel(
      name: "Aroma Cardamom Pods",
      image: AppAssets.elaichiImg1,
    ),
    CategoryModel(
      name: "Royal Elaichi Bazaar",
      image: AppAssets.elaichiImg3,
    ),
    CategoryModel(
      name: "Fresh Green Cardamom Hub",
      image: AppAssets.elaichiImg4,
    ),
    CategoryModel(
      name: "Elaichi Valley",
      image: AppAssets.elaichiImg5,
    ),
    CategoryModel(
      name: "Premium Choti Elaichi",
      image: AppAssets.elaichiImg6,
    ),
    CategoryModel(
      name: "Cardamom Spice World",
      image: AppAssets.elaichiImg7,
    ),
    CategoryModel(
      name: "Elaichi Delight Store",
      image: AppAssets.elaichiImg8,
    ),
    CategoryModel(
      name: "Organic Elaichi Nook",
      image: AppAssets.elaichiImg9,
    ),
    CategoryModel(
      name: "True Cardamom Harvest",
      image:AppAssets.elaichiImg1,
    ),
  ];

  Future<List<CategoryModel>> getCategories() async {
    await Future.delayed(Duration(milliseconds: 500));
    return _categories;
  }

  Future<CategoryModel> getCategoryByName(String name) async {
    await Future.delayed(Duration(milliseconds: 300));
    final category = _categories.firstWhere(
          (cat) => cat.name.toLowerCase().contains(name.toLowerCase()),
      orElse: () => throw Exception('Category not found'),
    );
    return category;
  }
}