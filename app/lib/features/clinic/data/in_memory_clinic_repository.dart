import '../../appointments/domain/appointment.dart';
import '../../auth/domain/role.dart';
import '../../clinical_records/domain/consultation.dart';
import '../../dentistry/domain/dental_chart.dart';
import '../../inventory/domain/inventory.dart';
import '../../owners_pets/domain/records.dart';
import '../../prescriptions/domain/prescription.dart';
import '../../prevention/domain/prevention.dart';
import '../domain/clinic.dart';
import '../domain/clinic_repository.dart';
import '../domain/local_write.dart';
import 'demo_seed.dart';
import 'memory_snapshot.dart';
import 'snapshot_store.dart';
import 'uuid_ids.dart';

/// Device store. A confirmed write was flushed to [SnapshotStore].
/// It never reports a cloud write.
///
/// Without a store (domain tests) the snapshot stays in memory.
/// The app always attaches a file store. The four demo users are written
/// only when that file does not exist yet.
class InMemoryClinicRepository extends ClinicRepository {
  InMemoryClinicRepository(
    MemorySnapshot snapshot, {
    this._store,
    this.uuidIds = false,
  }) {
    _restore(snapshot);
  }

  factory InMemoryClinicRepository.opened(SnapshotStore store) {
    if (store.exists) {
      final loaded = store.read();
      if (loaded != null) {
        return InMemoryClinicRepository(loaded, store: store);
      }
      return InMemoryClinicRepository(MemorySnapshot.empty(), store: store);
    }
    final repo = InMemoryClinicRepository(DemoSeed.snapshot(), store: store);
    repo._writeThrough();
    return repo;
  }

  final SnapshotStore? _store;
  final bool uuidIds;
  final Map<String, Clinic> _clinics = {};
  final Map<String, StaffAccount> _staff = {};
  final Map<String, Owner> _owners = {};
  final Map<String, Pet> _pets = {};
  final Map<String, WeightRecord> _weights = {};
  final Map<String, Consultation> _consultations = {};
  final Map<String, PrescriptionItem> _prescriptions = {};
  final Map<String, DentalChart> _charts = {};
  final Map<String, Appointment> _appointments = {};
  final Map<String, Vaccination> _vaccinations = {};
  final Map<String, Deworming> _dewormings = {};
  final Map<String, InventoryItem> _items = {};
  final Map<String, InventoryMovement> _movements = {};

  int _seq = 100;
  Session? _session;

  String _nextId(String prefix) {
    if (uuidIds) return newUuid();
    return '$prefix-${_seq++}';
  }

  MemorySnapshot capture() => _capture();

  void replaceSnapshot(MemorySnapshot snapshot) {
    _restore(snapshot);
    notifyListeners();
  }

  void adoptSession(Session session) {
    _session = session;
    notifyListeners();
  }

  void relinkStaff(String fromId, String toId) {
    final account = _staff.remove(fromId);
    if (account == null) return;
    _staff[toId] = StaffAccount(
      id: toId,
      displayName: account.displayName,
      email: account.email,
      localPassword: account.localPassword,
      memberships: [
        for (final membership in account.memberships)
          Membership(
            id: membership.id,
            userId: toId,
            clinicId: membership.clinicId,
            role: membership.role,
          ),
      ],
      licenseNumber: account.licenseNumber,
      loginName: account.loginName,
      active: account.active,
    );
  }

  void forgetPasswords() {
    final ids = _staff.keys.toList();
    var changed = false;
    for (final id in ids) {
      final account = _staff[id]!;
      if (account.localPassword.isEmpty) continue;
      changed = true;
      _staff[id] = StaffAccount(
        id: account.id,
        displayName: account.displayName,
        email: account.email,
        localPassword: '',
        memberships: account.memberships,
        licenseNumber: account.licenseNumber,
        loginName: account.loginName,
        active: account.active,
      );
    }
    if (changed) notifyListeners();
  }

  void _restore(MemorySnapshot snapshot) {
    _fill(_clinics, snapshot.clinics, (row) => row.id);
    _fill(_staff, snapshot.staff, (row) => row.id);
    _fill(_owners, snapshot.owners, (row) => row.id);
    _fill(_pets, snapshot.pets, (row) => row.id);
    _fill(_weights, snapshot.weights, (row) => row.id);
    _fill(_consultations, snapshot.consultations, (row) => row.id);
    _fill(_prescriptions, snapshot.prescriptions, (row) => row.id);
    _fill(_charts, snapshot.charts, (row) => row.id);
    _fill(_appointments, snapshot.appointments, (row) => row.id);
    _fill(_vaccinations, snapshot.vaccinations, (row) => row.id);
    _fill(_dewormings, snapshot.dewormings, (row) => row.id);
    _fill(_items, snapshot.items, (row) => row.id);
    _fill(_movements, snapshot.movements, (row) => row.id);
    _seq = snapshot.nextSeq;
  }

