import 'package:supermarket_manager_system/domain/models/category_option.dart';
import 'package:supermarket_manager_system/domain/models/create_product_request.dart';
import 'package:supermarket_manager_system/domain/models/product_detail.dart';
import 'package:supermarket_manager_system/domain/models/product_list_item.dart';
import 'package:supermarket_manager_system/domain/models/supplier_option.dart';
import 'package:supermarket_manager_system/domain/models/update_product_request.dart';
import 'package:supermarket_manager_system/utils/api_client.dart';
import 'package:supermarket_manager_system/utils/api_constants.dart';

class ProductApiService {
  Future<List<ProductListItem>> getProducts() async {
    final response = await ApiClient.get(ApiConstants.productsPath);
    return (response as List)
        .map((item) => ProductListItem.fromJson(item as Map<String, dynamic>))
        .toList();
  }

  Future<ProductDetail> getProductById(int id) async {
    final response = await ApiClient.get('${ApiConstants.productsPath}/$id');
    return ProductDetail.fromJson(response as Map<String, dynamic>);
  }

  Future<ProductDetail> createProduct(CreateProductRequest request) async {
    final response = await ApiClient.post(
      ApiConstants.productsPath,
      body: request.toJson(),
    );
    return ProductDetail.fromJson(response as Map<String, dynamic>);
  }

  Future<void> deleteProduct(int id) async {
    await ApiClient.delete('${ApiConstants.productsPath}/$id');
  }

  Future<ProductDetail> updateProduct(int id, UpdateProductRequest request) async {
    final response = await ApiClient.put(
      '${ApiConstants.productsPath}/$id',
      body: request.toJson(),
    );
    return ProductDetail.fromJson(response as Map<String, dynamic>);
  }

  Future<List<SupplierOption>> getSupplierOptions() async {
    final response = await ApiClient.get('${ApiConstants.suppliersPath}/options');
    return (response as List)
        .map((item) => SupplierOption.fromJson(item as Map<String, dynamic>))
        .toList();
  }

  Future<List<CategoryOption>> getCategoryOptions() async {
    final response = await ApiClient.get('${ApiConstants.categoriesPath}/options');
    return (response as List)
        .map((item) => CategoryOption.fromJson(item as Map<String, dynamic>))
        .toList();
  }
}

