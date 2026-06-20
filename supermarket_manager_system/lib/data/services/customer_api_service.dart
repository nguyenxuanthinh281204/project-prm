import 'package:supermarket_manager_system/domain/models/customer_detail.dart';
import 'package:supermarket_manager_system/domain/models/customer_list_item.dart';
import 'package:supermarket_manager_system/domain/models/order_list_item.dart';
import 'package:supermarket_manager_system/utils/api_client.dart';
import 'package:supermarket_manager_system/utils/api_constants.dart';

class CustomerApiService {
  Future<List<CustomerListItem>> getCustomers() async {
    final response = await ApiClient.get(ApiConstants.customersPath);
    return (response as List)
        .map((item) => CustomerListItem.fromJson(item as Map<String, dynamic>))
        .toList();
  }

  Future<CustomerDetail> getCustomerDetail(int customerId) async {
    final response = await ApiClient.get('${ApiConstants.customersPath}/$customerId');
    return CustomerDetail.fromJson(response as Map<String, dynamic>);
  }

  Future<CustomerListItem> getCustomerByPhone(String phone) async {
    final response = await ApiClient.get(
      '${ApiConstants.customersPath}/by-phone',
      queryParams: {'phone': phone.trim()},
    );
    return CustomerListItem.fromJson(response as Map<String, dynamic>);
  }

  Future<CustomerListItem> createCustomer({
    required String name,
    required String phone,
    double? totalAmount,
  }) async {
    final response = await ApiClient.post(
      ApiConstants.customersPath,
      body: {
        'name': name.trim(),
        'phone': phone.trim(),
        'totalAmount': totalAmount ?? 0.0,
      },
    );
    return CustomerListItem.fromJson(response as Map<String, dynamic>);
  }

  Future<CustomerListItem> updateCustomer({
    required int customerId,
    required String name,
    required String phone,
    double? totalAmount,
  }) async {
    final response = await ApiClient.put(
      '${ApiConstants.customersPath}/$customerId',
      body: {
        'name': name.trim(),
        'phone': phone.trim(),
        'totalAmount': totalAmount ?? 0.0,
      },
    );
    return CustomerListItem.fromJson(response as Map<String, dynamic>);
  }

  Future<List<OrderListItem>> getCustomerOrderHistory(int customerId) async {
    final response = await ApiClient.get('${ApiConstants.customersPath}/$customerId/history');
    return (response as List)
        .map((item) => OrderListItem.fromJson(item as Map<String, dynamic>))
        .toList();
  }
}

