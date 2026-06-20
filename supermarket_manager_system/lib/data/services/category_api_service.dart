import 'package:supermarket_manager_system/domain/models/category_list_item.dart';
import 'package:supermarket_manager_system/utils/api_client.dart';
import 'package:supermarket_manager_system/utils/api_constants.dart';

class CategoryApiService {
  Future<List<CategoryListItem>> getCategories() async {
    final response = await ApiClient.get(ApiConstants.categoriesPath);
    return (response as List)
        .map((item) => CategoryListItem.fromJson(item as Map<String, dynamic>))
        .toList();
  }

  Future<CategoryListItem> getCategoryById(int id) async {
    final response = await ApiClient.get('${ApiConstants.categoriesPath}/$id');
    return CategoryListItem.fromJson(response as Map<String, dynamic>);
  }

  Future<CategoryListItem> createCategory({
    required String name,
    required String status,
  }) async {
    final response = await ApiClient.post(
      ApiConstants.categoriesPath,
      body: {
        'name': name,
        'status': status,
      },
    );
    return CategoryListItem.fromJson(response as Map<String, dynamic>);
  }

  Future<CategoryListItem> updateCategory({
    required int id,
    required String name,
    required String status,
  }) async {
    final response = await ApiClient.put(
      '${ApiConstants.categoriesPath}/$id',
      body: {
        'name': name,
        'status': status,
      },
    );
    return CategoryListItem.fromJson(response as Map<String, dynamic>);
  }

  Future<void> deleteCategory(int id) async {
    await ApiClient.delete('${ApiConstants.categoriesPath}/$id');
  }
}

