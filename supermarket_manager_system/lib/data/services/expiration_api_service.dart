import 'package:supermarket_manager_system/domain/models/expiration_product.dart';
import 'package:supermarket_manager_system/domain/models/expiration_stats.dart';

class ExpirationApiService {
  static const _stats = ExpirationStats(
    expiresToday: 3,
    expiresIn7Days: 8,
    expiresIn3Months: 24,
    expiresIn6Months: 45,
  );

  static final _todayProducts = [
    const ExpirationProduct(id: 1, productName: 'Fresh Milk 1L', inStock: 12, supplierName: 'Vinamilk Co.', expiryDate: '2026-05-31', status: 'Expires Today'),
    const ExpirationProduct(id: 2, productName: 'Sponge Cake', inStock: 5, supplierName: 'Kinh Do Bakery', expiryDate: '2026-05-31', status: 'Expires Today'),
    const ExpirationProduct(id: 3, productName: 'Strawberries 500g', inStock: 8, supplierName: 'Dalat Farms', expiryDate: '2026-05-31', status: 'Expires Today'),
  ];

  static final _sevenDaysProducts = [
    const ExpirationProduct(id: 4, productName: 'Sliced Bread', inStock: 15, supplierName: 'Kinh Do Bakery', expiryDate: '2026-06-03', status: 'Expiring Soon'),
    const ExpirationProduct(id: 5, productName: 'Plain Yogurt (Pack of 4)', inStock: 22, supplierName: 'Vinamilk Co.', expiryDate: '2026-06-05', status: 'Expiring Soon'),
    const ExpirationProduct(id: 6, productName: 'Tofu Organic 300g', inStock: 10, supplierName: 'CleanFood VN', expiryDate: '2026-06-06', status: 'Expiring Soon'),
  ];

  static final _threeMonthsProducts = [
    const ExpirationProduct(id: 7, productName: 'Canned Tuna in Oil', inStock: 48, supplierName: 'Seaspimex', expiryDate: '2026-08-15', status: 'Normal'),
    const ExpirationProduct(id: 8, productName: 'Instant Noodles (Box)', inStock: 30, supplierName: 'Acecook Vietnam', expiryDate: '2026-08-20', status: 'Normal'),
    const ExpirationProduct(id: 9, productName: 'Potato Chips BBQ 150g', inStock: 60, supplierName: 'Pepsico Foods', expiryDate: '2026-07-28', status: 'Normal'),
  ];

  static final _sixMonthsProducts = [
    const ExpirationProduct(id: 10, productName: 'Jasmine Rice 5kg', inStock: 100, supplierName: 'Vinh Phat Rice', expiryDate: '2026-11-10', status: 'Normal'),
    const ExpirationProduct(id: 11, productName: 'Cooking Oil 1L', inStock: 120, supplierName: 'Tường An Oil', expiryDate: '2026-11-25', status: 'Normal'),
    const ExpirationProduct(id: 12, productName: 'Soy Sauce Premium', inStock: 80, supplierName: 'Cholimex Food', expiryDate: '2026-11-30', status: 'Normal'),
  ];

  Future<ExpirationStats> getExpirationStats() async {
    await Future.delayed(const Duration(milliseconds: 250));
    return _stats;
  }

  Future<List<ExpirationProduct>> getProductsExpiringToday() async {
    await Future.delayed(const Duration(milliseconds: 300));
    return _todayProducts;
  }

  Future<List<ExpirationProduct>> getProductsExpiringIn7Days() async {
    await Future.delayed(const Duration(milliseconds: 300));
    return _sevenDaysProducts;
  }

  Future<List<ExpirationProduct>> getProductsExpiringIn3Months() async {
    await Future.delayed(const Duration(milliseconds: 300));
    return _threeMonthsProducts;
  }

  Future<List<ExpirationProduct>> getProductsExpiringIn6Months() async {
    await Future.delayed(const Duration(milliseconds: 300));
    return _sixMonthsProducts;
  }
}
