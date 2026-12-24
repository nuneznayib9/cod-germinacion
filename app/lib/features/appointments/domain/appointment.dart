import '../../auth/domain/role.dart';

enum AppointmentStatus {
  scheduled,
  confirmed,
  inProgress,
  completed,
  cancelled,
  noShow,
}

class Appointment {
  const Appointment({
    required this.id,
    required this.clinicId,
    required this.petId,
    required this.veterinarianUserId,
    required this.startsAt,
    required this.durationMinutes,
    required this.reason,
    required this.status,
  });

  final String id;
  final String clinicId;
  final String petId;
  final String veterinarianUserId;
  final DateTime startsAt;
  final int durationMinutes;
  final String reason;
  final AppointmentStatus status;

  Appointment copyWith({
    String? id,
    String? clinicId,
    String? petId,
    String? veterinarianUserId,
    DateTime? startsAt,
    int? durationMinutes,
    String? reason,
    AppointmentStatus? status,
  }) {
    return Appointment(
      id: id ?? this.id,
      clinicId: clinicId ?? this.clinicId,
      petId: petId ?? this.petId,
      veterinarianUserId: veterinarianUserId ?? this.veterinarianUserId,
      startsAt: startsAt ?? this.startsAt,
      durationMinutes: durationMinutes ?? this.durationMinutes,
      reason: reason ?? this.reason,
      status: status ?? this.status,
    );
  }
}

class AppointmentRules {
  const AppointmentRules._();

  static Set<AppointmentStatus> targets(AppointmentStatus status) {
    return switch (status) {
      AppointmentStatus.scheduled => {
        AppointmentStatus.confirmed,
        AppointmentStatus.inProgress,
        AppointmentStatus.cancelled,
        AppointmentStatus.noShow,
      },
      AppointmentStatus.confirmed => {
        AppointmentStatus.inProgress,
        AppointmentStatus.cancelled,
        AppointmentStatus.noShow,
      },
      AppointmentStatus.inProgress => {
        AppointmentStatus.completed,
        AppointmentStatus.cancelled,
        AppointmentStatus.noShow,
      },
      AppointmentStatus.completed ||
      AppointmentStatus.cancelled ||
      AppointmentStatus.noShow => const {},
    };
  }

  static String? transitionBlock(AppointmentStatus from, AppointmentStatus to) {
    if (from == to) return null;
    if (from == AppointmentStatus.cancelled ||
        from == AppointmentStatus.noShow ||
        from == AppointmentStatus.completed) {
      return 'appointment_closed';
    }
    if (!targets(from).contains(to)) return 'invalid_transition';
    return null;
  }

  static String? rescheduleBlock(AppointmentStatus status) {
    if (status == AppointmentStatus.scheduled ||
        status == AppointmentStatus.confirmed) {
      return null;
    }
    return 'cannot_reschedule';
  }

  static String? scheduleRoleBlock(Role role) {
    if (!RoleAccess.canSchedule(role)) return 'role_cannot_schedule';
    return null;
  }

  static String? cancelRoleBlock(Role role) {
    if (!RoleAccess.canCancelAppointment(role)) return 'role_cannot_cancel';
    return null;
  }
}