  void _fill<T>(Map<String, T> target, List<T> rows, String Function(T) id) {
    target
      ..clear()
      ..addEntries(rows.map((row) => MapEntry(id(row), row)));
  }

  MemorySnapshot _capture() {
    return MemorySnapshot(
      clinics: _clinics.values.toList(),
      staff: _staff.values.toList(),
      owners: _owners.values.toList(),
      pets: _pets.values.toList(),
      weights: _weights.values.toList(),
      consultations: _consultations.values.toList(),
      prescriptions: _prescriptions.values.toList(),
      charts: _charts.values.toList(),
      appointments: _appointments.values.toList(),
      vaccinations: _vaccinations.values.toList(),
      dewormings: _dewormings.values.toList(),
      items: _items.values.toList(),
      movements: _movements.values.toList(),
      nextSeq: _seq,
    );
  }

  bool _writeThrough() {
    final store = _store;
    if (store == null) return true;
    return store.write(_capture());
  }

  LocalWrite<T> _commit<T>(
    MemorySnapshot before,
    T value, {
    String? blockCode,
  }) {
    if (!_writeThrough()) {
      _restore(before);
      return const LocalWrite.rejected('not_persisted');
    }
    notifyListeners();
    if (blockCode != null) return LocalWrite.blocked(value, blockCode);
    return LocalWrite.confirmed(value);
  }

  @override
  Session? get session => _session;

  @override
  List<StaffAccount> demoAccounts() {
    return _staff.values.where((account) => account.active).toList();
  }

  @override
  LocalWrite<Session> signInLocal({
    required String userId,
    required String password,
  }) {
    final account = _staff[userId];
    if (account == null ||
        account.localPassword != password ||
        account.memberships.isEmpty) {
      _session = null;
      notifyListeners();
      return const LocalWrite.rejected('bad_credentials');
    }
    if (!account.active) {
      _session = null;
      notifyListeners();
      return const LocalWrite.rejected('inactive');
    }
    final membership = account.memberships.first;
    _session = Session(
      userId: account.id,
      displayName: account.displayName,
      activeClinicId: membership.clinicId,
      role: membership.role,
      memberships: account.memberships,
    );
    notifyListeners();
    return LocalWrite.confirmed(_session!);
  }

  @override
  void signOut() {
    _session = null;
    notifyListeners();
  }

  @override
  LocalWrite<Session> selectClinic(String clinicId) {
    final current = _session;
    if (current == null) return const LocalWrite.rejected('not_found');
    Membership? membership;
    for (final item in current.memberships) {
      if (item.clinicId == clinicId) membership = item;
    }
    if (membership == null) return const LocalWrite.rejected('wrong_clinic');
    _session = Session(
      userId: current.userId,
      displayName: current.displayName,
      activeClinicId: clinicId,
      role: membership.role,
      memberships: current.memberships,
    );
    notifyListeners();
    return LocalWrite.confirmed(_session!);
  }

  String? get _clinicId => _session?.activeClinicId;

  @override
  Clinic? clinicById(String id) {
    final clinic = _clinics[id];
    if (clinic == null || clinic.id != _clinicId) return null;
    return clinic;
  }

  @override
  List<Pet> listPets() {
    final clinicId = _clinicId;
    if (clinicId == null) return const [];
    return _pets.values.where((pet) => pet.clinicId == clinicId).toList();
  }

  @override
  Pet? petById(String id) {
    final pet = _pets[id];
    if (pet == null || pet.clinicId != _clinicId) return null;
    return pet;
  }

  @override
  Owner? ownerById(String id) {
    final owner = _owners[id];
    if (owner == null || owner.clinicId != _clinicId) return null;
    return owner;
  }

  @override
  LocalWrite<Owner> saveOwner(Owner draft) {
    final clinicId = _clinicId;
    if (clinicId == null) return const LocalWrite.rejected('not_found');
    if (draft.name.trim().isEmpty) return const LocalWrite.rejected('required');
    final stored = Owner(
      id: draft.id.isEmpty ? _nextId('own') : draft.id,
      clinicId: clinicId,
      name: draft.name.trim(),
      phone: draft.phone.trim(),
    );
    final before = _capture();
    _owners[stored.id] = stored;
    return _commit(before, stored);
  }

