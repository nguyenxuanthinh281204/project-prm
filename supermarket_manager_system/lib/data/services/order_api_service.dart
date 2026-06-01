import 'package:supermarket_manager_system/domain/models/dashboard_summary.dart';
import 'package:supermarket_manager_system/domain/models/dashboard_transaction.dart';
import 'package:supermarket_manager_system/domain/models/checkout_invoice.dart';
import 'package:supermarket_manager_system/domain/models/order_detail.dart';
import 'package:supermarket_manager_system/domain/models/order_list_item.dart';

class OrderApiService {
  static final List<OrderListItem> _orders = [
    OrderListItem(
      id: 1,
      orderNo: 'ORD-00001',
      orderDateTime: '2026-05-31 08:15',
      customerName: 'Nguyen Van A',
      customerPhone: '0901234567',
      total: 150000.0,
      discountPercent: 5.0,
      payable: 142500.0,
      paid: 150000.0,
      paymentMethod: 'Cash',
      status: 'Completed',
      cashierName: 'Mock Cashier User',
      createdAt: DateTime.parse('2026-05-31T08:15:00Z'),
    ),
    OrderListItem(
      id: 2,
      orderNo: 'ORD-00002',
      orderDateTime: '2026-05-31 08:20',
      customerName: 'Tran Thi B',
      customerPhone: '0912345678',
      total: 500000.0,
      discountPercent: 10.0,
      payable: 450000.0,
      paid: 450000.0,
      paymentMethod: 'Momo',
      status: 'Completed',
      cashierName: 'Mock Cashier User',
      createdAt: DateTime.parse('2026-05-31T08:20:00Z'),
    ),
    OrderListItem(
      id: 3,
      orderNo: 'ORD-00003',
      orderDateTime: '2026-05-30 15:40',
      customerName: 'Le Van C',
      customerPhone: '0923456789',
      total: 120000.0,
      discountPercent: 0.0,
      payable: 120000.0,
      paid: 120000.0,
      paymentMethod: 'Banking',
      status: 'Completed',
      cashierName: 'Mock Cashier User',
      createdAt: DateTime.parse('2026-05-30T15:40:00Z'),
    ),
    OrderListItem(
      id: 4,
      orderNo: 'ORD-00004',
      orderDateTime: '2026-05-29 11:30',
      customerName: 'Pham Minh D',
      customerPhone: '0934567890',
      total: 2000000.0,
      discountPercent: 15.0,
      payable: 1700000.0,
      paid: 2000000.0,
      paymentMethod: 'Cash',
      status: 'Completed',
      cashierName: 'Mock Cashier User',
      createdAt: DateTime.parse('2026-05-29T11:30:00Z'),
    ),
  ];

  static final Map<int, OrderDetail> _orderDetails = {
    1: const OrderDetail(
      id: 1,
      orderNo: 'ORD-00001',
      customerPhone: '0901234567',
      cashierName: 'Mock Cashier User',
      subtotal: 150000,
      discountPercent: 5.0,
      discountAmount: 7500,
      totalPayment: 142500,
      items: [
        OrderDetailItem(productName: 'Fresh Milk 1L', unitPrice: 25000, qty: 2, amount: 50000),
        OrderDetailItem(productName: 'Instant Noodles (Box)', unitPrice: 100000, qty: 1, amount: 100000),
      ],
    ),
    2: const OrderDetail(
      id: 2,
      orderNo: 'ORD-00002',
      customerPhone: '0912345678',
      cashierName: 'Mock Cashier User',
      subtotal: 500000,
      discountPercent: 10.0,
      discountAmount: 50000,
      totalPayment: 450000,
      items: [
        OrderDetailItem(productName: 'Cooking Oil 1L', unitPrice: 50000, qty: 2, amount: 100000),
        OrderDetailItem(productName: 'Jasmine Rice 5kg', unitPrice: 200000, qty: 2, amount: 400000),
      ],
    ),
    3: const OrderDetail(
      id: 3,
      orderNo: 'ORD-00003',
      customerPhone: '0923456789',
      cashierName: 'Mock Cashier User',
      subtotal: 120000,
      discountPercent: 0.0,
      discountAmount: 0,
      totalPayment: 120000,
      items: [
        OrderDetailItem(productName: 'Canned Tuna in Oil', unitPrice: 30000, qty: 4, amount: 120000),
      ],
    ),
    4: const OrderDetail(
      id: 4,
      orderNo: 'ORD-00004',
      customerPhone: '0934567890',
      cashierName: 'Mock Cashier User',
      subtotal: 2000000,
      discountPercent: 15.0,
      discountAmount: 300000,
      totalPayment: 1700000,
      items: [
        OrderDetailItem(productName: 'Premium Whiskey 750ml', unitPrice: 1000000, qty: 2, amount: 2000000),
      ],
    ),
  };

  Future<List<OrderListItem>> getOrders() async {
    await Future.delayed(const Duration(milliseconds: 300));
    return List.from(_orders.reversed);
  }

