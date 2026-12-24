import '../../auth/domain/role.dart';

class Vaccination {
  const Vaccination({
    required this.id,
    required this.clinicId,
    required this.petId,
    required this.productName,
    required this.manufacturer,
    required this.batchNumber,
    required this.appliedAt,
    required this.veterinarianId,
    required this.notes,
    this.nextDueAt,
  });

  final String id;
  final String clinicId;
  final String petId;
  final String productName;
  final String manufacturer;
  final String batchNumber;
  final DateTime? appliedAt;
  final DateTime? nextDueAt;
  final String veterinarianId;
  final String notes;
}

class Deworming {
  const Deworming({
    required this.id,
    required this.clinicId,
    required this.petId,
    required this.productName,
    required this.activeIngredient,
    required this.dose,
    required this.route,
    required this.appliedAt,
    required this.veterinarianId,
    required this.notes,
    this.weightAtApplication,
    this.nextDueAt,
  });

  final String id;
  final String clinicId;
  final String petId;
  final String productName;
  final String activeIngredient;
  final double? weightAtApplication;
  final String dose;
  final String route;
  final DateTime? appliedAt;
  final DateTime? nextDueAt;
  final String veterinarianId;
  final String notes;
}

class PreventionRules {
  const PreventionRules._();

  static DateTime? writtenDueDate(DateTime? chosen) => chosen;

  static String? recordBlock({
    required Role role,
    required String productName,
    required DateTime? appliedAt,
  }) {
    if (!RoleAccess.canRecordPrevention(role)) return 'role_cannot_record';
    if (productName.trim().isEmpty) return 'product_required';
    if (appliedAt == null) return 'applied_at_required';
    return null;
  }
}