  @override
  LocalWrite<Pet> savePet(Pet draft) {
    final clinicId = _clinicId;
    if (clinicId == null) return const LocalWrite.rejected('not_found');
    if (draft.name.trim().isEmpty || ownerById(draft.ownerId) == null) {
      return const LocalWrite.rejected('required');
    }
    final stored = draft.copyWith(
      id: draft.id.isEmpty ? _nextId('pet') : draft.id,
      clinicId: clinicId,
      name: draft.name.trim(),
    );
    final before = _capture();
    _pets[stored.id] = stored;
    return _commit(before, stored);
  }

  @override
  LocalWrite<Pet> changePetStatus(String petId, PetStatus status) {
    final pet = petById(petId);
    if (pet == null) return const LocalWrite.rejected('not_found');
    final next = PetLifecycle.transition(pet, status);
    final before = _capture();
    _pets[next.id] = next;
    return _commit(before, next);
  }

  @override
  List<WeightRecord> weightsFor(String petId) {
    final clinicId = _clinicId;
    if (clinicId == null) return const [];
    return _weights.values
        .where((row) => row.clinicId == clinicId && row.petId == petId)
        .toList();
  }

  @override
  LocalWrite<WeightRecord> addWeight({
    required String petId,
    required double kilograms,
    required DateTime recordedAt,
  }) {
    final clinicId = _clinicId;
    if (clinicId == null || petById(petId) == null) {
      return const LocalWrite.rejected('not_found');
    }
    if (kilograms <= 0) return const LocalWrite.rejected('required');
    final row = WeightRecord(
      id: _nextId('wt'),
      clinicId: clinicId,
      petId: petId,
      kilograms: kilograms,
      recordedAt: recordedAt,
    );
    final before = _capture();
    _weights[row.id] = row;
    return _commit(before, row);
  }

  @override
  List<Consultation> consultationsForPet(String petId) {
    final clinicId = _clinicId;
    if (clinicId == null) return const [];
    return _consultations.values
        .where((row) => row.clinicId == clinicId && row.petId == petId)
        .toList();
  }

  @override
  Consultation? consultationById(String id) {
    final row = _consultations[id];
    if (row == null || row.clinicId != _clinicId) return null;
    return row;
  }

  @override
  LocalWrite<Consultation> saveDraft(Consultation draft) {
    final current = _session;
    final clinicId = _clinicId;
    if (current == null || clinicId == null) {
      return const LocalWrite.rejected('not_found');
    }
    if (petById(draft.petId) == null) {
      return const LocalWrite.rejected('not_found');
    }
    final existing = draft.id.isEmpty ? null : _consultations[draft.id];
    if (existing != null && existing.clinicId != clinicId) {
      return const LocalWrite.rejected('wrong_clinic');
    }
    final block = ConsultationRules.editBlock(
      status: existing?.status ?? ConsultationStatus.draft,
      role: current.role,
      previousAssessment: existing?.assessment ?? '',
      nextAssessment: draft.assessment,
    );
    if (block != null) return LocalWrite.rejected(block);
    if (ConsultationRules.photosBlockSave(draft.photos)) {
      return const LocalWrite.rejected('required');
    }
    final stored = Consultation(
      id: existing?.id ?? (draft.id.isEmpty ? _nextId('con') : draft.id),
      clinicId: clinicId,
      petId: draft.petId,
      authorUserId:
          existing?.authorUserId ??
          (draft.authorUserId.isEmpty ? current.userId : draft.authorUserId),
      kind: draft.kind,
      status: ConsultationStatus.draft,
      subjective: draft.subjective,
      objective: draft.objective,
      assessment: draft.assessment,
      plan: draft.plan,
      photos: draft.photos,
      vitals: draft.vitals,
      signedByUserId: null,
      signedAt: null,
      openedAt: existing?.openedAt ?? DateTime.now(),
      addenda: existing?.addenda ?? draft.addenda,
    );
    final before = _capture();
    _consultations[stored.id] = stored;
    return _commit(before, stored);
  }

  @override
  LocalWrite<Consultation> signConsultation(String id, {required DateTime at}) {
    final current = _session;
    if (current == null) return const LocalWrite.rejected('not_found');
    final existing = consultationById(id);
    if (existing == null) return const LocalWrite.rejected('not_found');
    final block = ConsultationRules.signBlock(
      status: existing.status,
      role: current.role,
    );
    if (block != null) return LocalWrite.rejected(block);
    final signed = existing.copyWith(
      status: ConsultationStatus.closedSigned,
      signedByUserId: current.userId,
      signedAt: at,
    );
    final before = _capture();
    _consultations[id] = signed;
    return _commit(before, signed);
  }

