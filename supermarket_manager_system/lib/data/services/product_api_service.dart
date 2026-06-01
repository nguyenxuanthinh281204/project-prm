import 'package:supermarket_manager_system/domain/models/category_option.dart';
import 'package:supermarket_manager_system/domain/models/create_product_request.dart';
import 'package:supermarket_manager_system/domain/models/product_detail.dart';
import 'package:supermarket_manager_system/domain/models/product_list_item.dart';
import 'package:supermarket_manager_system/domain/models/supplier_option.dart';
import 'package:supermarket_manager_system/domain/models/update_product_request.dart';

class ProductApiService {
  static final List<ProductDetail> _products = [
    const ProductDetail(
      id: 1,
      barcode: '8930000000001',
      productName: 'Fresh Milk 1L',
      productBatch: 'B2605-01',
      description: 'Vinamilk Fresh pasteurized milk 100% pure 1 Liter.',
      costPrice: 20000.0,
      sellingPrice: 25000.0,
      qtyCartons: 10,
      inStock: 12,
      supplierName: 'Vinamilk Co.',
      categoryName: 'Dairy & Eggs',
      mftDate: '2026-05-01',
      expiryDate: '2026-05-31',
      status: 'Active',
      imageUrl: '',
    ),
    const ProductDetail(
      id: 2,
      barcode: '8930000000002',
      productName: 'Instant Noodles (Box)',
      productBatch: 'B2605-02',
      description: 'Hao Hao sour and spicy instant noodles 30 packs per box.',
      costPrice: 85000.0,
      sellingPrice: 100000.0,
      qtyCartons: 15,
      inStock: 30,
      supplierName: 'Acecook Vietnam',
      categoryName: 'Snacks & Sweets',
      mftDate: '2026-05-10',
      expiryDate: '2026-08-20',
      status: 'Active',
      imageUrl: '',
    ),
    const ProductDetail(
      id: 3,
      barcode: '8930000000003',
      productName: 'Cooking Oil 1L',
      productBatch: 'B2605-03',
      description: 'Simply Pure Rice Bran Cooking Oil 1 Liter.',
      costPrice: 42000.0,
      sellingPrice: 50000.0,
      qtyCartons: 20,
      inStock: 120,
      supplierName: 'Tường An Oil',
      categoryName: 'Vegetables',
      mftDate: '2026-04-15',
      expiryDate: '2026-11-25',
      status: 'Active',
      imageUrl: '',
    ),
    const ProductDetail(
      id: 4,
      barcode: '8930000000004',
      productName: 'Jasmine Rice 5kg',
      productBatch: 'B2605-04',
      description: 'Premium Jasmine fragrant rice 5kg pack.',
      costPrice: 160000.0,
      sellingPrice: 200000.0,
      qtyCartons: 50,
      inStock: 100,
      supplierName: 'Vinh Phat Rice',
      categoryName: 'Dairy & Eggs', // using existing category
      mftDate: '2026-05-01',
      expiryDate: '2026-11-10',
      status: 'Active',
      imageUrl: '',
    ),
    const ProductDetail(
      id: 5,
      barcode: '8930000000005',
      productName: 'Canned Tuna in Oil',
      productBatch: 'B2605-05',
      description: 'Seaspimex canned chunk tuna in vegetable oil 150g.',
      costPrice: 24000.0,
      sellingPrice: 30000.0,
      qtyCartons: 8,
      inStock: 48,
      supplierName: 'Seaspimex',
      categoryName: 'Bakery & Bread',
      mftDate: '2026-02-15',
      expiryDate: '2026-08-15',
      status: 'Active',
      imageUrl: '',
    ),
  ];

  static final List<SupplierOption> _suppliers = [
    const SupplierOption(id: 1, supplierName: 'Vinamilk Co.'),
    const SupplierOption(id: 2, supplierName: 'Acecook Vietnam'),
    const SupplierOption(id: 3, supplierName: 'Tường An Oil'),
    const SupplierOption(id: 4, supplierName: 'Vinh Phat Rice'),
    const SupplierOption(id: 5, supplierName: 'Seaspimex'),
  ];

