import 'package:flutter/material.dart';
import 'package:inox_project/data/models/dummy_category_model.dart';
import 'package:inox_project/domain/repositories/i_category_repository.dart';

class CategoryViewModel extends ChangeNotifier {
  final ICategoryRepository repository;

  List<CategoryModel>category = [];
  bool _isLoading = false;
  String? _errorMessage;

  CategoryViewModel({required ICategoryRepository repository}) : repository = repository;

  List<CategoryModel> get categories => category;
  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;

  Future<void> loadCategories() async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      category = await repository.getCategories();
      _errorMessage = null;
    } catch (e) {
      _errorMessage = e.toString();
      category = [];
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }


  Future<CategoryModel?> searchCategory(String name) async {
    try {
      return await repository.getCategoryByName(name);
    } catch (e) {
      _errorMessage = e.toString();
      notifyListeners();
      return null;
    }
  }
  void clearError() {
    _errorMessage = null;
    notifyListeners();
  }
}