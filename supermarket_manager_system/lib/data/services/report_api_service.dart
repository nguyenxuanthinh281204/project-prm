import 'package:supermarket_manager_system/domain/models/revenue_report_item.dart';
import 'package:supermarket_manager_system/utils/api_client.dart';
import 'package:supermarket_manager_system/utils/api_constants.dart';

class ReportApiService {
  Future<List<RevenueReportItem>> getRevenueReport({
    required int year,
    int? month,
  }) async {
    final Map<String, String> queryParams = {
      'year': year.toString(),
    };
    if (month != null) {
      queryParams['month'] = month.toString();
    }
    
    final response = await ApiClient.get(
      ApiConstants.revenueReportPath,
      queryParams: queryParams,
    );
    return (response as List)
        .map((item) => RevenueReportItem.fromJson(item as Map<String, dynamic>))
        .toList();
  }
}

