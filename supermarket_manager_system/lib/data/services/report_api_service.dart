import 'package:supermarket_manager_system/domain/models/revenue_report_item.dart';

class ReportApiService {
  Future<List<RevenueReportItem>> getRevenueReport({
    required int year,
    int? month,
  }) async {
    await Future.delayed(const Duration(milliseconds: 300));
    
    if (month != null) {
      // Return daily report for the selected month
      final daysInMonth = month == 2 ? 28 : ([4, 6, 9, 11].contains(month) ? 30 : 31);
      return List.generate(daysInMonth, (index) {
        final day = index + 1;
        // Generate pseudo-random realistic daily sales data
        final dayOfWeek = (day + year + month) % 7;
        final multiplier = dayOfWeek == 0 || dayOfWeek == 6 ? 1.8 : 1.0; // higher sales on weekends
        final baseSales = 800000.0 + (day * 37000 % 400000);
        final revenue = baseSales * multiplier;
        final orders = (15 + (day * 3 % 20) * multiplier).toInt();
        
        return RevenueReportItem(
          label: 'Day $day',
          totalRevenue: revenue,
          orderCount: orders,
        );
      });
    } else {
      // Return monthly report for the selected year
      final monthNames = [
        'Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun',
        'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec'
      ];
      
      final baseRevenues = [
        32000000.0, 28000000.0, 35000000.0, 42000000.0, 48000000.0, 41000000.0,
        39000000.0, 43000000.0, 45000000.0, 52000000.0, 58000000.0, 68000000.0
      ];
      
      final baseOrders = [
        640, 580, 710, 850, 940, 820,
        790, 880, 910, 1020, 1150, 1380
      ];

      return List.generate(12, (index) {
        return RevenueReportItem(
          label: monthNames[index],
          totalRevenue: baseRevenues[index],
          orderCount: baseOrders[index],
        );
      });
    }
  }
}