  @override
  LocalWrite<Consultation> addAddendum({
    required String consultationId,
    required String text,
    required DateTime at,
    String reason = '',
  }) {
    final current = _session;
    if (current == null) return const LocalWrite.rejected('not_found');
    final existing = consultationById(consultationId);
    if (existing == null) return const LocalWrite.rejected('not_found');
    final block = ConsultationRules.addendumBlock(
      status: existing.status,
      role: current.role,
      text: text,
    );
    if (block != null) return LocalWrite.rejected(block);
    final addendum = Addendum(
      id: _nextId('add'),
      clinicId: existing.clinicId,
      consultationId: existing.id,
      reason: reason.trim(),
      text: text.trim(),
      signedByUserId: current.userId,
      signedAt: at,
    );
    final stored = existing.copyWith(addenda: [...existing.addenda, addendum]);
    final before = _capture();
    _consultations[stored.id] = stored;
    return _commit(before, stored);
  }

  @override
  PrescriptionItem? prescriptionFor(String consultationId) {
    final clinicId = _clinicId;
    if (clinicId == null) return null;
    for (final item in _prescriptions.values) {
      if (item.consultationId == consultationId && item.clinicId == clinicId) {
        return item;
      }
    }
    return null;
  }

  @override
  LocalWrite<PrescriptionItem> savePrescription(PrescriptionItem draft) {
    final current = _session;
    final clinicId = _clinicId;
    if (current == null || clinicId == null) {
      return const LocalWrite.rejected('not_found');
    }
    if (consultationById(draft.consultationId) == null) {
      return const LocalWrite.rejected('not_found');
    }
    final decision = PrescriptionRules.evaluate(
      role: current.role,
      veterinarianConfirmed: draft.veterinarianConfirmed,
      license: draft.prescriberLicense,
      mgPerKg: draft.mgPerKg,
      weightKg: draft.weightKg,
      drugName: draft.drugName,
    );
    if (decision.blockCode == 'role_cannot_prescribe' ||
        decision.blockCode == 'required') {
      return LocalWrite.rejected(decision.blockCode!);
    }
    final existing = prescriptionFor(draft.consultationId);
    final stored = PrescriptionItem(
      id: existing?.id ?? (draft.id.isEmpty ? _nextId('rx') : draft.id),
      clinicId: clinicId,
      consultationId: draft.consultationId,
      drugName: draft.drugName.trim(),
      mgPerKg: draft.mgPerKg,
      weightKg: draft.weightKg,
      veterinarianConfirmed: draft.veterinarianConfirmed,
      prescriberLicense: draft.prescriberLicense?.trim(),
      issued: decision.issued,
      administrationRoute: draft.administrationRoute.trim(),
      frequency: draft.frequency.trim(),
    );
    final before = _capture();
    _prescriptions[stored.id] = stored;
    if (!decision.issued) {
      return _commit(before, stored, blockCode: decision.blockCode!);
    }
    return _commit(before, stored);
  }

  @override
  DentalChart? dentalChartFor(String consultationId) {
    final clinicId = _clinicId;
    if (clinicId == null) return null;
    for (final chart in _charts.values) {
      if (chart.consultationId == consultationId &&
          chart.clinicId == clinicId) {
        return chart;
      }
    }
    return null;
  }

  DentalChart _blankChart(Consultation consultation, Species species) {
    return DentalChart(
      id: _nextId('dnt'),
      clinicId: consultation.clinicId,
      consultationId: consultation.id,
      petId: consultation.petId,
      species: species,
      findings: const [],
      procedures: const [],
    );
  }

  LocalWrite<DentalChart>? _dentalGate(String consultationId) {
    final current = _session;
    if (current == null) return const LocalWrite.rejected('not_found');
    if (!RoleAccess.canSetAssessment(current.role)) {
      return const LocalWrite.rejected('role_cannot_assess');
    }
    final consultation = consultationById(consultationId);
    if (consultation == null) return const LocalWrite.rejected('not_found');
    if (consultation.kind != ConsultationKind.dentistry) {
      return const LocalWrite.rejected('not_dentistry_consultation');
    }
    return null;
  }

  @override
  LocalWrite<DentalChart> saveToothFinding({
    required String consultationId,
    required int triadan,
    required ToothFindingKind kind,
    String? note,
  }) {
    final blocked = _dentalGate(consultationId);
    if (blocked != null) return blocked;
    final consultation = consultationById(consultationId)!;
    final pet = petById(consultation.petId)!;
    final formulaBlock = DentalFormula.findingBlock(pet.species, triadan);
    if (formulaBlock != null) return LocalWrite.rejected(formulaBlock);
    final current =
        dentalChartFor(consultationId) ??
        _blankChart(consultation, pet.species);
    final stored = current.copyWith(
      findings: [
        ...current.findings,
        ToothFinding(triadan: triadan, kind: kind, note: note),
      ],
    );
    final before = _capture();
    _charts[stored.id] = stored;
    return _commit(before, stored);
  }

