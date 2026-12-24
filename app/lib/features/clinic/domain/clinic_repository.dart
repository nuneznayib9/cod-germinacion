import 'package:flutter/foundation.dart';

import '../../appointments/domain/appointment.dart';
import '../../auth/domain/role.dart';
import '../../clinical_records/domain/consultation.dart';
import '../../dentistry/domain/dental_chart.dart';
import '../../inventory/domain/inventory.dart';
import '../../owners_pets/domain/records.dart';
import '../../prescriptions/domain/prescription.dart';
import '../../prevention/domain/prevention.dart';
import 'clinic.dart';
import 'local_write.dart';

/// Clinic data port.
///
/// The device provider stores a JSON file and confirms a write only after
/// that file is stored. The Supabase provider confirms a write only after
/// the server ack. It must not embed the service role key. There is no
/// emulator.
abstract class ClinicRepository extends ChangeNotifier {
  bool get usesClinicCloud => false;

  /// Email and password against Supabase Auth. The device provider rejects it.
  Future<LocalWrite<Session>> signInWithPassword({
    required String email,
    required String password,
  }) async {
    return const LocalWrite.rejected('not_configured');
  }

  /// Runs [action]. The cloud provider waits for the server before it
  /// confirms. The device provider returns the same write.
  Future<LocalWrite<T>> finish<T>(LocalWrite<T> Function() action) {
    return Future<LocalWrite<T>>.value(action());
  }

  Session? get session;

  List<StaffAccount> demoAccounts();

  LocalWrite<Session> signInLocal({
    required String userId,
    required String password,
  });

  void signOut();

  LocalWrite<Session> selectClinic(String clinicId);

  Clinic? clinicById(String id);

  List<Pet> listPets();

  Pet? petById(String id);

  Owner? ownerById(String id);

  LocalWrite<Owner> saveOwner(Owner draft);

  LocalWrite<Pet> savePet(Pet draft);

  LocalWrite<Pet> changePetStatus(String petId, PetStatus status);

  List<WeightRecord> weightsFor(String petId);

  LocalWrite<WeightRecord> addWeight({
    required String petId,
    required double kilograms,
    required DateTime recordedAt,
  });

  List<Consultation> consultationsForPet(String petId);

  Consultation? consultationById(String id);

  LocalWrite<Consultation> saveDraft(Consultation draft);

  LocalWrite<Consultation> signConsultation(String id, {required DateTime at});

  LocalWrite<Consultation> addAddendum({
    required String consultationId,
    required String text,
    required DateTime at,
    String reason = '',
  });

  PrescriptionItem? prescriptionFor(String consultationId);

  LocalWrite<PrescriptionItem> savePrescription(PrescriptionItem draft);

  DentalChart? dentalChartFor(String consultationId);

  LocalWrite<DentalChart> saveToothFinding({
    required String consultationId,
    required int triadan,
    required ToothFindingKind kind,
    String? note,
  });

  LocalWrite<DentalChart> saveDentalProcedure({
    required String consultationId,
    required DentalProcedureKind kind,
    int? toothTriadan,
  });

  List<StaffAccount> veterinarians();

  List<Appointment> appointmentsOn(DateTime day);

  List<Appointment> appointmentsForPet(String petId);

  Appointment? appointmentById(String id);

  LocalWrite<Appointment> saveAppointment(Appointment draft);

  LocalWrite<Appointment> changeAppointmentStatus(
    String id,
    AppointmentStatus status,
  );

  List<Vaccination> vaccinationsForPet(String petId);

  LocalWrite<Vaccination> saveVaccination(Vaccination draft);

  List<Deworming> dewormingsForPet(String petId);

  LocalWrite<Deworming> saveDeworming(Deworming draft);

  List<Consultation> listConsultations();

  String displayNameFor(String userId);

  List<InventoryItem> listItems();

  InventoryItem? itemById(String id);

  LocalWrite<InventoryItem> saveItem({
    required String name,
    required String unit,
    required int minStock,
    required int unitCost,
  });

  List<InventoryMovement> movementsFor(String itemId);

  int stockOf(String itemId);

  LocalWrite<InventoryMovement> recordMovement({
    required String itemId,
    required MovementKind kind,
    required int quantity,
    int? adjustmentDelta,
    required String reason,
    required DateTime at,
    String? consultationId,
  });

  /// Always rejected. Movements stay so the count can be corrected by a new row.
  LocalWrite<InventoryMovement> deleteMovement(String id);

  List<StaffAccount> listStaff();

  LocalWrite<Clinic> updateClinicProfile(ClinicProfile profile);

  LocalWrite<StaffAccount> createStaff({
    required String fullName,
    required String loginName,
    required String password,
    required Role role,
  });

  LocalWrite<StaffAccount> deactivateStaff(String userId);
}
