import 'dart:io';

import 'package:clinica_veterinaria/features/appointments/domain/appointment.dart';
import 'package:clinica_veterinaria/features/auth/domain/role.dart';
import 'package:clinica_veterinaria/features/clinic/data/demo_seed.dart';
import 'package:clinica_veterinaria/features/clinic/data/in_memory_clinic_repository.dart';
import 'package:clinica_veterinaria/features/clinic/data/memory_snapshot.dart';
import 'package:clinica_veterinaria/features/clinic/data/snapshot_store_io.dart';
import 'package:clinica_veterinaria/features/clinic/domain/clinic.dart';
import 'package:clinica_veterinaria/features/clinical_records/domain/consultation.dart';
import 'package:clinica_veterinaria/features/dentistry/domain/dental_chart.dart';
import 'package:clinica_veterinaria/features/inventory/domain/inventory.dart';
import 'package:clinica_veterinaria/features/owners_pets/domain/records.dart';
import 'package:clinica_veterinaria/features/prescriptions/domain/prescription.dart';
import 'package:clinica_veterinaria/features/prevention/domain/prevention.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('the last active clinic admin cannot be deactivated', () {
    final repo = InMemoryClinicRepository(DemoSeed.snapshot());
    _as(repo, DemoSeed.adminId, 'admin-local');

    final blocked = repo.deactivateStaff(DemoSeed.adminId);
    expect(blocked.confirmed, isFalse);
    expect(blocked.errorCode, 'last_clinic_admin');
    expect(_account(repo, DemoSeed.adminId).active, isTrue);

    final created = repo.createStaff(
      fullName: 'Otto Admin',
      loginName: 'otto',
      password: 'otto-local',
      role: Role.clinicAdmin,
    );
    expect(created.acceptedOnDevice, isTrue);

    final self = repo.deactivateStaff(DemoSeed.adminId);
    expect(self.confirmed, isFalse);
    expect(self.errorCode, 'cannot_deactivate_self');
    expect(_account(repo, DemoSeed.adminId).active, isTrue);

    final other = repo.deactivateStaff(created.value!.id);
    expect(other.acceptedOnDevice, isTrue);
    expect(other.value!.active, isFalse);
    expect(
      repo.demoAccounts().map((account) => account.id),
      isNot(contains(created.value!.id)),
    );

    final last = repo.deactivateStaff(DemoSeed.adminId);
    expect(last.errorCode, 'last_clinic_admin');
    expect(_account(repo, DemoSeed.adminId).active, isTrue);

    expect(
      repo
          .createStaff(
            fullName: ' ',
            loginName: 'sin-nombre',
            password: 'clave',
            role: Role.assistant,
          )
          .errorCode,
      'staff_required',
    );
    expect(
      repo
          .createStaff(
            fullName: 'Sin clave',
            loginName: 'sin-clave',
            password: '   ',
            role: Role.assistant,
          )
          .errorCode,
      'staff_required',
    );
    expect(
      repo
          .createStaff(
            fullName: 'Copia',
            loginName: 'admin@local.test',
            password: 'otra',
            role: Role.assistant,
          )
          .errorCode,
      'login_taken',
    );

    _as(repo, DemoSeed.vetId, 'vet-local');
    expect(
      repo.deactivateStaff(DemoSeed.assistantId).errorCode,
      'role_cannot_manage_clinic',
    );
    expect(
      repo
          .createStaff(
            fullName: 'Nadie',
            loginName: 'nadie',
            password: 'nadie-local',
            role: Role.assistant,
          )
          .errorCode,
      'role_cannot_manage_clinic',
    );
  });

  test('an inactive user cannot sign in', () {
    final repo = InMemoryClinicRepository(DemoSeed.snapshot());
    _as(repo, DemoSeed.adminId, 'admin-local');
    final created = repo.createStaff(
      fullName: 'Nia Vet',
      loginName: 'nia',
      password: 'nia-local',
      role: Role.veterinarian,
    );
    expect(created.acceptedOnDevice, isTrue);
    expect(repo.deactivateStaff(created.value!.id).acceptedOnDevice, isTrue);
    expect(_account(repo, created.value!.id).active, isFalse);

    repo.signOut();
    final denied = repo.signInLocal(
      userId: created.value!.id,
      password: 'nia-local',
    );
    expect(denied.confirmed, isFalse);
    expect(denied.errorCode, 'inactive');
    expect(repo.session, isNull);
  });

  test('an empty clinic name is rejected', () {
    final repo = InMemoryClinicRepository(DemoSeed.snapshot());
    _as(repo, DemoSeed.adminId, 'admin-local');
    final rejected = repo.updateClinicProfile(
      const ClinicProfile(name: '   ', phone: '1', address: 'Calle 1'),
    );
    expect(rejected.confirmed, isFalse);
    expect(rejected.errorCode, 'clinic_name_required');
    expect(repo.clinicById(DemoSeed.clinicId)!.name, 'Clínica Norte');

    final saved = repo.updateClinicProfile(
      const ClinicProfile(name: 'Clínica Sur', phone: '300', address: 'Cra 1'),
    );
    expect(saved.acceptedOnDevice, isTrue);
    expect(saved.storedInClinicCloud, isFalse);
    expect(repo.clinicById(DemoSeed.clinicId)!.name, 'Clínica Sur');
    expect(repo.clinicById(DemoSeed.clinicId)!.phone, '300');
    expect(repo.clinicById(DemoSeed.clinicId)!.address, 'Cra 1');

    _as(repo, DemoSeed.vetId, 'vet-local');
    expect(
      repo
          .updateClinicProfile(
            const ClinicProfile(name: 'Otra', phone: '', address: ''),
          )
          .errorCode,
      'role_cannot_manage_clinic',
    );
    expect(repo.clinicById(DemoSeed.clinicId)!.name, 'Clínica Sur');
  });

  test('a pdf is not issued without veterinarian confirmation', () {
    const unconfirmed = PrescriptionItem(
      id: 'rx',
      clinicId: 'c',
      consultationId: 'con',
      drugName: 'amoxicillin',
      mgPerKg: 2,
      weightKg: 10,
      veterinarianConfirmed: false,
      prescriberLicense: 'VET-100',
      issued: true,
    );
    expect(PrescriptionPdfRules.canEmit(unconfirmed), isFalse);
    expect(
      PrescriptionPdfRules.canEmit(
        unconfirmed.copyWith(veterinarianConfirmed: true, issued: false),
      ),
      isFalse,
    );
    expect(
      PrescriptionPdfRules.canEmit(
        unconfirmed.copyWith(
          veterinarianConfirmed: true,
          issued: true,
          prescriberLicense: ' ',
        ),
      ),
      isFalse,
    );
    expect(PrescriptionPdfRules.canEmit(null), isFalse);
    expect(
      PrescriptionPdfRules.canEmit(
        unconfirmed.copyWith(veterinarianConfirmed: true, issued: true),
      ),
      isTrue,
    );
  });

  test('a save that is not written to disk is not success', () {
    final repo = InMemoryClinicRepository(
      DemoSeed.snapshot(),
      store: _DenyStore(),
    );
    _as(repo, DemoSeed.adminId, 'admin-local');
    final write = repo.saveOwner(
      const Owner(
        id: DemoSeed.ownerId,
        clinicId: 'ignored',
        name: 'Cambiada',
        phone: '999',
      ),
    );
    expect(write.confirmed, isFalse);
    expect(write.errorCode, 'not_persisted');
    expect(repo.ownerById(DemoSeed.ownerId)!.name, 'Ana Ruiz');
    expect(repo.ownerById(DemoSeed.ownerId)!.phone, '3005550199');
  });

  test('demo users are created only when the device file is missing', () {
    final directory = Directory.systemTemp.createTempSync('clinica-file-');
    addTearDown(() {
      if (directory.existsSync()) directory.deleteSync(recursive: true);
    });
    final store = FileSnapshotStore(File('${directory.path}/clinic.json'));
    final first = InMemoryClinicRepository.opened(store);
    expect(store.exists, isTrue);
    expect(first.demoAccounts(), hasLength(4));

    _as(first, DemoSeed.adminId, 'admin-local');
    final profile = first.updateClinicProfile(
      const ClinicProfile(
        name: 'Clínica del Parque',
        phone: '3001112233',
        address: 'Calle 10',
      ),
    );
    expect(profile.acceptedOnDevice, isTrue);
    final person = first.createStaff(
      fullName: 'Luz Perez',
      loginName: 'luz',
      password: 'luz-local',
      role: Role.receptionist,
    );
    expect(person.acceptedOnDevice, isTrue);
    final owner = first.saveOwner(
      const Owner(id: '', clinicId: '', name: 'Nayib', phone: '3000000000'),
    );
    expect(owner.acceptedOnDevice, isTrue);

    _as(first, DemoSeed.vetId, 'vet-local');
    final visit = first.saveDraft(
      _draft(petId: DemoSeed.dogId, kind: ConsultationKind.dentistry),
    );
    expect(visit.acceptedOnDevice, isTrue);
    final chart = first.saveToothFinding(
      consultationId: visit.value!.id,
      triadan: 105,
      kind: ToothFindingKind.tartar,
    );
    expect(chart.acceptedOnDevice, isTrue);
    final prescription = first.savePrescription(
      PrescriptionItem(
        id: '',
        clinicId: '',
        consultationId: visit.value!.id,
        drugName: 'amoxicillin',
        mgPerKg: 2,
        weightKg: 18.2,
        veterinarianConfirmed: true,
        prescriberLicense: 'VET-100',
        issued: false,
        administrationRoute: 'oral',
        frequency: 'cada 12 h',
      ),
    );
    expect(prescription.acceptedOnDevice, isTrue);
    final appointment = first.saveAppointment(
      Appointment(
        id: '',
        clinicId: '',
        petId: DemoSeed.dogId,
        veterinarianUserId: DemoSeed.vetId,
        startsAt: DateTime.utc(2026, 12, 9, 15),
        durationMinutes: 30,
        reason: 'Control',
        status: AppointmentStatus.scheduled,
      ),
    );
    expect(appointment.acceptedOnDevice, isTrue);
    final vaccine = first.saveVaccination(
      Vaccination(
        id: '',
        clinicId: '',
        petId: DemoSeed.dogId,
        productName: 'Rabia',
        manufacturer: 'Lab',
        batchNumber: 'L1',
        appliedAt: DateTime.utc(2026, 12, 9),
        veterinarianId: DemoSeed.vetId,
        notes: '',
      ),
    );
    expect(vaccine.acceptedOnDevice, isTrue);

    _as(first, DemoSeed.adminId, 'admin-local');
    final item = first.saveItem(
      name: 'Gasa',
      unit: 'unidad',
      minStock: 2,
      unitCost: 10,
    );
    expect(item.acceptedOnDevice, isTrue);
    final movement = first.recordMovement(
      itemId: item.value!.id,
      kind: MovementKind.purchaseIn,
      quantity: 6,
      reason: 'compra',
      at: DateTime.utc(2026, 12, 9, 16),
    );
    expect(movement.acceptedOnDevice, isTrue);

    final second = InMemoryClinicRepository.opened(store);
    expect(
      second.demoAccounts().map((account) => account.loginLabel),
      contains('luz'),
    );
    expect(
      second.demoAccounts().where((account) => account.loginLabel == 'luz'),
      hasLength(1),
    );
    expect(second.demoAccounts(), hasLength(5));

    _as(second, DemoSeed.adminId, 'admin-local');
    expect(second.clinicById(DemoSeed.clinicId)!.name, 'Clínica del Parque');
    expect(second.clinicById(DemoSeed.clinicId)!.phone, '3001112233');
    expect(second.ownerById(owner.value!.id)!.name, 'Nayib');
    expect(
      second.petById(DemoSeed.dogId)!.allergies.single.substance,
      'carprofen',
    );
    expect(second.weightsFor(DemoSeed.dogId).single.kilograms, 18.2);
    expect(second.consultationById(visit.value!.id)!.subjective, 'cough');
    expect(
      second.dentalChartFor(visit.value!.id)!.findings.single.triadan,
      105,
    );
    expect(second.appointmentsForPet(DemoSeed.dogId).single.reason, 'Control');
    expect(
      second.vaccinationsForPet(DemoSeed.dogId).single.productName,
      'Rabia',
    );
    expect(second.stockOf(item.value!.id), 6);
    expect(second.listItems().single.name, 'Gasa');

    _as(second, DemoSeed.vetId, 'vet-local');
    final line = second.prescriptionFor(visit.value!.id)!;
    expect(line.issued, isTrue);
    expect(line.drugName, 'amoxicillin');
    expect(line.administrationRoute, 'oral');
    expect(line.frequency, 'cada 12 h');
    expect(PrescriptionPdfRules.canEmit(line), isTrue);

    final again = second.saveOwner(
      const Owner(id: '', clinicId: '', name: 'Otro', phone: ''),
    );
    expect(again.acceptedOnDevice, isTrue);
    expect(again.value!.id, isNot(owner.value!.id));

    final custom = FileSnapshotStore(File('${directory.path}/custom.json'));
    expect(
      custom.write(
        const MemorySnapshot(
          clinics: [Clinic(id: 'c1', name: 'Mia')],
          staff: [
            StaffAccount(
              id: 'user-only',
              displayName: 'Solo',
              email: 'solo@local.test',
              loginName: 'solo',
              localPassword: 'solo-local',
              memberships: [
                Membership(
                  id: 'm1',
                  userId: 'user-only',
                  clinicId: 'c1',
                  role: Role.clinicAdmin,
                ),
              ],
            ),
          ],
          owners: [],
          pets: [],
          weights: [],
        ),
      ),
      isTrue,
    );
    final opened = InMemoryClinicRepository.opened(custom);
    expect(opened.demoAccounts().map((account) => account.id), ['user-only']);
  });
}

StaffAccount _account(InMemoryClinicRepository repo, String id) {
  return repo.listStaff().singleWhere((account) => account.id == id);
}

void _as(InMemoryClinicRepository repo, String userId, String password) {
  final write = repo.signInLocal(userId: userId, password: password);
  expect(write.confirmed, isTrue, reason: write.errorCode);
}

Consultation _draft({
  required String petId,
  ConsultationKind kind = ConsultationKind.general,
}) {
  return Consultation(
    id: '',
    clinicId: 'client-must-not-choose',
    petId: petId,
    authorUserId: '',
    kind: kind,
    status: ConsultationStatus.draft,
    subjective: 'cough',
    objective: 'alert',
    assessment: '',
    plan: 'rest',
    photos: const [],
    vitals: const VitalSigns(temperatureC: 38.2),
    addenda: const [],
  );
}

class _DenyStore implements SnapshotStore {
  @override
  bool get exists => false;

  @override
  MemorySnapshot? read() => null;

  @override
  bool write(MemorySnapshot snapshot) => false;
}