  @override
  LocalWrite<DentalChart> saveDentalProcedure({
    required String consultationId,
    required DentalProcedureKind kind,
    int? toothTriadan,
  }) {
    final blocked = _dentalGate(consultationId);
    if (blocked != null) return blocked;
    final consultation = consultationById(consultationId)!;
    final pet = petById(consultation.petId)!;
    final formulaBlock = DentalFormula.procedureBlock(
      pet.species,
      kind,
      toothTriadan,
    );
    if (formulaBlock != null) return LocalWrite.rejected(formulaBlock);
    final current =
        dentalChartFor(consultationId) ??
        _blankChart(consultation, pet.species);
    final stored = current.copyWith(
      procedures: [
        ...current.procedures,
        DentalProcedure(
          id: _nextId('prc'),
          consultationId: consultationId,
          kind: kind,
          toothTriadan: toothTriadan,
        ),
      ],
    );
    final before = _capture();
    _charts[stored.id] = stored;
    return _commit(before, stored);
  }

  bool _isClinicVeterinarian(String userId) {
    final clinicId = _clinicId;
    final account = _staff[userId];
    if (clinicId == null || account == null || !account.active) return false;
    for (final membership in account.memberships) {
      if (membership.clinicId == clinicId &&
          membership.role == Role.veterinarian) {
        return true;
      }
    }
    return false;
  }

  @override
  List<StaffAccount> veterinarians() {
    final clinicId = _clinicId;
    if (clinicId == null) return const [];
    return _staff.values.where((account) {
      if (!account.active) return false;
      return account.memberships.any(
        (membership) =>
            membership.clinicId == clinicId &&
            membership.role == Role.veterinarian,
      );
    }).toList();
  }

  bool _sameDay(DateTime left, DateTime right) {
    final a = left.toLocal();
    final b = right.toLocal();
    return a.year == b.year && a.month == b.month && a.day == b.day;
  }

  @override
  List<Appointment> appointmentsOn(DateTime day) {
    final clinicId = _clinicId;
    if (clinicId == null) return const [];
    final rows = _appointments.values
        .where((row) => row.clinicId == clinicId && _sameDay(row.startsAt, day))
        .toList();
    rows.sort((a, b) => a.startsAt.compareTo(b.startsAt));
    return rows;
  }

  @override
  List<Appointment> appointmentsForPet(String petId) {
    final clinicId = _clinicId;
    if (clinicId == null) return const [];
    final rows = _appointments.values
        .where((row) => row.clinicId == clinicId && row.petId == petId)
        .toList();
    rows.sort((a, b) => a.startsAt.compareTo(b.startsAt));
    return rows;
  }

  @override
  Appointment? appointmentById(String id) {
    final row = _appointments[id];
    if (row == null || row.clinicId != _clinicId) return null;
    return row;
  }

  @override
  LocalWrite<Appointment> saveAppointment(Appointment draft) {
    final current = _session;
    final clinicId = _clinicId;
    if (current == null || clinicId == null) {
      return const LocalWrite.rejected('not_found');
    }
    final roleBlock = AppointmentRules.scheduleRoleBlock(current.role);
    if (roleBlock != null) return LocalWrite.rejected(roleBlock);
    if (petById(draft.petId) == null) {
      return const LocalWrite.rejected('not_found');
    }
    if (draft.reason.trim().isEmpty || draft.durationMinutes <= 0) {
      return const LocalWrite.rejected('required');
    }
    if (!_isClinicVeterinarian(draft.veterinarianUserId)) {
      return const LocalWrite.rejected('not_veterinarian');
    }
    final existing = draft.id.isEmpty ? null : _appointments[draft.id];
    if (draft.id.isNotEmpty &&
        (existing == null || existing.clinicId != clinicId)) {
      return const LocalWrite.rejected('not_found');
    }
    if (existing != null) {
      final block = AppointmentRules.rescheduleBlock(existing.status);
      if (block != null) return LocalWrite.rejected(block);
    }
    final stored = Appointment(
      id: existing?.id ?? (draft.id.isEmpty ? _nextId('apt') : draft.id),
      clinicId: clinicId,
      petId: existing?.petId ?? draft.petId,
      veterinarianUserId: draft.veterinarianUserId,
      startsAt: draft.startsAt,
      durationMinutes: draft.durationMinutes,
      reason: draft.reason.trim(),
      status: existing?.status ?? AppointmentStatus.scheduled,
    );
    final before = _capture();
    _appointments[stored.id] = stored;
    return _commit(before, stored);
  }

