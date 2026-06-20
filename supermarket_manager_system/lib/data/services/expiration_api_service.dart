import 'package:supermarket_manager_system/domain/models/expiration_product.dart';
import 'package:supermarket_manager_system/domain/models/expiration_stats.dart';
import 'package:supermarket_manager_system/utils/api_client.dart';
import 'package:supermarket_manager_system/utils/api_constants.dart';

class ExpirationApiService {
  Future<ExpirationStats> getExpirationStats() async {
    final response = await ApiClient.get(ApiConstants.expirationStatsPath);
    return ExpirationStats.fromJson(response as Map<String, dynamic>);
  }

  Future<List<ExpirationProduct>> getProductsExpiringToday() async {
    final response = await ApiClient.get(ApiConstants.expirationTodayPath);
    return (response as List)
        .map((item) => ExpirationProduct.fromJson(item as Map<String, dynamic>))
        .toList();
  }

  Future<List<ExpirationProduct>> getProductsExpiringIn7Days() async {
    final response = await ApiClient.get(ApiConstants.expiration7DaysPath);
    return (response as List)
        .map((item) => ExpirationProduct.fromJson(item as Map<String, dynamic>))
        .toList();
  }

  Future<List<ExpirationProduct>> getProductsExpiringIn3Months() async {
    final response = await ApiClient.get(ApiConstants.expiration3MonthsPath);
    return (response as List)
        .map((item) => ExpirationProduct.fromJson(item as Map<String, dynamic>))
        .toList();
  }

  Future<List<ExpirationProduct>> getProductsExpiringIn6Months() async {
    final response = await ApiClient.get(ApiConstants.expiration6MonthsPath);
    return (response as List)
        .map((item) => ExpirationProduct.fromJson(item as Map<String, dynamic>))
        .toList();
  }
}

