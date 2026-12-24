import 'package:clinica_veterinaria/features/auth/domain/role.dart';
import 'package:clinica_veterinaria/features/clinic/data/demo_seed.dart';
import 'package:clinica_veterinaria/features/clinic/data/in_memory_clinic_repository.dart';
import 'package:clinica_veterinaria/features/clinic/data/memory_snapshot.dart';
import 'package:clinica_veterinaria/features/clinic/domain/clinic.dart';
import 'package:clinica_veterinaria/features/clinic/domain/local_write.dart';
import 'package:clinica_veterinaria/features/clinical_records/domain/consultation.dart';
import 'package:clinica_veterinaria/features/dentistry/domain/dental_chart.dart';
import 'package:clinica_veterinaria/features/owners_pets/domain/records.dart';
import 'package:clinica_veterinaria/features/prescriptions/domain/prescription.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('roles: only a veterinarian prescribes; admin and vet can sign', () {
    expect(RoleAccess.canSign(Role.veterinarian), isTrue);
    expect(RoleAccess.canSign(Role.clinicAdmin), isTrue);
    expect(RoleAccess.canSign(Role.receptionist), isFalse);
    expect(RoleAccess.canSign(Role.assistant), isFalse);
    expect(RoleAccess.canPrescribe(Role.veterinarian), isTrue);
    expect(RoleAccess.canPrescribe(Role.clinicAdmin), isFalse);
    expect(RoleAccess.canPrescribe(Role.receptionist), isFalse);
    expect(RoleAccess.canSetAssessment(Role.receptionist), isFalse);
    expect(RoleAccess.canSetAssessment(Role.assistant), isFalse);
    expect(RoleAccess.canOpenSign(Role.receptionist), isFalse);
    expect(RoleAccess.canOpenPrescription(Role.receptionist), isFalse);
  });

  test('visible alerts surface the drug allergy before clinical work', () {
    final repo = _demo();
    _as(repo, DemoSeed.vetId, 'vet-local');
    final dog = repo.petById(DemoSeed.dogId)!;
    final alerts = visibleAlerts(dog);
    expect(alerts.map((alert) => alert.label), contains('carprofen'));
    expect(alerts.single.kind, AlertKind.allergy);
    expect(visibleAlerts(repo.petById(DemoSeed.catId)!), isEmpty);
  });

  test('visible alerts also surface a chronic condition', () {
    const pet = Pet(
      id: 'pet-chronic',
      clinicId: DemoSeed.clinicId,
      ownerId: DemoSeed.ownerId,
      name: 'Nube',
      species: Species.cat,
      status: PetStatus.active,
      allergies: [],
      chronicConditions: ['diabetes'],
    );
    final alerts = visibleAlerts(pet);
    expect(alerts.single.kind, AlertKind.chronic);
    expect(alerts.single.label, 'diabetes');
  });

  test('a cloud write is success only after the clinic cloud confirms it', () {
    const write = LocalWrite<String>.cloud('saved');
    expect(write.confirmed, isTrue);
    expect(write.storedInClinicCloud, isTrue);
    expect(write.acceptedOnDevice, isFalse);
  });

  test('a pet is never removed when its status changes', () {
    final repo = _demo();
    _as(repo, DemoSeed.receptionId, 'reception-local');
    final before = repo.listPets().length;
    final write = repo.changePetStatus(DemoSeed.dogId, PetStatus.deceased);
    expect(write.acceptedOnDevice, isTrue);
    expect(write.storedInClinicCloud, isFalse);
    expect(repo.listPets().length, before);
    expect(repo.petById(DemoSeed.dogId)!.id, DemoSeed.dogId);
    expect(repo.petById(DemoSeed.dogId)!.status, PetStatus.deceased);
    expect(
      PetLifecycle.transition(repo.petById(DemoSeed.catId)!, PetStatus.lost).id,
      DemoSeed.catId,
    );
  });

  test('weight lives in its own records, not inside the pet row', () {
    final repo = _demo();
    _as(repo, DemoSeed.vetId, 'vet-local');
    expect(repo.weightsFor(DemoSeed.dogId).single.kilograms, 18.2);
    final added = repo.addWeight(
      petId: DemoSeed.dogId,
      kilograms: 18.4,
      recordedAt: DateTime.utc(2026, 12, 9),
    );
    expect(added.acceptedOnDevice, isTrue);
    expect(repo.weightsFor(DemoSeed.dogId), hasLength(2));
    expect(repo.petById(DemoSeed.dogId)!.name, 'Luna');
  });

  test('vitals only warn outside the reference range', () {
    final quiet = VitalRules.notices(
      const VitalSigns(
        temperatureC: 38.4,
        heartRateBpm: 90,
        respiratoryRate: 20,
      ),
    );
    final loud = VitalRules.notices(const VitalSigns(temperatureC: 41));
    expect(quiet, isEmpty);
    expect(loud.single.field, 'temperature_c');
    expect(loud.single.field.contains('diagnosis'), isFalse);
  });

  test('optional photos and a skip reason do not block a draft', () {
    final repo = _demo();
    _as(repo, DemoSeed.vetId, 'vet-local');
    expect(ConsultationRules.photosBlockSave(const []), isFalse);
    final write = repo.saveDraft(
      _draft(
        petId: DemoSeed.dogId,
        photos: const [
          ClinicalPhoto(angle: PhotoAngle.front, skipReason: 'patient moving'),
          ClinicalPhoto(angle: PhotoAngle.left),
        ],
      ),
    );
    expect(write.acceptedOnDevice, isTrue);
    expect(write.storedInClinicCloud, isFalse);
    expect(write.value!.photos.first.skipReason, 'patient moving');
  });

  test('receptionist cannot set assessment or sign; signed notes stay put', () {
    final repo = _demo();
    _as(repo, DemoSeed.receptionId, 'reception-local');
    final blocked = repo.saveDraft(
      _draft(petId: DemoSeed.dogId, assessment: 'otitis'),
    );
    expect(blocked.confirmed, isFalse);
    expect(blocked.errorCode, 'role_cannot_assess');
    expect(repo.consultationsForPet(DemoSeed.dogId), isEmpty);

    _as(repo, DemoSeed.assistantId, 'assistant-local');
    expect(
      repo
          .saveDraft(_draft(petId: DemoSeed.dogId, assessment: 'otitis'))
          .errorCode,
      'role_cannot_assess',
    );

    _as(repo, DemoSeed.vetId, 'vet-local');
    final draft = repo.saveDraft(
      _draft(petId: DemoSeed.dogId, assessment: 'otitis externa'),
    );
    expect(draft.acceptedOnDevice, isTrue);
    final id = draft.value!.id;

    _as(repo, DemoSeed.receptionId, 'reception-local');
    final denied = repo.signConsultation(id, at: DateTime.utc(2026, 12, 9));
    expect(denied.errorCode, 'role_cannot_sign');
    expect(repo.consultationById(id)!.status, ConsultationStatus.draft);

    _as(repo, DemoSeed.vetId, 'vet-local');
    final signed = repo.signConsultation(id, at: DateTime.utc(2026, 12, 9, 15));
    expect(signed.acceptedOnDevice, isTrue);
    expect(signed.value!.status, ConsultationStatus.closedSigned);

    final early = repo.addAddendum(
      consultationId: id,
      text: 'should wait',
      at: DateTime.utc(2026, 12, 9, 14),
    );
    expect(early.errorCode, isNull);
    expect(repo.consultationById(id)!.addenda, hasLength(1));

    _as(repo, DemoSeed.adminId, 'admin-local');
    final edited = repo.saveDraft(
      repo.consultationById(id)!.copyWith(assessment: 'rewritten'),
    );
    expect(edited.errorCode, 'closed_signed');
    expect(repo.consultationById(id)!.assessment, 'otitis externa');
    expect(repo.consultationById(id)!.subjective, 'cough');

    _as(repo, DemoSeed.receptionId, 'reception-local');
    expect(
      repo
          .addAddendum(
            consultationId: id,
            text: 'front desk note',
            at: DateTime.utc(2026, 12, 9, 16),
          )
          .errorCode,
      'role_cannot_sign',
    );
    expect(repo.consultationById(id)!.addenda, hasLength(1));
  });

  test('an addendum is rejected while the consultation is still a draft', () {
    final repo = _demo();
    _as(repo, DemoSeed.vetId, 'vet-local');
    final draft = repo.saveDraft(_draft(petId: DemoSeed.catId));
    final write = repo.addAddendum(
      consultationId: draft.value!.id,
      text: 'too soon',
      at: DateTime.utc(2026, 12, 9),
    );
    expect(write.errorCode, 'addendum_only_after_closed');
    expect(write.confirmed, isFalse);
  });

  test('clinic admin can sign and still cannot rewrite the signed note', () {
    final repo = _demo();
    _as(repo, DemoSeed.adminId, 'admin-local');
    final draft = repo.saveDraft(
      _draft(petId: DemoSeed.catId, assessment: 'checkup'),
    );
    final signed = repo.signConsultation(
      draft.value!.id,
      at: DateTime.utc(2026, 12, 9),
    );
    expect(signed.value!.signedByUserId, DemoSeed.adminId);
    expect(
      repo.saveDraft(signed.value!.copyWith(plan: 'changed')).errorCode,
      'closed_signed',
    );
  });

  test(
    'a prescription line is not issued without confirmation and a license',
    () {
      expect(
        DoseCalculator.totalMg(mgPerKg: 2, weightKg: 18.2),
        closeTo(36.4, 0.001),
      );
      expect(DoseCalculator.totalMg(mgPerKg: 0, weightKg: 18.2), isNull);
      final rules = PrescriptionRules.evaluate(
        role: Role.veterinarian,
        veterinarianConfirmed: false,
        license: 'VET-100',
        mgPerKg: 2,
        weightKg: 18.2,
        drugName: 'amoxicillin',
      );
      expect(rules.issued, isFalse);
      expect(rules.blockCode, 'item_not_confirmed');

      final repo = _demo();
      _as(repo, DemoSeed.vetId, 'vet-local');
      final consultation = repo.saveDraft(_draft(petId: DemoSeed.dogId));
      final id = consultation.value!.id;

      final unconfirmed = repo.savePrescription(
        _line(id, confirmed: false, license: 'VET-100'),
      );
      expect(unconfirmed.confirmed, isFalse);
      expect(unconfirmed.value!.issued, isFalse);
      expect(repo.prescriptionFor(id)!.issued, isFalse);

      final noLicense = repo.savePrescription(
        _line(id, confirmed: true, license: ' '),
      );
      expect(noLicense.errorCode, 'license_missing');
      expect(noLicense.confirmed, isFalse);
      expect(repo.prescriptionFor(id)!.issued, isFalse);

      final issued = repo.savePrescription(
        _line(id, confirmed: true, license: 'VET-100'),
      );
      expect(issued.acceptedOnDevice, isTrue);
      expect(issued.storedInClinicCloud, isFalse);
      expect(issued.value!.issued, isTrue);

      _as(repo, DemoSeed.receptionId, 'reception-local');
      final denied = repo.savePrescription(
        _line(id, confirmed: true, license: 'VET-100'),
      );
      expect(denied.errorCode, 'role_cannot_prescribe');
      expect(denied.value, isNull);

      _as(repo, DemoSeed.adminId, 'admin-local');
      expect(
        repo
            .savePrescription(_line(id, confirmed: true, license: 'VET-100'))
            .errorCode,
        'role_cannot_prescribe',
      );
    },
  );

  test('dog and cat formulas differ and findings stay on real teeth', () {
    expect(DentalFormula.teethFor(Species.dog), hasLength(42));
    expect(DentalFormula.teethFor(Species.cat), hasLength(30));
    expect(DentalFormula.exists(Species.dog, 105), isTrue);
    expect(DentalFormula.exists(Species.cat, 105), isFalse);
    expect(DentalFormula.exists(Species.dog, 311), isTrue);
    expect(DentalFormula.exists(Species.cat, 311), isFalse);
    expect(
      DentalFormula.teethFor(Species.dog)
          .containsAll(DentalFormula.teethFor(Species.cat)),
      isTrue,
    );

    final repo = _demo();
    _as(repo, DemoSeed.vetId, 'vet-local');
    final dogVisit = repo.saveDraft(
      _draft(petId: DemoSeed.dogId, kind: ConsultationKind.dentistry),
    );
    final catVisit = repo.saveDraft(
      _draft(petId: DemoSeed.catId, kind: ConsultationKind.dentistry),
    );
    final general = repo.saveDraft(_draft(petId: DemoSeed.dogId));

    expect(
      repo
          .saveToothFinding(
            consultationId: general.value!.id,
            triadan: 105,
            kind: ToothFindingKind.tartar,
          )
          .errorCode,
      'not_dentistry_consultation',
    );

    final dogFinding = repo.saveToothFinding(
      consultationId: dogVisit.value!.id,
      triadan: 105,
      kind: ToothFindingKind.tartar,
    );
    expect(dogFinding.acceptedOnDevice, isTrue);
    expect(dogFinding.value!.consultationId, dogVisit.value!.id);
    expect(dogFinding.value!.findings.single.triadan, 105);

    expect(
      repo
          .saveToothFinding(
            consultationId: catVisit.value!.id,
            triadan: 105,
            kind: ToothFindingKind.fracture,
          )
          .errorCode,
      'tooth_not_in_formula',
    );
    expect(repo.dentalChartFor(catVisit.value!.id), isNull);

    final catFinding = repo.saveToothFinding(
      consultationId: catVisit.value!.id,
      triadan: 304,
      kind: ToothFindingKind.gingivitis,
    );
    expect(catFinding.value!.species, Species.cat);
    expect(catFinding.value!.findings.single.kind, ToothFindingKind.gingivitis);

    expect(
      repo
          .saveDentalProcedure(
            consultationId: catVisit.value!.id,
            kind: DentalProcedureKind.extraction,
            toothTriadan: 105,
          )
          .errorCode,
      'tooth_not_in_formula',
    );
    final cleaning = repo.saveDentalProcedure(
      consultationId: dogVisit.value!.id,
      kind: DentalProcedureKind.cleaning,
    );
    expect(
      cleaning.value!.procedures.single.consultationId,
      dogVisit.value!.id,
    );
    expect(
      cleaning.value!.procedures.single.kind,
      DentalProcedureKind.cleaning,
    );
  });

  test('a membership picks the active clinic and hides the other one', () {
    final repo = InMemoryClinicRepository(
      MemorySnapshot(
        clinics: const [
          Clinic(id: 'clinic-a', name: 'A'),
          Clinic(id: 'clinic-b', name: 'B'),
        ],
        staff: const [
          StaffAccount(
            id: 'user-both',
            displayName: 'Both',
            email: 'both@local.test',
            localPassword: 'both-local',
            memberships: [
              Membership(
                id: 'mem-a',
                userId: 'user-both',
                clinicId: 'clinic-a',
                role: Role.veterinarian,
              ),
              Membership(
                id: 'mem-b',
                userId: 'user-both',
                clinicId: 'clinic-b',
                role: Role.receptionist,
              ),
            ],
          ),
        ],
        owners: const [
          Owner(id: 'own-a', clinicId: 'clinic-a', name: 'Owner A'),
          Owner(id: 'own-b', clinicId: 'clinic-b', name: 'Owner B'),
        ],
        pets: const [
          Pet(
            id: 'pet-a',
            clinicId: 'clinic-a',
            ownerId: 'own-a',
            name: 'Dog A',
            species: Species.dog,
            status: PetStatus.active,
            allergies: [],
            chronicConditions: [],
          ),
          Pet(
            id: 'pet-b',
            clinicId: 'clinic-b',
            ownerId: 'own-b',
            name: 'Cat B',
            species: Species.cat,
            status: PetStatus.active,
            allergies: [],
            chronicConditions: [],
          ),
        ],
        weights: const [],
      ),
    );
    _as(repo, 'user-both', 'both-local');
    expect(repo.session!.activeClinicId, 'clinic-a');
    expect(repo.session!.role, Role.veterinarian);
    expect(repo.listPets().map((pet) => pet.id), ['pet-a']);
    expect(repo.petById('pet-b'), isNull);

    final switched = repo.selectClinic('clinic-b');
    expect(switched.acceptedOnDevice, isTrue);
    expect(repo.session!.role, Role.receptionist);
    expect(repo.listPets().map((pet) => pet.id), ['pet-b']);
    final draft = repo.saveDraft(_draft(petId: 'pet-b'));
    expect(draft.acceptedOnDevice, isTrue);
    expect(
      repo
          .signConsultation(draft.value!.id, at: DateTime.utc(2026, 12, 9))
          .errorCode,
      'role_cannot_sign',
    );
    expect(
      repo.consultationById(draft.value!.id)!.status,
      ConsultationStatus.draft,
    );
    expect(repo.selectClinic('clinic-z').errorCode, 'wrong_clinic');
  });
}

InMemoryClinicRepository _demo() =>
    InMemoryClinicRepository(DemoSeed.snapshot());

void _as(InMemoryClinicRepository repo, String userId, String password) {
  final write = repo.signInLocal(userId: userId, password: password);
  expect(write.confirmed, isTrue, reason: write.errorCode);
}

Consultation _draft({
  required String petId,
  String assessment = '',
  ConsultationKind kind = ConsultationKind.general,
  List<ClinicalPhoto> photos = const [],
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
    assessment: assessment,
    plan: 'rest',
    photos: photos,
    vitals: const VitalSigns(temperatureC: 38.2),
    addenda: const [],
  );
}

PrescriptionItem _line(
  String consultationId, {
  required bool confirmed,
  required String license,
}) {
  return PrescriptionItem(
    id: '',
    clinicId: 'client-must-not-choose',
    consultationId: consultationId,
    drugName: 'amoxicillin',
    mgPerKg: 2,
    weightKg: 18.2,
    veterinarianConfirmed: confirmed,
    prescriberLicense: license,
    issued: false,
  );
}