  @override
  LocalWrite<Appointment> changeAppointmentStatus(
    String id,
    AppointmentStatus status,
  ) {
    final current = _session;
    if (current == null) return const LocalWrite.rejected('not_found');
    final existing = appointmentById(id);
    if (existing == null) return const LocalWrite.rejected('not_found');
    if (status == AppointmentStatus.cancelled) {
      final roleBlock = AppointmentRules.cancelRoleBlock(current.role);
      if (roleBlock != null) return LocalWrite.rejected(roleBlock);
    }
    final block = AppointmentRules.transitionBlock(existing.status, status);
    if (block != null) return LocalWrite.rejected(block);
    final stored = existing.copyWith(status: status);
    final before = _capture();
    _appointments[stored.id] = stored;
    return _commit(before, stored);
  }

  @override
  List<Vaccination> vaccinationsForPet(String petId) {
    final clinicId = _clinicId;
    if (clinicId == null) return const [];
    final rows = _vaccinations.values
        .where((row) => row.clinicId == clinicId && row.petId == petId)
        .toList();
    rows.sort((a, b) {
      final left = a.appliedAt ?? DateTime.fromMillisecondsSinceEpoch(0);
      final right = b.appliedAt ?? DateTime.fromMillisecondsSinceEpoch(0);
      return right.compareTo(left);
    });
    return rows;
  }

  @override
  LocalWrite<Vaccination> saveVaccination(Vaccination draft) {
    final current = _session;
    final clinicId = _clinicId;
    if (current == null || clinicId == null) {
      return const LocalWrite.rejected('not_found');
    }
    final block = PreventionRules.recordBlock(
      role: current.role,
      productName: draft.productName,
      appliedAt: draft.appliedAt,
    );
    if (block != null) return LocalWrite.rejected(block);
    if (petById(draft.petId) == null) {
      return const LocalWrite.rejected('not_found');
    }
    if (!_isClinicVeterinarian(draft.veterinarianId)) {
      return const LocalWrite.rejected('not_veterinarian');
    }
    final stored = Vaccination(
      id: draft.id.isEmpty ? _nextId('vax') : draft.id,
      clinicId: clinicId,
      petId: draft.petId,
      productName: draft.productName.trim(),
      manufacturer: draft.manufacturer.trim(),
      batchNumber: draft.batchNumber.trim(),
      appliedAt: draft.appliedAt,
      nextDueAt: PreventionRules.writtenDueDate(draft.nextDueAt),
      veterinarianId: draft.veterinarianId,
      notes: draft.notes.trim(),
    );
    final before = _capture();
    _vaccinations[stored.id] = stored;
    return _commit(before, stored);
  }

  @override
  List<Deworming> dewormingsForPet(String petId) {
    final clinicId = _clinicId;
    if (clinicId == null) return const [];
    final rows = _dewormings.values
        .where((row) => row.clinicId == clinicId && row.petId == petId)
        .toList();
    rows.sort((a, b) {
      final left = a.appliedAt ?? DateTime.fromMillisecondsSinceEpoch(0);
      final right = b.appliedAt ?? DateTime.fromMillisecondsSinceEpoch(0);
      return right.compareTo(left);
    });
    return rows;
  }

  @override
  LocalWrite<Deworming> saveDeworming(Deworming draft) {
    final current = _session;
    final clinicId = _clinicId;
    if (current == null || clinicId == null) {
      return const LocalWrite.rejected('not_found');
    }
    final block = PreventionRules.recordBlock(
      role: current.role,
      productName: draft.productName,
      appliedAt: draft.appliedAt,
    );
    if (block != null) return LocalWrite.rejected(block);
    if (petById(draft.petId) == null) {
      return const LocalWrite.rejected('not_found');
    }
    if (!_isClinicVeterinarian(draft.veterinarianId)) {
      return const LocalWrite.rejected('not_veterinarian');
    }
    if (draft.weightAtApplication != null && draft.weightAtApplication! <= 0) {
      return const LocalWrite.rejected('required');
    }
    final stored = Deworming(
      id: draft.id.isEmpty ? _nextId('dew') : draft.id,
      clinicId: clinicId,
      petId: draft.petId,
      productName: draft.productName.trim(),
      activeIngredient: draft.activeIngredient.trim(),
      weightAtApplication: draft.weightAtApplication,
      dose: draft.dose.trim(),
      route: draft.route.trim(),
      appliedAt: draft.appliedAt,
      nextDueAt: PreventionRules.writtenDueDate(draft.nextDueAt),
      veterinarianId: draft.veterinarianId,
      notes: draft.notes.trim(),
    );
    final before = _capture();
    _dewormings[stored.id] = stored;
    return _commit(before, stored);
  }

