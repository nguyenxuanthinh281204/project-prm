import 'package:supermarket_manager_system/domain/models/supplier_list_item.dart';
import 'package:supermarket_manager_system/utils/api_client.dart';
import 'package:supermarket_manager_system/utils/api_constants.dart';

class SupplierApiService {
  Future<List<SupplierListItem>> getSuppliers() async {
    final response = await ApiClient.get(ApiConstants.suppliersPath);
    return (response as List)
        .map((item) => SupplierListItem.fromJson(item as Map<String, dynamic>))
        .toList();
  }

  Future<SupplierListItem> getSupplierById(int id) async {
    final response = await ApiClient.get('${ApiConstants.suppliersPath}/$id');
    return SupplierListItem.fromJson(response as Map<String, dynamic>);
  }

  Future<void> createSupplier({
    required String supplierName,
    String? companyName,
    String? email,
    String? phone,
    String? address,
    String? status,
  }) async {
    await ApiClient.post(
      ApiConstants.suppliersPath,
      body: {
        'supplierName': supplierName.trim(),
        'companyName': companyName?.trim() ?? '',
        'email': email?.trim() ?? '',
        'phone': phone?.trim() ?? '',
        'address': address?.trim() ?? '',
        'status': status?.trim() ?? 'Active',
      },
    );
  }

  Future<void> updateSupplier({
    required int id,
    required String supplierName,
    String? companyName,
    String? email,
    String? phone,
    String? address,
    String? status,
  }) async {
    await ApiClient.put(
      '${ApiConstants.suppliersPath}/$id',
      body: {
        'supplierName': supplierName.trim(),
        'companyName': companyName?.trim() ?? '',
        'email': email?.trim() ?? '',
        'phone': phone?.trim() ?? '',
        'address': address?.trim() ?? '',
        'status': status?.trim() ?? 'Active',
      },
    );
  }

  Future<void> deleteSupplier(int id) async {
    await ApiClient.delete('${ApiConstants.suppliersPath}/$id');
  }
}

