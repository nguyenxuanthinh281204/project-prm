import 'package:supermarket_manager_system/domain/models/login_result.dart';
import 'package:supermarket_manager_system/utils/api_client.dart';
import 'package:supermarket_manager_system/utils/api_constants.dart';

class AuthApiService {
  Future<LoginResult> login({
    required String emailOrUsername,
    required String password,
  }) async {
    final response = await ApiClient.post(
      ApiConstants.loginPath,
      body: {
        'email': emailOrUsername,
        'password': password,
      },
    );
    return LoginResult.fromJson(response as Map<String, dynamic>);
  }

  Future<String> forgotPassword(String email) async {
    final response = await ApiClient.post(
      ApiConstants.forgotPasswordPath,
      queryParams: {'email': email},
    );
    return response as String? ?? 'OTP sent to your email';
  }

  Future<String> verifyOtp(String otp) async {
    final response = await ApiClient.post(
      ApiConstants.verifyOtpPath,
      queryParams: {'otp': otp},
    );
    return response as String? ?? 'OTP verified';
  }

  Future<String> resetPassword({
    required String otp,
    required String newPassword,
  }) async {
    final response = await ApiClient.post(
      ApiConstants.resetPasswordPath,
      queryParams: {
        'otp': otp,
        'newPassword': newPassword,
      },
    );
    return response as String? ?? 'Password reset successfully';
  }
}