  @override
  List<Consultation> listConsultations() {
    final clinicId = _clinicId;
    if (clinicId == null) return const [];
    final rows = _consultations.values
        .where((row) => row.clinicId == clinicId)
        .toList();
    rows.sort((a, b) {
      final left = a.openedAt ?? DateTime.fromMillisecondsSinceEpoch(0);
      final right = b.openedAt ?? DateTime.fromMillisecondsSinceEpoch(0);
      return right.compareTo(left);
    });
    return rows;
  }

  @override
  String displayNameFor(String userId) => _staff[userId]?.displayName ?? userId;

  bool get _seesInventory {
    final role = _session?.role;
    if (role == null) return false;
    return InventoryRules.canView(role);
  }

  @override
  List<InventoryItem> listItems() {
    final clinicId = _clinicId;
    if (clinicId == null || !_seesInventory) return const [];
    final rows = _items.values
        .where((item) => item.clinicId == clinicId)
        .toList();
    rows.sort((a, b) => a.name.toLowerCase().compareTo(b.name.toLowerCase()));
    return rows;
  }

  @override
  InventoryItem? itemById(String id) {
    if (!_seesInventory) return null;
    final clinicId = _clinicId;
    final item = _items[id];
    if (item == null || clinicId == null || item.clinicId != clinicId) {
      return null;
    }
    return item;
  }

  @override
  LocalWrite<InventoryItem> saveItem({
    required String name,
    required String unit,
    required int minStock,
    required int unitCost,
  }) {
    final current = _session;
    final clinicId = _clinicId;
    if (current == null || clinicId == null) {
      return const LocalWrite.rejected('not_found');
    }
    final block = InventoryRules.itemBlock(
      role: current.role,
      name: name,
      unit: unit,
      minStock: minStock,
      unitCost: unitCost,
    );
    if (block != null) return LocalWrite.rejected(block);
    final stored = InventoryItem(
      id: _nextId('item'),
      clinicId: clinicId,
      name: name.trim(),
      unit: unit.trim(),
      minStock: minStock,
      unitCost: unitCost,
    );
    final before = _capture();
    _items[stored.id] = stored;
    return _commit(before, stored);
  }

  int _stock(String itemId, String clinicId) {
    return InventoryStock.onHand(
      _movements.values.where(
        (movement) =>
            movement.clinicId == clinicId && movement.itemId == itemId,
      ),
    );
  }

  @override
  int stockOf(String itemId) {
    final clinicId = _clinicId;
    if (clinicId == null || !_seesInventory) return 0;
    return _stock(itemId, clinicId);
  }

  @override
  List<InventoryMovement> movementsFor(String itemId) {
    final clinicId = _clinicId;
    if (clinicId == null || !_seesInventory) return const [];
    final rows = _movements.values
        .where(
          (movement) =>
              movement.clinicId == clinicId && movement.itemId == itemId,
        )
        .toList();
    rows.sort((a, b) => b.at.compareTo(a.at));
    return rows;
  }

  @override
  LocalWrite<InventoryMovement> recordMovement({
    required String itemId,
    required MovementKind kind,
    required int quantity,
    int? adjustmentDelta,
    required String reason,
    required DateTime at,
    String? consultationId,
  }) {
    final current = _session;
    final clinicId = _clinicId;
    if (current == null || clinicId == null) {
      return const LocalWrite.rejected('not_found');
    }
    if (!InventoryRules.canView(current.role)) {
      return const LocalWrite.rejected('role_cannot_view_inventory');
    }
    if (!InventoryRules.canRecordMovement(current.role, kind)) {
      return const LocalWrite.rejected('role_cannot_move_stock');
    }
    final item = _items[itemId];
    if (item == null || item.clinicId != clinicId) {
      return const LocalWrite.rejected('not_found');
    }
    final delta = InventoryRules.signedDelta(
      kind: kind,
      quantity: quantity,
      adjustmentDelta: adjustmentDelta,
    );
    if (delta == null) {
      return LocalWrite.rejected(
        kind == MovementKind.adjustment
            ? 'adjustment_zero'
            : 'quantity_required',
      );
    }
    final linked = consultationId?.trim() ?? '';
    final consultation = linked.isEmpty ? null : consultationById(linked);
    final block = InventoryRules.movementBlock(
      role: current.role,
      kind: kind,
      quantity: delta.abs(),
      quantityDelta: delta,
      stockBefore: _stock(item.id, clinicId),
      reason: reason,
      consultationId: linked,
      consultationExists: consultation != null,
    );
    if (block != null) return LocalWrite.rejected(block);
    final stored = InventoryMovement(
      id: _nextId('mov'),
      clinicId: clinicId,
      itemId: item.id,
      kind: kind,
      quantity: delta.abs(),
      quantityDelta: delta,
      reason: reason.trim(),
      actorUserId: current.userId,
      at: at,
      consultationId: kind == MovementKind.clinicalUse
          ? consultation!.id
          : null,
    );
    final before = _capture();
    _movements[stored.id] = stored;
    return _commit(before, stored);
  }

