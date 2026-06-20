import 'package:supermarket_manager_system/domain/models/discount.dart';
import 'package:supermarket_manager_system/utils/api_client.dart';
import 'package:supermarket_manager_system/utils/api_constants.dart';

class DiscountApiService {
  Future<List<Discount>> getDiscounts() async {
    final response = await ApiClient.get(ApiConstants.discountsPath);
    return (response as List)
        .map((item) => Discount.fromJson(item as Map<String, dynamic>))
        .toList();
  }

  Future<Discount> createDiscount(Discount discount) async {
    final body = discount.toJson()..remove('id');
    final response = await ApiClient.post(
      ApiConstants.discountsPath,
      body: body,
    );
    return Discount.fromJson(response as Map<String, dynamic>);
  }

  Future<Discount> updateDiscount(int id, Discount discount) async {
    final body = discount.toJson();
    final response = await ApiClient.put(
      '${ApiConstants.discountsPath}/$id',
      body: body,
    );
    return Discount.fromJson(response as Map<String, dynamic>);
  }

  Future<void> deleteDiscount(int id) async {
    await ApiClient.delete('${ApiConstants.discountsPath}/$id');
  }
}

