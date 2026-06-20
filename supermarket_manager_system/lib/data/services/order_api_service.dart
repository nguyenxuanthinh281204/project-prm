import 'package:supermarket_manager_system/domain/models/dashboard_summary.dart';
import 'package:supermarket_manager_system/domain/models/dashboard_transaction.dart';
import 'package:supermarket_manager_system/domain/models/checkout_invoice.dart';
import 'package:supermarket_manager_system/domain/models/order_detail.dart';
import 'package:supermarket_manager_system/domain/models/order_list_item.dart';
import 'package:supermarket_manager_system/utils/api_client.dart';
import 'package:supermarket_manager_system/utils/api_constants.dart';

class OrderApiService {
  Future<List<OrderListItem>> getOrders() async {
    final response = await ApiClient.get(ApiConstants.ordersPath);
    return (response as List)
        .map((item) => OrderListItem.fromJson(item as Map<String, dynamic>))
        .toList();
  }

  Future<OrderDetail> getOrderDetail(int orderId) async {
    final response = await ApiClient.get('${ApiConstants.ordersPath}/$orderId');
    return OrderDetail.fromJson(response as Map<String, dynamic>);
  }

  Future<DashboardSummary> getDashboardSummary() async {
    final response = await ApiClient.get(ApiConstants.dashboardPath);
    return DashboardSummary.fromJson(response as Map<String, dynamic>);
  }

  Future<List<DashboardTransaction>> getTodayTransactions() async {
    final response = await ApiClient.get(ApiConstants.dashboardTransactionsPath);
    return (response as List)
        .map((item) => DashboardTransaction.fromJson(item as Map<String, dynamic>))
        .toList();
  }

  Future<CheckoutInvoice> checkout({
    required int cashierId,
    required String customerName,
    required String customerPhone,
    required String paymentMethod,
    required double paid,
    required double discountPercent,
    int? discountId,
    String salesPoint = 'Main Store',
    required List<Map<String, dynamic>> items,
  }) async {
    final response = await ApiClient.post(
      '${ApiConstants.ordersPath}/checkout',
      body: {
        'cashierId': cashierId,
        'customerName': customerName,
        'customerPhone': customerPhone,
        'paymentMethod': paymentMethod,
        'paid': paid,
        'discountPercent': discountPercent,
        'discountId': discountId,
        'salesPoint': salesPoint,
        'items': items,
      },
    );
    return CheckoutInvoice.fromJson(response as Map<String, dynamic>);
  }
}

