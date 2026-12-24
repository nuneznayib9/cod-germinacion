import 'package:clinica_veterinaria/features/appointments/domain/appointment.dart';
import 'package:clinica_veterinaria/features/auth/domain/role.dart';
import 'package:clinica_veterinaria/features/clinic/data/demo_seed.dart';
import 'package:clinica_veterinaria/features/clinic/data/in_memory_clinic_repository.dart';
import 'package:clinica_veterinaria/features/prevention/domain/prevention.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('appointment transitions keep cancelled and no-show final', () {
    expect(
      AppointmentRules.transitionBlock(
        AppointmentStatus.scheduled,
        AppointmentStatus.completed,
      ),
      'invalid_transition',
    );
    expect(
      AppointmentRules.transitionBlock(
        AppointmentStatus.cancelled,
        AppointmentStatus.completed,
      ),
      'appointment_closed',
    );
    expect(
      AppointmentRules.transitionBlock(
        AppointmentStatus.noShow,
        AppointmentStatus.confirmed,
      ),
      'appointment_closed',
    );
    expect(
      AppointmentRules.transitionBlock(
        AppointmentStatus.completed,
        AppointmentStatus.cancelled,
      ),
      'appointment_closed',
    );

    final repo = _demo();
    _as(repo, DemoSeed.receptionId, 'reception-local');
    final day = DateTime(2026, 6, 2, 11, 15);
    final created = repo.saveAppointment(
      _appointment(petId: DemoSeed.dogId, startsAt: day, reason: 'control'),
    );
    expect(created.acceptedOnDevice, isTrue);
    expect(created.storedInClinicCloud, isFalse);
    expect(created.value!.status, AppointmentStatus.scheduled);
    final id = created.value!.id;

    expect(
      repo.changeAppointmentStatus(id, AppointmentStatus.completed).errorCode,
      'invalid_transition',
    );
    expect(repo.appointmentById(id)!.status, AppointmentStatus.scheduled);

    expect(
      repo
          .changeAppointmentStatus(id, AppointmentStatus.confirmed)
          .acceptedOnDevice,
      isTrue,
    );
    expect(
      repo
          .changeAppointmentStatus(id, AppointmentStatus.inProgress)
          .acceptedOnDevice,
      isTrue,
    );
    final completed = repo.changeAppointmentStatus(
      id,
      AppointmentStatus.completed,
    );
    expect(completed.value!.status, AppointmentStatus.completed);
    expect(
      repo.changeAppointmentStatus(id, AppointmentStatus.cancelled).errorCode,
      'appointment_closed',
    );
    expect(repo.appointmentById(id)!.status, AppointmentStatus.completed);
    expect(repo.appointmentsOn(day).single.id, id);

    final cancelled = repo.saveAppointment(
      _appointment(petId: DemoSeed.catId, startsAt: day, reason: 'bano'),
    );
    final cancelledId = cancelled.value!.id;
    expect(
      repo
          .changeAppointmentStatus(cancelledId, AppointmentStatus.cancelled)
          .acceptedOnDevice,
      isTrue,
    );
    expect(
      repo
          .changeAppointmentStatus(cancelledId, AppointmentStatus.completed)
          .errorCode,
      'appointment_closed',
    );
    expect(repo.appointmentsOn(day), hasLength(2));
    expect(
      repo.appointmentById(cancelledId)!.status,
      AppointmentStatus.cancelled,
    );

    final missed = repo.saveAppointment(
      _appointment(
        petId: DemoSeed.dogId,
        startsAt: DateTime(2026, 6, 2, 15),
        reason: 'revision',
      ),
    );
    expect(
      repo
          .changeAppointmentStatus(missed.value!.id, AppointmentStatus.noShow)
          .acceptedOnDevice,
      isTrue,
    );
    expect(
      repo
          .changeAppointmentStatus(
            missed.value!.id,
            AppointmentStatus.confirmed,
          )
          .errorCode,
      'appointment_closed',
    );
    expect(
      repo.appointmentById(missed.value!.id)!.status,
      AppointmentStatus.noShow,
    );
  });

  test(
    'reception reschedules; assistant can move a visit but cannot cancel',
    () {
      final repo = _demo();
      _as(repo, DemoSeed.vetId, 'vet-local');
      final original = DateTime(2026, 6, 2, 9);
      final created = repo.saveAppointment(
        _appointment(petId: DemoSeed.dogId, startsAt: original),
      );
      final id = created.value!.id;
      expect(
        repo.appointmentsOn(DateTime(2026, 6, 2)).single.petId,
        DemoSeed.dogId,
      );
      expect(repo.appointmentsOn(DateTime(2026, 6, 4)), isEmpty);
      expect(repo.appointmentsForPet(DemoSeed.dogId).single.reason, 'control');

      final skipped = repo.saveAppointment(
        _appointment(
          petId: DemoSeed.dogId,
          startsAt: original,
          status: AppointmentStatus.completed,
        ),
      );
      expect(skipped.value!.status, AppointmentStatus.scheduled);

      _as(repo, DemoSeed.receptionId, 'reception-local');
      repo.changeAppointmentStatus(id, AppointmentStatus.confirmed);
      final later = DateTime(2026, 6, 4, 16, 30);
      final moved = repo.saveAppointment(
        repo
            .appointmentById(id)!
            .copyWith(
              startsAt: later,
              reason: 'control tarde',
              status: AppointmentStatus.cancelled,
            ),
      );
      expect(moved.acceptedOnDevice, isTrue);
      expect(moved.value!.id, id);
      expect(moved.value!.status, AppointmentStatus.confirmed);
      expect(moved.value!.startsAt, later);
      expect(moved.value!.reason, 'control tarde');
      expect(
        repo.appointmentsOn(original).map((row) => row.id),
        isNot(contains(id)),
      );
      expect(repo.appointmentsOn(later).single.id, id);

      _as(repo, DemoSeed.assistantId, 'assistant-local');
      expect(repo.appointmentsOn(later).single.reason, 'control tarde');
      expect(
        repo.changeAppointmentStatus(id, AppointmentStatus.cancelled).errorCode,
        'role_cannot_cancel',
      );
      expect(repo.appointmentById(id)!.status, AppointmentStatus.confirmed);
      expect(
        repo
            .changeAppointmentStatus(id, AppointmentStatus.inProgress)
            .acceptedOnDevice,
        isTrue,
      );
      expect(repo.appointmentById(id)!.status, AppointmentStatus.inProgress);
      final before = repo.appointmentsForPet(DemoSeed.dogId).length;
      expect(
        repo
            .saveAppointment(
              _appointment(petId: DemoSeed.dogId, startsAt: later, id: id),
            )
            .errorCode,
        'role_cannot_schedule',
      );
      expect(
        repo
            .saveAppointment(
              _appointment(petId: DemoSeed.catId, startsAt: later),
            )
            .errorCode,
        'role_cannot_schedule',
      );
      expect(repo.appointmentsForPet(DemoSeed.dogId), hasLength(before));
      expect(repo.appointmentById(id)!.startsAt, later);

      _as(repo, DemoSeed.adminId, 'admin-local');
      expect(
        repo
            .saveAppointment(
              repo.appointmentById(id)!.copyWith(reason: 'control admin'),
            )
            .errorCode,
        'cannot_reschedule',
      );
      expect(repo.appointmentById(id)!.reason, 'control tarde');
      expect(RoleAccess.canSchedule(Role.assistant), isFalse);
      expect(RoleAccess.canCancelAppointment(Role.assistant), isFalse);
      expect(RoleAccess.canSchedule(Role.receptionist), isTrue);
      expect(RoleAccess.canCancelAppointment(Role.clinicAdmin), isTrue);
    },
  );

  test('nextDueAt stays empty unless the veterinarian writes it', () {
    expect(PreventionRules.writtenDueDate(null), isNull);
    final chosen = DateTime(2026, 3, 20, 9);
    expect(PreventionRules.writtenDueDate(chosen), chosen);

    final repo = _demo();
    _as(repo, DemoSeed.vetId, 'vet-local');
    final applied = DateTime(2026, 3, 1, 9);
    final vaccine = repo.saveVaccination(
      Vaccination(
        id: '',
        clinicId: 'client-must-not-choose',
        petId: DemoSeed.dogId,
        productName: 'Rabia',
        manufacturer: 'Lab',
        batchNumber: 'L-1',
        appliedAt: applied,
        nextDueAt: null,
        veterinarianId: DemoSeed.vetId,
        notes: '',
      ),
    );
    expect(vaccine.acceptedOnDevice, isTrue);
    expect(vaccine.value!.appliedAt, applied);
    expect(vaccine.value!.nextDueAt, isNull);
    expect(
      vaccine.value!.nextDueAt,
      isNot(applied.add(const Duration(days: 365))),
    );
    expect(repo.vaccinationsForPet(DemoSeed.dogId).single.productName, 'Rabia');
    expect(repo.dewormingsForPet(DemoSeed.dogId), isEmpty);

    final dated = repo.saveVaccination(
      Vaccination(
        id: '',
        clinicId: '',
        petId: DemoSeed.dogId,
        productName: 'Moquillo',
        manufacturer: '',
        batchNumber: '',
        appliedAt: applied,
        nextDueAt: chosen,
        veterinarianId: DemoSeed.vetId,
        notes: '',
      ),
    );
    expect(dated.value!.nextDueAt, chosen);
    expect(
      dated.value!.nextDueAt,
      isNot(applied.add(const Duration(days: 21))),
    );

    final deworm = repo.saveDeworming(
      Deworming(
        id: '',
        clinicId: '',
        petId: DemoSeed.catId,
        productName: 'Milbemax',
        activeIngredient: 'milbemicina',
        dose: '1 tab',
        route: 'oral',
        appliedAt: applied,
        nextDueAt: null,
        veterinarianId: DemoSeed.vetId,
        notes: '',
        weightAtApplication: 4.1,
      ),
    );
    expect(deworm.value!.nextDueAt, isNull);
    expect(deworm.value!.productName, 'Milbemax');
    expect(repo.vaccinationsForPet(DemoSeed.catId), isEmpty);
    expect(repo.dewormingsForPet(DemoSeed.catId).single.dose, '1 tab');

    expect(
      repo
          .saveVaccination(
            Vaccination(
              id: '',
              clinicId: '',
              petId: DemoSeed.dogId,
              productName: ' ',
              manufacturer: '',
              batchNumber: '',
              appliedAt: applied,
              veterinarianId: DemoSeed.vetId,
              notes: '',
            ),
          )
          .errorCode,
      'product_required',
    );
    expect(
      repo
          .saveDeworming(
            Deworming(
              id: '',
              clinicId: '',
              petId: DemoSeed.dogId,
              productName: 'Drontal',
              activeIngredient: '',
              dose: '',
              route: '',
              appliedAt: null,
              veterinarianId: DemoSeed.vetId,
              notes: '',
            ),
          )
          .errorCode,
      'applied_at_required',
    );
    expect(
      repo.dewormingsForPet(DemoSeed.dogId).map((row) => row.productName),
      isNot(contains('Drontal')),
    );

    _as(repo, DemoSeed.receptionId, 'reception-local');
    expect(repo.vaccinationsForPet(DemoSeed.dogId), hasLength(2));
    expect(
      repo
          .saveVaccination(
            Vaccination(
              id: '',
              clinicId: '',
              petId: DemoSeed.dogId,
              productName: 'Rabia',
              manufacturer: '',
              batchNumber: '',
              appliedAt: applied,
              nextDueAt: null,
              veterinarianId: DemoSeed.vetId,
              notes: '',
            ),
          )
          .errorCode,
      'role_cannot_record',
    );
    expect(repo.vaccinationsForPet(DemoSeed.dogId), hasLength(2));

    _as(repo, DemoSeed.assistantId, 'assistant-local');
    expect(
      repo
          .saveDeworming(
            Deworming(
              id: '',
              clinicId: '',
              petId: DemoSeed.catId,
              productName: 'Milbemax',
              activeIngredient: '',
              dose: '',
              route: '',
              appliedAt: applied,
              veterinarianId: DemoSeed.vetId,
              notes: '',
            ),
          )
          .errorCode,
      'role_cannot_record',
    );
    expect(repo.dewormingsForPet(DemoSeed.catId), hasLength(1));

    _as(repo, DemoSeed.adminId, 'admin-local');
    final adminShot = repo.saveVaccination(
      Vaccination(
        id: '',
        clinicId: '',
        petId: DemoSeed.catId,
        productName: 'Leucemia',
        manufacturer: '',
        batchNumber: '',
        appliedAt: applied,
        nextDueAt: null,
        veterinarianId: DemoSeed.vetId,
        notes: '',
      ),
    );
    expect(adminShot.acceptedOnDevice, isTrue);
    expect(adminShot.value!.nextDueAt, isNull);
    expect(RoleAccess.canRecordPrevention(Role.receptionist), isFalse);
    expect(RoleAccess.canRecordPrevention(Role.assistant), isFalse);
    expect(RoleAccess.canRecordPrevention(Role.veterinarian), isTrue);
    expect(RoleAccess.canRecordPrevention(Role.clinicAdmin), isTrue);
  });
}

InMemoryClinicRepository _demo() =>
    InMemoryClinicRepository(DemoSeed.snapshot());

void _as(InMemoryClinicRepository repo, String userId, String password) {
  final write = repo.signInLocal(userId: userId, password: password);
  expect(write.confirmed, isTrue, reason: write.errorCode);
}

Appointment _appointment({
  required String petId,
  required DateTime startsAt,
  String reason = 'control',
  AppointmentStatus status = AppointmentStatus.scheduled,
  String id = '',
}) {
  return Appointment(
    id: id,
    clinicId: 'client-must-not-choose',
    petId: petId,
    veterinarianUserId: DemoSeed.vetId,
    startsAt: startsAt,
    durationMinutes: 20,
    reason: reason,
    status: status,
  );
}
