enum Role { clinicAdmin, veterinarian, receptionist, assistant }

class RoleAccess {
  const RoleAccess._();

  static bool canSign(Role role) =>
      role == Role.veterinarian || role == Role.clinicAdmin;

  static bool canSetAssessment(Role role) =>
      role == Role.veterinarian || role == Role.clinicAdmin;

  static bool canPrescribe(Role role) => role == Role.veterinarian;

  static bool canOpenSign(Role role) => canSign(role);

  static bool canOpenPrescription(Role role) => canPrescribe(role);

  static bool canSchedule(Role role) =>
      role == Role.receptionist ||
      role == Role.veterinarian ||
      role == Role.clinicAdmin;

  static bool canCancelAppointment(Role role) => canSchedule(role);

  static bool canRecordPrevention(Role role) =>
      role == Role.veterinarian || role == Role.clinicAdmin;

  static bool canManageClinic(Role role) => role == Role.clinicAdmin;
}
