import 'package:supermarket_manager_system/domain/models/role_option.dart';
import 'package:supermarket_manager_system/domain/models/user_detail.dart';
import 'package:supermarket_manager_system/domain/models/user_list_item.dart';

class UserApiService {
  static final List<UserDetail> _users = [
    const UserDetail(
      id: 1,
      fullname: 'Mock Admin User',
      username: 'mock_admin',
      email: 'admin@supermarket.com',
      role: 'Admin',
      idCard: '123456789012',
      phone: '0901112223',
      address: '123 Admin St, HCMC',
      status: 'Active',
      avatar: '',
      lastLogin: '2026-05-31 08:00:00',
      dob: '1990-01-01',
      schedule: [
        UserScheduleItem(day: 'Monday', loginTime: '08:00', logoutTime: '17:00', shiftRevenue: '0'),
        UserScheduleItem(day: 'Wednesday', loginTime: '08:00', logoutTime: '17:00', shiftRevenue: '0'),
      ],
    ),
    const UserDetail(
      id: 2,
      fullname: 'Mock Manager User',
      username: 'mock_manager',
      email: 'manager@supermarket.com',
      role: 'Manager',
      idCard: '123456789013',
      phone: '0902223334',
      address: '456 Manager St, HCMC',
      status: 'Active',
      avatar: '',
      lastLogin: '2026-05-31 08:05:00',
      dob: '1992-05-15',
      schedule: [
        UserScheduleItem(day: 'Tuesday', loginTime: '08:00', logoutTime: '17:00', shiftRevenue: '0'),
        UserScheduleItem(day: 'Thursday', loginTime: '08:00', logoutTime: '17:00', shiftRevenue: '0'),
      ],
    ),
    const UserDetail(
      id: 3,
      fullname: 'Mock Cashier User',
      username: 'mock_cashier',
      email: 'cashier@supermarket.com',
      role: 'Cashier',
      idCard: '123456789014',
      phone: '0903334445',
      address: '789 Cashier St, HCMC',
      status: 'Active',
      avatar: '',
      lastLogin: '2026-05-31 08:10:00',
      dob: '1995-10-20',
      schedule: [
        UserScheduleItem(day: 'Friday', loginTime: '08:00', logoutTime: '17:00', shiftRevenue: '1,425,000'),
        UserScheduleItem(day: 'Saturday', loginTime: '08:00', logoutTime: '17:00', shiftRevenue: '450,000'),
      ],
    ),
    const UserDetail(
      id: 4,
      fullname: 'John Doe',
      username: 'johndoe',
      email: 'johndoe@supermarket.com',
      role: 'Cashier',
      idCard: '123456789015',
      phone: '0904445556',
      address: '101 Guest St, HCMC',
      status: 'Inactive',
      avatar: '',
      lastLogin: '2026-05-25 16:30:00',
      dob: '1998-03-08',
      schedule: [],
    ),
  ];

  static final List<RoleOption> _roles = [
    const RoleOption(id: 1, name: 'Admin'),
    const RoleOption(id: 2, name: 'Manager'),
    const RoleOption(id: 3, name: 'Cashier'),
  ];

  Future<List<UserListItem>> getUsers() async {
    await Future.delayed(const Duration(milliseconds: 300));
    return _users.map((u) => UserListItem(
      id: u.id,
      fullname: u.fullname,
      username: u.username,
      email: u.email,
      role: u.role,
      status: u.status,
      idCard: u.idCard,
    )).toList();
  }

  Future<void> createUser({
    required String fullname,
    required String username,
    required String email,
    required String password,
    required String userRole,
    String? idCard,
  }) async {
    await Future.delayed(const Duration(milliseconds: 500));
    
    // Check duplicates
    if (_users.any((u) => u.username == username || u.email == email)) {
      throw Exception('Username or email already exists.');
    }

    final newId = _users.isEmpty ? 1 : _users.map((u) => u.id).reduce((a, b) => a > b ? a : b) + 1;
    final newUser = UserDetail(
      id: newId,
      fullname: fullname.trim(),
      username: username.trim(),
      email: email.trim(),
      role: userRole,
      idCard: idCard?.trim() ?? '',
      phone: '',
      address: '',
      status: 'Active',
      avatar: '',
      lastLogin: '—',
      dob: '',
      schedule: [],
    );
    _users.add(newUser);
  }

  Future<List<RoleOption>> getRoles() async {
    await Future.delayed(const Duration(milliseconds: 200));
    return _roles;
  }

  Future<UserDetail> getUserDetail(int userId) async {
    await Future.delayed(const Duration(milliseconds: 200));
    return _users.firstWhere(
      (u) => u.id == userId,
      orElse: () => throw Exception('User not found'),
    );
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
    await Future.delayed(const Duration(milliseconds: 500));
    
    final index = _users.indexWhere((u) => u.id == userId);
    if (index == -1) {
      throw Exception('User not found');
    }

    final existing = _users[index];
    final updated = UserDetail(
      id: userId,
      fullname: fullname.trim(),
      username: username.trim(),
      email: email.trim(),
      role: userRole,
      idCard: idCard?.trim() ?? existing.idCard,
      phone: existing.phone,
      address: existing.address,
      status: existing.status,
      avatar: existing.avatar,
      lastLogin: existing.lastLogin,
      dob: existing.dob,
      schedule: existing.schedule,
    );

    _users[index] = updated;
  }

  Future<void> updateUserStatus({
    required int userId,
    required String status,
  }) async {
    await Future.delayed(const Duration(milliseconds: 400));
    
    final index = _users.indexWhere((u) => u.id == userId);
    if (index == -1) {
      throw Exception('User not found');
    }

    final existing = _users[index];
    _users[index] = UserDetail(
      id: existing.id,
      fullname: existing.fullname,
      username: existing.username,
      email: existing.email,
      role: existing.role,
      idCard: existing.idCard,
      phone: existing.phone,
      address: existing.address,
      status: status,
      avatar: existing.avatar,
      lastLogin: existing.lastLogin,
      dob: existing.dob,
      schedule: existing.schedule,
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
    await Future.delayed(const Duration(milliseconds: 500));
    
    final index = _users.indexWhere((u) => u.id == userId);
    if (index == -1) {
      throw Exception('User not found');
    }

    final existing = _users[index];
    final updated = UserDetail(
      id: userId,
      fullname: fullname.trim(),
      username: existing.username,
      email: email.trim(),
      role: existing.role,
      idCard: idCard?.trim() ?? existing.idCard,
      phone: phone?.trim() ?? existing.phone,
      address: address?.trim() ?? existing.address,
      status: existing.status,
      avatar: existing.avatar,
      lastLogin: existing.lastLogin,
      dob: dob?.trim() ?? existing.dob,
      schedule: existing.schedule,
    );

    _users[index] = updated;
    return updated;
  }

  Future<void> changePassword({
    required int userId,
    required String currentPassword,
    required String newPassword,
  }) async {
    await Future.delayed(const Duration(milliseconds: 400));
    // Simulated change password success
  }
}