  @override
  LocalWrite<InventoryMovement> deleteMovement(String id) {
    return LocalWrite.rejected(InventoryRules.deleteBlock());
  }

  @override
  List<StaffAccount> listStaff() {
    final clinicId = _clinicId;
    if (clinicId == null) return const [];
    final rows = _staff.values.where((account) {
      return account.memberships.any(
        (membership) => membership.clinicId == clinicId,
      );
    }).toList();
    rows.sort(
      (a, b) =>
          a.displayName.toLowerCase().compareTo(b.displayName.toLowerCase()),
    );
    return rows;
  }

  bool _loginTaken(String loginName) {
    final key = loginName.trim().toLowerCase();
    if (key.isEmpty) return false;
    for (final account in _staff.values) {
      if (account.loginLabel.trim().toLowerCase() == key) return true;
    }
    return false;
  }

  int _activeAdminCount(String clinicId) {
    var count = 0;
    for (final account in _staff.values) {
      if (!account.active) continue;
      final isAdmin = account.memberships.any(
        (membership) =>
            membership.clinicId == clinicId &&
            membership.role == Role.clinicAdmin,
      );
      if (isAdmin) count++;
    }
    return count;
  }

  bool _isClinicAdmin(StaffAccount account, String clinicId) {
    return account.memberships.any(
      (membership) =>
          membership.clinicId == clinicId &&
          membership.role == Role.clinicAdmin,
    );
  }

  @override
  LocalWrite<Clinic> updateClinicProfile(ClinicProfile profile) {
    final current = _session;
    final clinicId = _clinicId;
    if (current == null || clinicId == null) {
      return const LocalWrite.rejected('not_found');
    }
    final block = ClinicProfileRules.saveBlock(
      role: current.role,
      name: profile.name,
    );
    if (block != null) return LocalWrite.rejected(block);
    final existing = _clinics[clinicId];
    if (existing == null) return const LocalWrite.rejected('not_found');
    final stored = Clinic(
      id: existing.id,
      name: profile.name.trim(),
      phone: profile.phone.trim(),
      address: profile.address.trim(),
    );
    final before = _capture();
    _clinics[stored.id] = stored;
    return _commit(before, stored);
  }

  @override
  LocalWrite<StaffAccount> createStaff({
    required String fullName,
    required String loginName,
    required String password,
    required Role role,
  }) {
    final current = _session;
    final clinicId = _clinicId;
    if (current == null || clinicId == null) {
      return const LocalWrite.rejected('not_found');
    }
    final block = StaffRules.createBlock(
      role: current.role,
      fullName: fullName,
      loginName: loginName,
      password: password,
      loginTaken: _loginTaken(loginName),
    );
    if (block != null) return LocalWrite.rejected(block);
    final before = _capture();
    final id = _nextId('user');
    final name = loginName.trim();
    final stored = StaffAccount(
      id: id,
      displayName: fullName.trim(),
      email: name,
      loginName: name,
      localPassword: password.trim(),
      active: true,
      memberships: [
        Membership(
          id: _nextId('mem'),
          userId: id,
          clinicId: clinicId,
          role: role,
        ),
      ],
    );
    _staff[stored.id] = stored;
    return _commit(before, stored);
  }

  @override
  LocalWrite<StaffAccount> deactivateStaff(String userId) {
    final current = _session;
    final clinicId = _clinicId;
    if (current == null || clinicId == null) {
      return const LocalWrite.rejected('not_found');
    }
    final target = _staff[userId];
    if (target == null ||
        !target.memberships.any(
          (membership) => membership.clinicId == clinicId,
        )) {
      return const LocalWrite.rejected('not_found');
    }
    final block = StaffRules.deactivateBlock(
      role: current.role,
      actorUserId: current.userId,
      targetUserId: target.id,
      targetActive: target.active,
      targetIsClinicAdmin: _isClinicAdmin(target, clinicId),
      activeAdminCount: _activeAdminCount(clinicId),
    );
    if (block != null) return LocalWrite.rejected(block);
    final stored = target.copyWith(active: false);
    final before = _capture();
    _staff[stored.id] = stored;
    return _commit(before, stored);
  }
}
