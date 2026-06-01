import 'package:supermarket_manager_system/domain/models/customer_detail.dart';
import 'package:supermarket_manager_system/domain/models/customer_list_item.dart';
import 'package:supermarket_manager_system/domain/models/order_list_item.dart';

class CustomerApiService {
  static final List<CustomerListItem> _customers = [
    const CustomerListItem(id: 1, name: 'Nguyen Van A', phone: '0901234567', points: 150, totalPurchases: 12, totalAmount: 1250000, discountPercent: 5.0),
    const CustomerListItem(id: 2, name: 'Tran Thi B', phone: '0912345678', points: 340, totalPurchases: 25, totalAmount: 3450000, discountPercent: 10.0),
    const CustomerListItem(id: 3, name: 'Le Van C', phone: '0923456789', points: 50, totalPurchases: 4, totalAmount: 480000, discountPercent: 0.0),
    const CustomerListItem(id: 4, name: 'Pham Minh D', phone: '0934567890', points: 890, totalPurchases: 67, totalAmount: 9800000, discountPercent: 15.0),
    const CustomerListItem(id: 5, name: 'Hoang Thi E', phone: '0945678901', points: 0, totalPurchases: 0, totalAmount: 0, discountPercent: 0.0),
  ];

  static final Map<int, List<OrderListItem>> _customerOrders = {
    1: [
      OrderListItem(
        id: 101,
        orderNo: 'ORD-00101',
        orderDateTime: '2026-05-20 14:30',
        customerName: 'Nguyen Van A',
        customerPhone: '0901234567',
        total: 150000.0,
        discountPercent: 5.0,
        payable: 142500.0,
        paid: 150000.0,
        paymentMethod: 'Cash',
        status: 'Completed',
        cashierName: 'Mock Cashier User',
        createdAt: DateTime.parse('2026-05-20T14:30:00Z'),
      ),
      OrderListItem(
        id: 102,
        orderNo: 'ORD-00102',
        orderDateTime: '2026-05-22 09:15',
        customerName: 'Nguyen Van A',
        customerPhone: '0901234567',
        total: 300000.0,
        discountPercent: 5.0,
        payable: 285000.0,
        paid: 300000.0,
        paymentMethod: 'Momo',
        status: 'Completed',
        cashierName: 'Mock Cashier User',
        createdAt: DateTime.parse('2026-05-22T09:15:00Z'),
      ),
    ],
    2: [
      OrderListItem(
        id: 201,
        orderNo: 'ORD-00201',
        orderDateTime: '2026-05-18 18:45',
        customerName: 'Tran Thi B',
        customerPhone: '0912345678',
        total: 500000.0,
        discountPercent: 10.0,
        payable: 450000.0,
        paid: 500000.0,
        paymentMethod: 'Banking',
        status: 'Completed',
        cashierName: 'Mock Cashier User',
        createdAt: DateTime.parse('2026-05-18T18:45:00Z'),
      ),
    ],
  };

  Future<List<CustomerListItem>> getCustomers() async {
    await Future.delayed(const Duration(milliseconds: 300));
    return List.from(_customers);
  }

  Future<CustomerDetail> getCustomerDetail(int customerId) async {
    await Future.delayed(const Duration(milliseconds: 250));
    final item = _customers.firstWhere(
      (c) => c.id == customerId,
      orElse: () => throw Exception('Customer not found'),
    );
    return CustomerDetail(
      id: item.id,
      name: item.name,
      phone: item.phone,
      points: item.points,
      totalPurchases: item.totalPurchases,
      totalAmount: item.totalAmount,
      discountId: item.discountPercent > 0 ? (item.discountPercent == 5.0 ? 1 : 2) : null,
      discountName: item.discountPercent > 0 ? 'VIP Member Discount ${item.discountPercent.toInt()}%' : 'None',
      createdAt: '2026-01-10T08:00:00Z',
      updatedAt: '2026-05-30T16:00:00Z',
    );
  }

  Future<CustomerListItem> getCustomerByPhone(String phone) async {
    await Future.delayed(const Duration(milliseconds: 200));
    final cleanPhone = phone.trim();
    final index = _customers.indexWhere((c) => c.phone == cleanPhone);
    if (index == -1) {
      throw Exception('Customer not found by phone: $cleanPhone');
    }
    return _customers[index];
  }

  Future<CustomerListItem> createCustomer({
    required String name,
    required String phone,
    double? totalAmount,
  }) async {
    await Future.delayed(const Duration(milliseconds: 400));
    final cleanPhone = phone.trim();
    if (_customers.any((c) => c.phone == cleanPhone)) {
      throw Exception('A customer with this phone number already exists.');
    }
    final newId = _customers.isEmpty ? 1 : _customers.map((c) => c.id).reduce((a, b) => a > b ? a : b) + 1;
    final newCustomer = CustomerListItem(
      id: newId,
      name: name.trim(),
      phone: cleanPhone,
      points: 0,
      totalPurchases: totalAmount != null ? 1 : 0,
      totalAmount: totalAmount ?? 0.0,
      discountPercent: 0.0,
    );
    _customers.add(newCustomer);
    return newCustomer;
  }

  Future<CustomerListItem> updateCustomer({
    required int customerId,
    required String name,
    required String phone,
    double? totalAmount,
  }) async {
    await Future.delayed(const Duration(milliseconds: 400));
    final index = _customers.indexWhere((c) => c.id == customerId);
    if (index == -1) {
      throw Exception('Customer not found');
    }
    final existing = _customers[index];
    final updated = CustomerListItem(
      id: customerId,
      name: name.trim(),
      phone: phone.trim(),
      points: existing.points,
      totalPurchases: existing.totalPurchases,
      totalAmount: totalAmount ?? existing.totalAmount,
      discountPercent: existing.discountPercent,
    );
    _customers[index] = updated;
    return updated;
  }

  Future<List<OrderListItem>> getCustomerOrderHistory(int customerId) async {
    await Future.delayed(const Duration(milliseconds: 300));
    return _customerOrders[customerId] ?? [];
  }
}
