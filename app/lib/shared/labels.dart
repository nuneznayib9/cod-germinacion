import '../features/appointments/domain/appointment.dart';
import '../features/auth/domain/role.dart';
import '../features/clinic/domain/local_write.dart';
import '../features/clinical_records/domain/consultation.dart';
import '../features/dentistry/domain/dental_chart.dart';
import '../features/inventory/domain/inventory.dart';
import '../features/owners_pets/domain/records.dart';
import '../l10n/gen/app_localizations.dart';

String roleLabel(AppLocalizations l10n, Role role) {
  return switch (role) {
    Role.clinicAdmin => l10n.roleClinicAdmin,
    Role.veterinarian => l10n.roleVeterinarian,
    Role.receptionist => l10n.roleReceptionist,
    Role.assistant => l10n.roleAssistant,
  };
}

String speciesLabel(AppLocalizations l10n, Species species) {
  return switch (species) {
    Species.dog => l10n.speciesDog,
    Species.cat => l10n.speciesCat,
  };
}

String petSexLabel(AppLocalizations l10n, PetSex sex) {
  return switch (sex) {
    PetSex.male => l10n.sexMale,
    PetSex.female => l10n.sexFemale,
    PetSex.unknown => l10n.sexUnknown,
  };
}

String petStatusLabel(AppLocalizations l10n, PetStatus status) {
  return switch (status) {
    PetStatus.active => l10n.petStatusActive,
    PetStatus.deceased => l10n.petStatusDeceased,
    PetStatus.transferred => l10n.petStatusTransferred,
    PetStatus.lost => l10n.petStatusLost,
  };
}

String consultationKindLabel(AppLocalizations l10n, ConsultationKind kind) {
  return switch (kind) {
    ConsultationKind.general => l10n.kindGeneral,
    ConsultationKind.dentistry => l10n.kindDentistry,
  };
}

String consultationStatusLabel(
  AppLocalizations l10n,
  ConsultationStatus status,
) {
  return switch (status) {
    ConsultationStatus.draft => l10n.statusDraft,
    ConsultationStatus.closedSigned => l10n.statusClosedSigned,
  };
}

String findingLabel(AppLocalizations l10n, ToothFindingKind kind) {
  return switch (kind) {
    ToothFindingKind.tartar => l10n.tartar,
    ToothFindingKind.gingivitis => l10n.gingivitis,
    ToothFindingKind.fracture => l10n.fracture,
    ToothFindingKind.missing => l10n.missingTooth,
    ToothFindingKind.mobility => l10n.mobility,
  };
}

String procedureLabel(AppLocalizations l10n, DentalProcedureKind kind) {
  return switch (kind) {
    DentalProcedureKind.cleaning => l10n.cleaning,
    DentalProcedureKind.extraction => l10n.extraction,
  };
}

String angleLabel(AppLocalizations l10n, PhotoAngle angle) {
  return switch (angle) {
    PhotoAngle.front => l10n.angleFront,
    PhotoAngle.left => l10n.angleLeft,
    PhotoAngle.right => l10n.angleRight,
    PhotoAngle.rear => l10n.angleRear,
  };
}

String vitalFieldLabel(AppLocalizations l10n, String field) {
  return switch (field) {
    'temperature_c' => l10n.temperature,
    'heart_rate_bpm' => l10n.heartRate,
    'respiratory_rate' => l10n.respiratoryRate,
    _ => field,
  };
}

String movementKindLabel(AppLocalizations l10n, MovementKind kind) {
  return switch (kind) {
    MovementKind.purchaseIn => l10n.kindPurchaseIn,
    MovementKind.clinicalUse => l10n.kindClinicalUse,
    MovementKind.adjustment => l10n.kindAdjustment,
    MovementKind.loss => l10n.kindLoss,
    MovementKind.expired => l10n.kindExpired,
  };
}

