import 'package:supermarket_manager_system/domain/models/role_option.dart';
import 'package:supermarket_manager_system/domain/models/user_detail.dart';
import 'package:supermarket_manager_system/domain/models/user_list_item.dart';
import 'package:supermarket_manager_system/utils/api_client.dart';
import 'package:supermarket_manager_system/utils/api_constants.dart';

class UserApiService {
  Future<List<UserListItem>> getUsers() async {
    final response = await ApiClient.get(ApiConstants.usersPath);
    return (response as List)
        .map((item) => UserListItem.fromJson(item as Map<String, dynamic>))
        .toList();
  }

  Future<void> createUser({
    required String fullname,
    required String username,
    required String email,
    required String password,
    required String userRole,
    String? idCard,
  }) async {
    await ApiClient.post(
      ApiConstants.usersPath,
      body: {
        'fullname': fullname.trim(),
        'username': username.trim(),
        'email': email.trim(),
        'password': password,
        'userRole': userRole,
        if (idCard != null && idCard.isNotEmpty) 'idCard': idCard.trim(),
      },
    );
  }

  Future<List<RoleOption>> getRoles() async {
    final response = await ApiClient.get(ApiConstants.userRolesPath);
    return (response as List)
        .map((item) => RoleOption.fromJson(item as Map<String, dynamic>))
        .toList();
  }

  Future<UserDetail> getUserDetail(int userId) async {
    final response = await ApiClient.get('${ApiConstants.usersPath}/$userId');
    return UserDetail.fromJson(response as Map<String, dynamic>);
  }

  Future<void> updateUser({
    required int userId,
    required String fullname,
    required String username,
    required String email,
    required String userRole,
    String? idCard,
    String? password,
  }) async {
    await ApiClient.put(
      '${ApiConstants.usersPath}/$userId',
      body: {
        'fullname': fullname.trim(),
        'username': username.trim(),
        'email': email.trim(),
        'userRole': userRole,
        if (idCard != null && idCard.isNotEmpty) 'idCard': idCard.trim(),
        if (password != null && password.isNotEmpty) 'password': password,
      },
    );
  }

  Future<void> updateUserStatus({
    required int userId,
    required String status,
  }) async {
    await ApiClient.patch(
      '${ApiConstants.usersPath}/$userId/status',
      body: {
        'status': status,
      },
    );
  }

  Future<UserDetail> updateProfile({
    required int userId,
    required String fullname,
    required String email,
    String? idCard,
    String? phone,
    String? address,
    String? dob,
  }) async {
    final response = await ApiClient.put(
      '${ApiConstants.usersPath}/$userId/profile',
      body: {
        'fullname': fullname.trim(),
        'email': email.trim(),
        if (idCard != null && idCard.isNotEmpty) 'idCard': idCard.trim(),
        if (phone != null && phone.isNotEmpty) 'phone': phone.trim(),
        if (address != null && address.isNotEmpty) 'address': address.trim(),
        if (dob != null && dob.isNotEmpty) 'dob': dob.trim(),
      },
    );
    return UserDetail.fromJson(response as Map<String, dynamic>);
  }

  Future<void> changePassword({
    required int userId,
    required String currentPassword,
    required String newPassword,
  }) async {
    await ApiClient.put(
      '${ApiConstants.usersPath}/$userId/password',
      body: {
        'currentPassword': currentPassword,
        'newPassword': newPassword,
      },
    );
  }
}