  static final List<CategoryOption> _categories = [
    const CategoryOption(id: 1, name: 'Beverages'),
    const CategoryOption(id: 2, name: 'Snacks & Sweets'),
    const CategoryOption(id: 3, name: 'Fresh Fruits'),
    const CategoryOption(id: 4, name: 'Vegetables'),
    const CategoryOption(id: 5, name: 'Dairy & Eggs'),
    const CategoryOption(id: 6, name: 'Bakery & Bread'),
  ];

  Future<List<ProductListItem>> getProducts() async {
    await Future.delayed(const Duration(milliseconds: 300));
    return _products.map((p) => ProductListItem(
      id: p.id,
      barcode: p.barcode,
      productName: p.productName,
      categoryName: p.categoryName,
      expiryDate: p.expiryDate,
      sellingPrice: p.sellingPrice,
      inStock: p.inStock,
      status: p.status,
    )).toList();
  }

  Future<ProductDetail> getProductById(int id) async {
    await Future.delayed(const Duration(milliseconds: 200));
    return _products.firstWhere(
      (p) => p.id == id,
      orElse: () => throw Exception('Product not found'),
    );
  }

  Future<ProductDetail> createProduct(CreateProductRequest request) async {
    await Future.delayed(const Duration(milliseconds: 500));
    
    // Check duplicate barcode
    if (_products.any((p) => p.barcode == request.barcode)) {
      throw Exception('A product with this barcode already exists.');
    }

    final newId = _products.isEmpty ? 1 : _products.map((p) => p.id).reduce((a, b) => a > b ? a : b) + 1;
    final supplierName = _suppliers.firstWhere((s) => s.id == request.supplierId, orElse: () => const SupplierOption(id: 0, supplierName: 'Mock Supplier')).supplierName;
    final categoryName = _categories.firstWhere((c) => c.id == request.categoryId, orElse: () => const CategoryOption(id: 0, name: 'Mock Category')).name;

    final newProduct = ProductDetail(
      id: newId,
      barcode: request.barcode,
      productName: request.productName,
      productBatch: request.productBatch,
      description: request.description ?? '',
      costPrice: request.costPrice,
      sellingPrice: request.sellingPrice,
      qtyCartons: request.cartons,
      inStock: request.qtyCartons,
      supplierName: supplierName,
      categoryName: categoryName,
      mftDate: request.mftDate,
      expiryDate: request.expiryDate,
      status: 'Active',
      imageUrl: request.imageUrl ?? '',
    );

    _products.add(newProduct);
    return newProduct;
  }

  Future<void> deleteProduct(int id) async {
    await Future.delayed(const Duration(milliseconds: 300));
    final index = _products.indexWhere((p) => p.id == id);
    if (index == -1) {
      throw Exception('Product not found');
    }
    _products.removeAt(index);
  }

  Future<ProductDetail> updateProduct(int id, UpdateProductRequest request) async {
    await Future.delayed(const Duration(milliseconds: 500));
    
    final index = _products.indexWhere((p) => p.id == id);
    if (index == -1) {
      throw Exception('Product not found');
    }

    final existing = _products[index];
    final supplierName = _suppliers.firstWhere((s) => s.id == request.supplierId, orElse: () => const SupplierOption(id: 0, supplierName: 'Mock Supplier')).supplierName;
    final categoryName = _categories.firstWhere((c) => c.id == request.categoryId, orElse: () => const CategoryOption(id: 0, name: 'Mock Category')).name;

    final updated = ProductDetail(
      id: id,
      barcode: existing.barcode,
      productName: request.productName,
      productBatch: request.productBatch,
      description: request.description ?? '',
      costPrice: request.costPrice,
      sellingPrice: request.sellingPrice,
      qtyCartons: request.cartons,
      inStock: request.qtyCartons,
      supplierName: supplierName,
      categoryName: categoryName,
      mftDate: request.mftDate,
      expiryDate: request.expiryDate,
      status: existing.status,
      imageUrl: request.imageUrl ?? '',
    );

    _products[index] = updated;
    return updated;
  }

  Future<List<SupplierOption>> getSupplierOptions() async {
    await Future.delayed(const Duration(milliseconds: 200));
    return _suppliers;
  }

  Future<List<CategoryOption>> getCategoryOptions() async {
    await Future.delayed(const Duration(milliseconds: 200));
    return _categories;
  }
}
