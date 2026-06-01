import 'package:supermarket_manager_system/domain/models/login_result.dart';

class AuthApiService {
  Future<LoginResult> login({
    required String emailOrUsername,
    required String password,
  }) async {
    // Delay to simulate network request
    await Future.delayed(const Duration(milliseconds: 500));

    final identifier = emailOrUsername.toLowerCase();
    
    if (identifier.contains('cashier')) {
      return const LoginResult(
        success: true,
        message: 'Login successful as Cashier (Offline Mode)',
        userId: 3,
        roleId: 3,
        role: 'Cashier',
        redirectTo: '/cashier/open-shift',
        fullName: 'Mock Cashier User',
        username: 'mock_cashier',
      );
    } else if (identifier.contains('manager')) {
      return const LoginResult(
        success: true,
        message: 'Login successful as Manager (Offline Mode)',
        userId: 2,
        roleId: 2,
        role: 'Manager',
        redirectTo: '/manager/dashboard',
        fullName: 'Mock Manager User',
        username: 'mock_manager',
      );
    } else {
      // Default to admin for anything else to make it easy to log in
      return const LoginResult(
        success: true,
        message: 'Login successful as Admin (Offline Mode)',
        userId: 1,
        roleId: 1,
        role: 'Admin',
        redirectTo: '/admin/dashboard',
        fullName: 'Mock Admin User',
        username: 'mock_admin',
      );
    }
  }

  Future<String> forgotPassword(String email) async {
    await Future.delayed(const Duration(milliseconds: 500));
    return 'Mock OTP sent successfully to $email';
  }

  Future<String> verifyOtp(String otp) async {
    await Future.delayed(const Duration(milliseconds: 500));
    return 'Mock OTP verified successfully';
  }

  Future<String> resetPassword({
    required String otp,
    required String newPassword,
  }) async {
    await Future.delayed(const Duration(milliseconds: 500));
    return 'Mock Password reset successfully';
  }
}