String appointmentStatusLabel(AppLocalizations l10n, AppointmentStatus status) {
  return switch (status) {
    AppointmentStatus.scheduled => l10n.statusScheduled,
    AppointmentStatus.confirmed => l10n.statusConfirmed,
    AppointmentStatus.inProgress => l10n.statusInProgress,
    AppointmentStatus.completed => l10n.statusCompleted,
    AppointmentStatus.cancelled => l10n.statusCancelled,
    AppointmentStatus.noShow => l10n.statusNoShow,
  };
}

String clinicDate(DateTime value) {
  final local = value.toLocal();
  final day = local.day.toString().padLeft(2, '0');
  final month = local.month.toString().padLeft(2, '0');
  return '$day/$month/${local.year}';
}

String clinicTime(DateTime value) {
  final local = value.toLocal();
  final hour = local.hour.toString().padLeft(2, '0');
  final minute = local.minute.toString().padLeft(2, '0');
  return '$hour:$minute';
}

String failedText(AppLocalizations l10n, LocalWrite<dynamic> write) {
  return messageFor(l10n, write.errorCode, detail: write.detail);
}

String savedText(
  AppLocalizations l10n,
  LocalWrite<dynamic> write,
  String onDevice,
) {
  if (write.storedInClinicCloud) return l10n.savedInCloud;
  return onDevice;
}

String messageFor(AppLocalizations l10n, String? code, {String? detail}) {
  return switch (code) {
    'role_cannot_sign' => l10n.roleCannotSign,
    'role_cannot_prescribe' => l10n.roleCannotPrescribe,
    'role_cannot_assess' => l10n.roleCannotAssess,
    'closed_signed' => l10n.closedSignedError,
    'addendum_only_after_closed' => l10n.addendumOnlyAfterClosed,
    'item_not_confirmed' => l10n.itemNotConfirmed,
    'license_missing' => l10n.licenseRequired,
    'tooth_not_in_formula' => l10n.toothNotInFormula,
    'not_dentistry_consultation' => l10n.notDentistryConsultation,
    'bad_credentials' => l10n.badCredentials,
    'required' => l10n.requiredField,
    'not_found' => l10n.notFound,
    'wrong_clinic' => l10n.wrongClinic,
    'role_cannot_schedule' => l10n.roleCannotSchedule,
    'role_cannot_cancel' => l10n.roleCannotCancel,
    'appointment_closed' => l10n.appointmentClosed,
    'invalid_transition' => l10n.invalidTransition,
    'not_veterinarian' => l10n.chooseVeterinarian,
    'cannot_reschedule' => l10n.cannotReschedule,
    'role_cannot_record' => l10n.roleCannotRecord,
    'product_required' => l10n.productRequired,
    'applied_at_required' => l10n.appliedAtRequired,
    'role_cannot_view_inventory' => l10n.noInventoryAccess,
    'role_cannot_move_stock' => l10n.roleCannotMoveStock,
    'role_cannot_create_item' => l10n.roleCannotCreateItem,
    'name_required' => l10n.nameRequired,
    'unit_required' => l10n.unitRequired,
    'consultation_required' => l10n.consultationRequired,
    'adjustment_zero' => l10n.adjustmentZero,
    'stock_would_be_negative' => l10n.stockWouldBeNegative,
    'reason_required' => l10n.reasonRequired,
    'quantity_required' => l10n.quantityRequired,
    'movement_immutable' => l10n.movementImmutable,
    'min_stock_invalid' => l10n.minStockInvalid,
    'unit_cost_invalid' => l10n.unitCostInvalid,
    'clinic_name_required' => l10n.clinicNameRequired,
    'role_cannot_manage_clinic' => l10n.roleCannotManageClinic,
    'staff_required' => l10n.staffRequired,
    'login_taken' => l10n.loginTaken,
    'cannot_deactivate_self' => l10n.cannotDeactivateSelf,
    'last_clinic_admin' => l10n.lastClinicAdmin,
    'inactive' => l10n.inactiveUser,
    'already_inactive' => l10n.alreadyInactive,
    'not_persisted' =>
      detail == null || detail.isEmpty
          ? l10n.notPersisted
          : '${l10n.notSavedCloud} $detail',
    _ => l10n.noSuccess,
  };
}
