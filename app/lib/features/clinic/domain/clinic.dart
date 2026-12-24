import '../../auth/domain/role.dart';

class Clinic {
  const Clinic({
    required this.id,
    required this.name,
    this.phone = '',
    this.address = '',
  });

  final String id;
  final String name;
  final String phone;
  final String address;

  ClinicProfile get profile =>
      ClinicProfile(name: name, phone: phone, address: address);
}

class ClinicProfile {
  const ClinicProfile({
    required this.name,
    required this.phone,
    required this.address,
  });

  final String name;
  final String phone;
  final String address;
}

class ClinicProfileRules {
  const ClinicProfileRules._();

  static String? saveBlock({required Role role, required String name}) {
    if (!RoleAccess.canManageClinic(role)) return 'role_cannot_manage_clinic';
    if (name.trim().isEmpty) return 'clinic_name_required';
    return null;
  }
}

class StaffRules {
  const StaffRules._();

  static String? createBlock({
    required Role role,
    required String fullName,
    required String loginName,
    required String password,
    required bool loginTaken,
  }) {
    if (!RoleAccess.canManageClinic(role)) return 'role_cannot_manage_clinic';
    if (fullName.trim().isEmpty ||
        loginName.trim().isEmpty ||
        password.trim().isEmpty) {
      return 'staff_required';
    }
    if (loginTaken) return 'login_taken';
    return null;
  }

  /// Deactivating the signed-in admin, or the last active clinic admin,
  /// is rejected. Accounts are never deleted.
  static String? deactivateBlock({
    required Role role,
    required String actorUserId,
    required String targetUserId,
    required bool targetActive,
    required bool targetIsClinicAdmin,
    required int activeAdminCount,
  }) {
    if (!RoleAccess.canManageClinic(role)) return 'role_cannot_manage_clinic';
    if (!targetActive) return 'already_inactive';
    if (targetIsClinicAdmin && activeAdminCount <= 1) {
      return 'last_clinic_admin';
    }
    if (actorUserId == targetUserId) return 'cannot_deactivate_self';
    return null;
  }
}

class Membership {
  const Membership({
    required this.id,
    required this.userId,
    required this.clinicId,
    required this.role,
  });

  final String id;
  final String userId;
  final String clinicId;
  final Role role;
}

class StaffAccount {
  const StaffAccount({
    required this.id,
    required this.displayName,
    required this.email,
    required this.localPassword,
    required this.memberships,
    this.licenseNumber,
    this.loginName = '',
    this.active = true,
  });

  final String id;
  final String displayName;
  final String email;
  final String localPassword;
  final String? licenseNumber;
  final String loginName;
  final bool active;
  final List<Membership> memberships;

  String get loginLabel => loginName.isEmpty ? email : loginName;

  StaffAccount copyWith({bool? active}) {
    return StaffAccount(
      id: id,
      displayName: displayName,
      email: email,
      localPassword: localPassword,
      memberships: memberships,
      licenseNumber: licenseNumber,
      loginName: loginName,
      active: active ?? this.active,
    );
  }
}

class Session {
  const Session({
    required this.userId,
    required this.displayName,
    required this.activeClinicId,
    required this.role,
    required this.memberships,
  });

  final String userId;
  final String displayName;
  final String activeClinicId;
  final Role role;
  final List<Membership> memberships;
}
