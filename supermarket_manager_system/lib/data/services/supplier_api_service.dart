import 'package:supermarket_manager_system/domain/models/supplier_list_item.dart';

class SupplierApiService {
  static final List<SupplierListItem> _suppliers = [
    const SupplierListItem(id: 1, supplierName: 'Vinamilk Co.', companyName: 'Vietnam Dairy Products JSC', email: 'sales@vinamilk.com.vn', phone: '190012345', address: '10 Tan Trao, District 7, HCMC', status: 'Active', createdAt: '2026-01-01T00:00:00Z'),
    const SupplierListItem(id: 2, supplierName: 'Acecook Vietnam', companyName: 'Acecook Vietnam JSC', email: 'info@acecookvietnam.vn', phone: '0283815406', address: 'Lô II-3, Đường số 11, KCN Tân Bình, HCMC', status: 'Active', createdAt: '2026-01-05T00:00:00Z'),
    const SupplierListItem(id: 3, supplierName: 'Tường An Oil', companyName: 'Tuong An Vegetable Oil JSC', email: 'contact@tuongan.com.vn', phone: '18001299', address: '138-142 Hai Ba Trung, District 1, HCMC', status: 'Active', createdAt: '2026-01-10T00:00:00Z'),
    const SupplierListItem(id: 4, supplierName: 'Vinh Phat Rice', companyName: 'Vinh Phat Food Co., Ltd', email: 'info@vinhphatrice.com', phone: '0283920999', address: '456 Tran Hung Dao, District 5, HCMC', status: 'Active', createdAt: '2026-01-15T00:00:00Z'),
    const SupplierListItem(id: 5, supplierName: 'Seaspimex', companyName: 'Seafood Export and Import JSC', email: 'sales@seaspimex.com.vn', phone: '0283855588', address: '789 Binh Dong, District 8, HCMC', status: 'Active', createdAt: '2026-01-20T00:00:00Z'),
    const SupplierListItem(id: 6, supplierName: 'Kinh Do Bakery', companyName: 'Mondelez Kinh Do Vietnam', email: 'support@kinhdo.vn', phone: '18001999', address: '123 Truong Chinh, Tan Binh, HCMC', status: 'Active', createdAt: '2026-01-25T00:00:00Z'),
  ];

  Future<List<SupplierListItem>> getSuppliers() async {
    await Future.delayed(const Duration(milliseconds: 300));
    return List.from(_suppliers);
  }

  Future<SupplierListItem> getSupplierById(int id) async {
    await Future.delayed(const Duration(milliseconds: 200));
    return _suppliers.firstWhere(
      (s) => s.id == id,
      orElse: () => throw Exception('Supplier not found'),
    );
  }

  Future<void> createSupplier({
    required String supplierName,
    String? companyName,
    String? email,
    String? phone,
    String? address,
    String? status,
  }) async {
    await Future.delayed(const Duration(milliseconds: 400));
    final newId = _suppliers.isEmpty ? 1 : _suppliers.map((s) => s.id).reduce((a, b) => a > b ? a : b) + 1;
    final newSupplier = SupplierListItem(
      id: newId,
      supplierName: supplierName.trim(),
      companyName: companyName?.trim() ?? '',
      email: email?.trim() ?? '',
      phone: phone?.trim() ?? '',
      address: address?.trim() ?? '',
      status: status?.trim() ?? 'Active',
      createdAt: DateTime.now().toIso8601String(),
    );
    _suppliers.add(newSupplier);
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
    await Future.delayed(const Duration(milliseconds: 400));
    final index = _suppliers.indexWhere((s) => s.id == id);
    if (index == -1) {
      throw Exception('Supplier not found');
    }
    final updatedSupplier = SupplierListItem(
      id: id,
      supplierName: supplierName.trim(),
      companyName: companyName?.trim() ?? _suppliers[index].companyName,
      email: email?.trim() ?? _suppliers[index].email,
      phone: phone?.trim() ?? _suppliers[index].phone,
      address: address?.trim() ?? _suppliers[index].address,
      status: status?.trim() ?? _suppliers[index].status,
      createdAt: _suppliers[index].createdAt,
    );
    _suppliers[index] = updatedSupplier;
  }

  Future<void> deleteSupplier(int id) async {
    await Future.delayed(const Duration(milliseconds: 300));
    final index = _suppliers.indexWhere((s) => s.id == id);
    if (index == -1) {
      throw Exception('Supplier not found');
    }
    _suppliers.removeAt(index);
  }
}