  Future<OrderDetail> getOrderDetail(int orderId) async {
    await Future.delayed(const Duration(milliseconds: 200));
    final detail = _orderDetails[orderId];
    if (detail != null) {
      return detail;
    }
    // Fallback if not found (for newly created orders)
    final order = _orders.firstWhere(
      (o) => o.id == orderId,
      orElse: () => throw Exception('Order details not found'),
    );
    return OrderDetail(
      id: order.id,
      orderNo: order.orderNo,
      customerPhone: order.customerPhone,
      cashierName: order.cashierName,
      subtotal: order.total,
      discountPercent: order.discountPercent,
      discountAmount: order.total - order.payable,
      totalPayment: order.payable,
      items: [
        OrderDetailItem(productName: 'Mock Item A', unitPrice: order.payable, qty: 1, amount: order.payable),
      ],
    );
  }

  Future<DashboardSummary> getDashboardSummary() async {
    await Future.delayed(const Duration(milliseconds: 300));
    
    double todayTotal = 0;
    int todayCount = 0;
    for (final order in _orders) {
      if (order.orderDateTime.startsWith('2026-05-31')) {
        todayTotal += order.payable;
        todayCount++;
      }
    }

    double allTotal = _orders.map((o) => o.payable).fold(0.0, (a, b) => a + b);

    return DashboardSummary(
      todaySales: todayTotal,
      expiredProducts: 3,
      todayInvoiceCount: todayCount,
      newProductsCount: 5,
      supplierCount: 6,
      invoiceCount: _orders.length,
      currentMonthSales: allTotal,
      last3MonthSales: allTotal + 15000000.0,
      last6MonthSales: allTotal + 32000000.0,
      userCount: 4,
      availableProductsCount: 18,
      currentYearRevenue: allTotal + 120000000.0,
      topProducts: [
        TopProduct(name: 'Fresh Milk 1L', totalQty: 42),
        TopProduct(name: 'Instant Noodles (Box)', totalQty: 28),
        TopProduct(name: 'Jasmine Rice 5kg', totalQty: 25),
        TopProduct(name: 'Cooking Oil 1L', totalQty: 18),
        TopProduct(name: 'Canned Tuna in Oil', totalQty: 15),
      ],
    );
  }

  Future<List<DashboardTransaction>> getTodayTransactions() async {
    await Future.delayed(const Duration(milliseconds: 250));
    List<DashboardTransaction> list = [];
    for (final order in _orders) {
      if (order.orderDateTime.startsWith('2026-05-31')) {
        list.add(DashboardTransaction(
          orderNo: order.orderNo,
          paymentMethod: order.paymentMethod,
          totalPayable: order.payable,
          cashierName: order.cashierName,
          status: order.status,
          createdAt: order.orderDateTime,
        ));
      }
    }
    return list;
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
    await Future.delayed(const Duration(milliseconds: 500));

    final newId = _orders.isEmpty ? 1 : _orders.map((o) => o.id).reduce((a, b) => a > b ? a : b) + 1;
    final orderNo = 'ORD-${newId.toString().padLeft(5, '0')}';

    double subtotal = 0.0;
    List<CheckoutInvoiceItem> invoiceItems = [];
    List<OrderDetailItem> detailItems = [];

    for (final item in items) {
      final name = item['productName'] as String? ?? 'Product';
      final price = (item['price'] as num?)?.toDouble() ?? 0.0;
      final qty = (item['quantity'] as num?)?.toInt() ?? 1;
      final amount = price * qty;
      subtotal += amount;

      invoiceItems.add(CheckoutInvoiceItem(
        productName: name,
        unitPrice: price,
        qty: qty,
        amount: amount,
      ));

      detailItems.add(OrderDetailItem(
        productName: name,
        unitPrice: price,
        qty: qty,
        amount: amount,
      ));
    }

    final discountAmount = subtotal * (discountPercent / 100);
    final totalPayable = subtotal - discountAmount;
    final balance = paid - totalPayable;

    // Save order in memory list
    final newOrder = OrderListItem(
      id: newId,
      orderNo: orderNo,
      orderDateTime: '2026-05-31 08:30',
      customerName: customerName.isEmpty ? 'Guest' : customerName,
      customerPhone: customerPhone.isEmpty ? '—' : customerPhone,
      total: subtotal,
      discountPercent: discountPercent,
      payable: totalPayable,
      paid: paid,
      paymentMethod: paymentMethod,
      status: 'Completed',
      cashierName: 'Mock Cashier User',
      createdAt: DateTime.now(),
    );
    _orders.add(newOrder);

    // Save order details
    final newDetail = OrderDetail(
      id: newId,
      orderNo: orderNo,
      customerPhone: customerPhone.isEmpty ? '—' : customerPhone,
      cashierName: 'Mock Cashier User',
      subtotal: subtotal,
      discountPercent: discountPercent,
      discountAmount: discountAmount,
      totalPayment: totalPayable,
      items: detailItems,
    );
    _orderDetails[newId] = newDetail;

    return CheckoutInvoice(
      orderId: newId,
      orderNo: orderNo,
      customerName: customerName.isEmpty ? 'Guest' : customerName,
      customerPhone: customerPhone.isEmpty ? '—' : customerPhone,
      cashierName: 'Mock Cashier User',
      salesPoint: salesPoint,
      orderDate: '2026-05-31',
      orderTime: '08:30:00',
      subtotal: subtotal,
      discountPercent: discountPercent,
      discountAmount: discountAmount,
      totalPayable: totalPayable,
      paid: paid,
      balance: balance >= 0 ? balance : 0.0,
      paymentMethod: paymentMethod,
      items: invoiceItems,
    );
  }
}
