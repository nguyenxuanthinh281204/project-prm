import 'package:supermarket_manager_system/domain/models/discount.dart';

class DiscountApiService {
  static final List<Discount> _discounts = [
    Discount(
      id: 1,
      name: 'Summer Sale 10%',
      percent: 10.0,
      minOrderAmount: 200000.0,
      startDate: DateTime.now().subtract(const Duration(days: 5)),
      endDate: DateTime.now().add(const Duration(days: 25)),
    ),
    Discount(
      id: 2,
      name: 'VIP Member Discount 5%',
      percent: 5.0,
      minOrderAmount: 0.0,
      startDate: DateTime.now().subtract(const Duration(days: 100)),
      endDate: DateTime.now().add(const Duration(days: 365)),
    ),
    Discount(
      id: 3,
      name: 'Black Friday Super Deal',
      percent: 20.0,
      minOrderAmount: 1000000.0,
      startDate: DateTime.now().add(const Duration(days: 10)),
      endDate: DateTime.now().add(const Duration(days: 15)),
    ),
    Discount(
      id: 4,
      name: 'New Year 15%',
      percent: 15.0,
      minOrderAmount: 500000.0,
      startDate: DateTime.now().subtract(const Duration(days: 20)),
      endDate: DateTime.now().subtract(const Duration(days: 10)),
    ),
  ];

  Future<List<Discount>> getDiscounts() async {
    await Future.delayed(const Duration(milliseconds: 300));
    return List.from(_discounts);
  }

  Future<Discount> createDiscount(Discount discount) async {
    await Future.delayed(const Duration(milliseconds: 400));
    final newId = _discounts.isEmpty ? 1 : _discounts.map((d) => d.id).reduce((a, b) => a > b ? a : b) + 1;
    final newDiscount = Discount(
      id: newId,
      name: discount.name,
      percent: discount.percent,
      minOrderAmount: discount.minOrderAmount,
      startDate: discount.startDate,
      endDate: discount.endDate,
    );
    _discounts.add(newDiscount);
    return newDiscount;
  }

  Future<Discount> updateDiscount(int id, Discount discount) async {
    await Future.delayed(const Duration(milliseconds: 400));
    final index = _discounts.indexWhere((d) => d.id == id);
    if (index == -1) {
      throw Exception('Discount not found');
    }
    final updatedDiscount = Discount(
      id: id,
      name: discount.name,
      percent: discount.percent,
      minOrderAmount: discount.minOrderAmount,
      startDate: discount.startDate,
      endDate: discount.endDate,
    );
    _discounts[index] = updatedDiscount;
    return updatedDiscount;
  }

  Future<void> deleteDiscount(int id) async {
    await Future.delayed(const Duration(milliseconds: 300));
    final index = _discounts.indexWhere((d) => d.id == id);
    if (index == -1) {
      throw Exception('Discount not found');
    }
    _discounts.removeAt(index);
  }
}
