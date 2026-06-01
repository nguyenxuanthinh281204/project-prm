import 'package:supermarket_manager_system/domain/models/category_list_item.dart';

class CategoryApiService {
  static final List<CategoryListItem> _categories = [
    const CategoryListItem(id: 1, name: 'Beverages', status: 'Active', createdAt: '2026-05-01T10:00:00Z'),
    const CategoryListItem(id: 2, name: 'Snacks & Sweets', status: 'Active', createdAt: '2026-05-02T11:30:00Z'),
    const CategoryListItem(id: 3, name: 'Fresh Fruits', status: 'Active', createdAt: '2026-05-03T09:15:00Z'),
    const CategoryListItem(id: 4, name: 'Vegetables', status: 'Active', createdAt: '2026-05-04T08:45:00Z'),
    const CategoryListItem(id: 5, name: 'Dairy & Eggs', status: 'Active', createdAt: '2026-05-05T14:20:00Z'),
    const CategoryListItem(id: 6, name: 'Bakery & Bread', status: 'Active', createdAt: '2026-05-06T07:10:00Z'),
    const CategoryListItem(id: 7, name: 'Meat & Seafood', status: 'Active', createdAt: '2026-05-07T12:00:00Z'),
    const CategoryListItem(id: 8, name: 'Frozen Foods', status: 'Inactive', createdAt: '2026-05-08T16:40:00Z'),
  ];

  Future<List<CategoryListItem>> getCategories() async {
    await Future.delayed(const Duration(milliseconds: 300));
    return List.from(_categories);
  }

  Future<CategoryListItem> getCategoryById(int id) async {
    await Future.delayed(const Duration(milliseconds: 200));
    return _categories.firstWhere(
      (c) => c.id == id,
      orElse: () => throw Exception('Category not found'),
    );
  }

  Future<CategoryListItem> createCategory({
    required String name,
    required String status,
  }) async {
    await Future.delayed(const Duration(milliseconds: 400));
    final newId = _categories.isEmpty ? 1 : _categories.map((c) => c.id).reduce((a, b) => a > b ? a : b) + 1;
    final newCategory = CategoryListItem(
      id: newId,
      name: name,
      status: status,
      createdAt: DateTime.now().toIso8601String(),
    );
    _categories.add(newCategory);
    return newCategory;
  }

  Future<CategoryListItem> updateCategory({
    required int id,
    required String name,
    required String status,
  }) async {
    await Future.delayed(const Duration(milliseconds: 400));
    final index = _categories.indexWhere((c) => c.id == id);
    if (index == -1) {
      throw Exception('Category not found');
    }
    final updatedCategory = CategoryListItem(
      id: id,
      name: name,
      status: status,
      createdAt: _categories[index].createdAt,
    );
    _categories[index] = updatedCategory;
    return updatedCategory;
  }

  Future<void> deleteCategory(int id) async {
    await Future.delayed(const Duration(milliseconds: 300));
    final index = _categories.indexWhere((c) => c.id == id);
    if (index == -1) {
      throw Exception('Category not found');
    }
    _categories.removeAt(index);
  }
}
