import 'dart:convert';

import '../../appointments/domain/appointment.dart';
import '../../auth/domain/role.dart';
import '../../clinical_records/domain/consultation.dart';
import '../../dentistry/domain/dental_chart.dart';
import '../../inventory/domain/inventory.dart';
import '../../owners_pets/domain/records.dart';
import '../../prescriptions/domain/prescription.dart';
import '../../prevention/domain/prevention.dart';
import '../domain/clinic.dart';
import 'memory_snapshot.dart';

class SnapshotCodec {
  const SnapshotCodec._();

  static String encode(MemorySnapshot snapshot) {
    return jsonEncode({
      'version': 1,
      'nextSeq': snapshot.nextSeq,
      'clinics': snapshot.clinics.map(_clinicOut).toList(),
      'staff': snapshot.staff.map(_staffOut).toList(),
      'owners': snapshot.owners.map(_ownerOut).toList(),
      'pets': snapshot.pets.map(_petOut).toList(),
      'weights': snapshot.weights.map(_weightOut).toList(),
      'consultations': snapshot.consultations.map(_consultationOut).toList(),
      'prescriptions': snapshot.prescriptions.map(_prescriptionOut).toList(),
      'charts': snapshot.charts.map(_chartOut).toList(),
      'appointments': snapshot.appointments.map(_appointmentOut).toList(),
      'vaccinations': snapshot.vaccinations.map(_vaccinationOut).toList(),
      'dewormings': snapshot.dewormings.map(_dewormingOut).toList(),
      'items': snapshot.items.map(_itemOut).toList(),
      'movements': snapshot.movements.map(_movementOut).toList(),
    });
  }

  static MemorySnapshot decode(String raw) {
    final decoded = jsonDecode(raw);
    if (decoded is! Map) throw const FormatException('snapshot');
    final json = decoded.cast<String, dynamic>();
    return MemorySnapshot(
      nextSeq: _int(json['nextSeq']) ?? 100,
      clinics: _rows(json['clinics']).map(_clinicIn).toList(),
      staff: _rows(json['staff']).map(_staffIn).toList(),
      owners: _rows(json['owners']).map(_ownerIn).toList(),
      pets: _rows(json['pets']).map(_petIn).toList(),
      weights: _rows(json['weights']).map(_weightIn).toList(),
      consultations: _rows(json['consultations']).map(_consultationIn).toList(),
      prescriptions: _rows(json['prescriptions']).map(_prescriptionIn).toList(),
      charts: _rows(json['charts']).map(_chartIn).toList(),
      appointments: _rows(json['appointments']).map(_appointmentIn).toList(),
      vaccinations: _rows(json['vaccinations']).map(_vaccinationIn).toList(),
      dewormings: _rows(json['dewormings']).map(_dewormingIn).toList(),
      items: _rows(json['items']).map(_itemIn).toList(),
      movements: _rows(json['movements']).map(_movementIn).toList(),
    );
  }
}

List<Map<String, dynamic>> _rows(Object? raw) {
  if (raw == null) return const [];
  if (raw is! List) throw const FormatException('list');
  return [for (final row in raw) (row as Map).cast<String, dynamic>()];
}

String _req(Map<String, dynamic> json, String key) {
  final value = json[key];
  if (value is! String) throw FormatException(key);
  return value;
}

String _opt(Map<String, dynamic> json, String key) {
  final value = json[key];
  if (value == null) return '';
  if (value is! String) throw FormatException(key);
  return value;
}

String? _nul(Map<String, dynamic> json, String key) {
  final value = json[key];
  if (value == null) return null;
  if (value is! String) throw FormatException(key);
  return value;
}

int _reqInt(Map<String, dynamic> json, String key) {
  final value = _int(json[key]);
  if (value == null) throw FormatException(key);
  return value;
}

int? _int(Object? value) {
  if (value == null) return null;
  if (value is! num) throw const FormatException('int');
  return value.toInt();
}

double _reqDouble(Map<String, dynamic> json, String key) {
  final value = json[key];
  if (value is! num) throw FormatException(key);
  return value.toDouble();
}

double? _double(Object? value) {
  if (value == null) return null;
  if (value is! num) throw const FormatException('double');
  return value.toDouble();
}

bool _flag(Map<String, dynamic> json, String key, {bool fallback = false}) {
  final value = json[key];
  if (value == null) return fallback;
  if (value is! bool) throw FormatException(key);
  return value;
}

String? _timeOut(DateTime? value) => value?.toUtc().toIso8601String();

DateTime? _timeIn(Object? value) {
  if (value == null) return null;
  if (value is! String) throw const FormatException('time');
  return DateTime.parse(value);
}

DateTime _timeReq(Map<String, dynamic> json, String key) {
  final value = _timeIn(json[key]);
  if (value == null) throw FormatException(key);
  return value;
}

T _enumByName<T extends Enum>(List<T> values, String name) {
  for (final value in values) {
    if (value.name == name) return value;
  }
  throw FormatException(name);
}

Map<String, Object?> _clinicOut(Clinic clinic) => {
  'id': clinic.id,
  'name': clinic.name,
  'phone': clinic.phone,
  'address': clinic.address,
};

Clinic _clinicIn(Map<String, dynamic> json) => Clinic(
  id: _req(json, 'id'),
  name: _req(json, 'name'),
  phone: _opt(json, 'phone'),
  address: _opt(json, 'address'),
);

Map<String, Object?> _membershipOut(Membership membership) => {
  'id': membership.id,
  'userId': membership.userId,
  'clinicId': membership.clinicId,
  'role': membership.role.name,
};

Membership _membershipIn(Map<String, dynamic> json) => Membership(
  id: _req(json, 'id'),
  userId: _req(json, 'userId'),
  clinicId: _req(json, 'clinicId'),
  role: _enumByName(Role.values, _req(json, 'role')),
);

Map<String, Object?> _staffOut(StaffAccount account) => {
  'id': account.id,
  'displayName': account.displayName,
  'email': account.email,
  'loginName': account.loginName,
  'localPassword': account.localPassword,
  'licenseNumber': account.licenseNumber,
  'active': account.active,
  'memberships': account.memberships.map(_membershipOut).toList(),
};

StaffAccount _staffIn(Map<String, dynamic> json) => StaffAccount(
  id: _req(json, 'id'),
  displayName: _req(json, 'displayName'),
  email: _req(json, 'email'),
  loginName: _opt(json, 'loginName'),
  localPassword: _req(json, 'localPassword'),
  licenseNumber: _nul(json, 'licenseNumber'),
  active: _flag(json, 'active', fallback: true),
  memberships: _rows(json['memberships']).map(_membershipIn).toList(),
);

Map<String, Object?> _ownerOut(Owner owner) => {
  'id': owner.id,
  'clinicId': owner.clinicId,
  'name': owner.name,
  'phone': owner.phone,
};

Owner _ownerIn(Map<String, dynamic> json) => Owner(
  id: _req(json, 'id'),
  clinicId: _req(json, 'clinicId'),
  name: _req(json, 'name'),
  phone: _opt(json, 'phone'),
);

Map<String, Object?> _petOut(Pet pet) => {
  'id': pet.id,
  'clinicId': pet.clinicId,
  'ownerId': pet.ownerId,
  'name': pet.name,
  'species': pet.species.name,
  'sex': pet.sex.name,
  'status': pet.status.name,
  'allergies': [
    for (final allergy in pet.allergies)
      {'id': allergy.id, 'substance': allergy.substance},
  ],
  'chronicConditions': pet.chronicConditions,
};

Pet _petIn(Map<String, dynamic> json) => Pet(
  id: _req(json, 'id'),
  clinicId: _req(json, 'clinicId'),
  ownerId: _req(json, 'ownerId'),
  name: _req(json, 'name'),
  species: _enumByName(Species.values, _req(json, 'species')),
  sex: _enumByName(
    PetSex.values,
    _opt(json, 'sex').isEmpty ? 'unknown' : _opt(json, 'sex'),
  ),
  status: _enumByName(PetStatus.values, _req(json, 'status')),
  allergies: [
    for (final row in _rows(json['allergies']))
      AllergyAlert(id: _req(row, 'id'), substance: _req(row, 'substance')),
  ],
  chronicConditions: [
    for (final row in (json['chronicConditions'] as List? ?? const []))
      row as String,
  ],
);

Map<String, Object?> _weightOut(WeightRecord row) => {
  'id': row.id,
  'clinicId': row.clinicId,
  'petId': row.petId,
  'kilograms': row.kilograms,
  'recordedAt': _timeOut(row.recordedAt),
};

WeightRecord _weightIn(Map<String, dynamic> json) => WeightRecord(
  id: _req(json, 'id'),
  clinicId: _req(json, 'clinicId'),
  petId: _req(json, 'petId'),
  kilograms: _reqDouble(json, 'kilograms'),
  recordedAt: _timeReq(json, 'recordedAt'),
);

Map<String, Object?> _photoOut(ClinicalPhoto photo) => {
  'angle': photo.angle.name,
  'fileRef': photo.fileRef,
  'skipReason': photo.skipReason,
};

ClinicalPhoto _photoIn(Map<String, dynamic> json) => ClinicalPhoto(
  angle: _enumByName(PhotoAngle.values, _req(json, 'angle')),
  fileRef: _nul(json, 'fileRef'),
  skipReason: _nul(json, 'skipReason'),
);

Map<String, Object?> _vitalsOut(VitalSigns signs) => {
  'temperatureC': signs.temperatureC,
  'heartRateBpm': signs.heartRateBpm,
  'respiratoryRate': signs.respiratoryRate,
};

VitalSigns _vitalsIn(Object? raw) {
  if (raw is! Map) return const VitalSigns();
  final json = raw.cast<String, dynamic>();
  return VitalSigns(
    temperatureC: _double(json['temperatureC']),
    heartRateBpm: _int(json['heartRateBpm']),
    respiratoryRate: _int(json['respiratoryRate']),
  );
}

Map<String, Object?> _addendumOut(Addendum addendum) => {
  'id': addendum.id,
  'clinicId': addendum.clinicId,
  'consultationId': addendum.consultationId,
  'reason': addendum.reason,
  'text': addendum.text,
  'signedByUserId': addendum.signedByUserId,
  'signedAt': _timeOut(addendum.signedAt),
};

Addendum _addendumIn(Map<String, dynamic> json) => Addendum(
  id: _req(json, 'id'),
  clinicId: _req(json, 'clinicId'),
  consultationId: _req(json, 'consultationId'),
  reason: _opt(json, 'reason'),
  text: _req(json, 'text'),
  signedByUserId: _req(json, 'signedByUserId'),
  signedAt: _timeReq(json, 'signedAt'),
);

Map<String, Object?> _consultationOut(Consultation row) => {
  'id': row.id,
  'clinicId': row.clinicId,
  'petId': row.petId,
  'authorUserId': row.authorUserId,
  'kind': row.kind.name,
  'status': row.status.name,
  'subjective': row.subjective,
  'objective': row.objective,
  'assessment': row.assessment,
  'plan': row.plan,
  'photos': row.photos.map(_photoOut).toList(),
  'vitals': _vitalsOut(row.vitals),
  'signedByUserId': row.signedByUserId,
  'signedAt': _timeOut(row.signedAt),
  'openedAt': _timeOut(row.openedAt),
  'addenda': row.addenda.map(_addendumOut).toList(),
};

Consultation _consultationIn(Map<String, dynamic> json) => Consultation(
  id: _req(json, 'id'),
  clinicId: _req(json, 'clinicId'),
  petId: _req(json, 'petId'),
  authorUserId: _req(json, 'authorUserId'),
  kind: _enumByName(ConsultationKind.values, _req(json, 'kind')),
  status: _enumByName(ConsultationStatus.values, _req(json, 'status')),
  subjective: _opt(json, 'subjective'),
  objective: _opt(json, 'objective'),
  assessment: _opt(json, 'assessment'),
  plan: _opt(json, 'plan'),
  photos: _rows(json['photos']).map(_photoIn).toList(),
  vitals: _vitalsIn(json['vitals']),
  signedByUserId: _nul(json, 'signedByUserId'),
  signedAt: _timeIn(json['signedAt']),
  openedAt: _timeIn(json['openedAt']),
  addenda: _rows(json['addenda']).map(_addendumIn).toList(),
);

Map<String, Object?> _prescriptionOut(PrescriptionItem row) => {
  'id': row.id,
  'clinicId': row.clinicId,
  'consultationId': row.consultationId,
  'drugName': row.drugName,
  'mgPerKg': row.mgPerKg,
  'weightKg': row.weightKg,
  'veterinarianConfirmed': row.veterinarianConfirmed,
  'prescriberLicense': row.prescriberLicense,
  'issued': row.issued,
  'administrationRoute': row.administrationRoute,
  'frequency': row.frequency,
};

PrescriptionItem _prescriptionIn(Map<String, dynamic> json) => PrescriptionItem(
  id: _req(json, 'id'),
  clinicId: _req(json, 'clinicId'),
  consultationId: _req(json, 'consultationId'),
  drugName: _req(json, 'drugName'),
  mgPerKg: _reqDouble(json, 'mgPerKg'),
  weightKg: _reqDouble(json, 'weightKg'),
  veterinarianConfirmed: _flag(json, 'veterinarianConfirmed'),
  prescriberLicense: _nul(json, 'prescriberLicense'),
  issued: _flag(json, 'issued'),
  administrationRoute: _opt(json, 'administrationRoute'),
  frequency: _opt(json, 'frequency'),
);

Map<String, Object?> _chartOut(DentalChart chart) => {
  'id': chart.id,
  'clinicId': chart.clinicId,
  'consultationId': chart.consultationId,
  'petId': chart.petId,
  'species': chart.species.name,
  'findings': [
    for (final finding in chart.findings)
      {
        'triadan': finding.triadan,
        'kind': finding.kind.name,
        'note': finding.note,
      },
  ],
  'procedures': [
    for (final procedure in chart.procedures)
      {
        'id': procedure.id,
        'consultationId': procedure.consultationId,
        'kind': procedure.kind.name,
        'toothTriadan': procedure.toothTriadan,
      },
  ],
};

DentalChart _chartIn(Map<String, dynamic> json) => DentalChart(
  id: _req(json, 'id'),
  clinicId: _req(json, 'clinicId'),
  consultationId: _req(json, 'consultationId'),
  petId: _req(json, 'petId'),
  species: _enumByName(Species.values, _req(json, 'species')),
  findings: [
    for (final row in _rows(json['findings']))
      ToothFinding(
        triadan: _reqInt(row, 'triadan'),
        kind: _enumByName(ToothFindingKind.values, _req(row, 'kind')),
        note: _nul(row, 'note'),
      ),
  ],
  procedures: [
    for (final row in _rows(json['procedures']))
      DentalProcedure(
        id: _req(row, 'id'),
        consultationId: _req(row, 'consultationId'),
        kind: _enumByName(DentalProcedureKind.values, _req(row, 'kind')),
        toothTriadan: _int(row['toothTriadan']),
      ),
  ],
);

Map<String, Object?> _appointmentOut(Appointment row) => {
  'id': row.id,
  'clinicId': row.clinicId,
  'petId': row.petId,
  'veterinarianUserId': row.veterinarianUserId,
  'startsAt': _timeOut(row.startsAt),
  'durationMinutes': row.durationMinutes,
  'reason': row.reason,
  'status': row.status.name,
};

Appointment _appointmentIn(Map<String, dynamic> json) => Appointment(
  id: _req(json, 'id'),
  clinicId: _req(json, 'clinicId'),
  petId: _req(json, 'petId'),
  veterinarianUserId: _req(json, 'veterinarianUserId'),
  startsAt: _timeReq(json, 'startsAt'),
  durationMinutes: _reqInt(json, 'durationMinutes'),
  reason: _req(json, 'reason'),
  status: _enumByName(AppointmentStatus.values, _req(json, 'status')),
);

Map<String, Object?> _vaccinationOut(Vaccination row) => {
  'id': row.id,
  'clinicId': row.clinicId,
  'petId': row.petId,
  'productName': row.productName,
  'manufacturer': row.manufacturer,
  'batchNumber': row.batchNumber,
  'appliedAt': _timeOut(row.appliedAt),
  'nextDueAt': _timeOut(row.nextDueAt),
  'veterinarianId': row.veterinarianId,
  'notes': row.notes,
};

Vaccination _vaccinationIn(Map<String, dynamic> json) => Vaccination(
  id: _req(json, 'id'),
  clinicId: _req(json, 'clinicId'),
  petId: _req(json, 'petId'),
  productName: _req(json, 'productName'),
  manufacturer: _opt(json, 'manufacturer'),
  batchNumber: _opt(json, 'batchNumber'),
  appliedAt: _timeIn(json['appliedAt']),
  nextDueAt: _timeIn(json['nextDueAt']),
  veterinarianId: _req(json, 'veterinarianId'),
  notes: _opt(json, 'notes'),
);

Map<String, Object?> _dewormingOut(Deworming row) => {
  'id': row.id,
  'clinicId': row.clinicId,
  'petId': row.petId,
  'productName': row.productName,
  'activeIngredient': row.activeIngredient,
  'weightAtApplication': row.weightAtApplication,
  'dose': row.dose,
  'route': row.route,
  'appliedAt': _timeOut(row.appliedAt),
  'nextDueAt': _timeOut(row.nextDueAt),
  'veterinarianId': row.veterinarianId,
  'notes': row.notes,
};

Deworming _dewormingIn(Map<String, dynamic> json) => Deworming(
  id: _req(json, 'id'),
  clinicId: _req(json, 'clinicId'),
  petId: _req(json, 'petId'),
  productName: _req(json, 'productName'),
  activeIngredient: _opt(json, 'activeIngredient'),
  weightAtApplication: _double(json['weightAtApplication']),
  dose: _opt(json, 'dose'),
  route: _opt(json, 'route'),
  appliedAt: _timeIn(json['appliedAt']),
  nextDueAt: _timeIn(json['nextDueAt']),
  veterinarianId: _req(json, 'veterinarianId'),
  notes: _opt(json, 'notes'),
);

Map<String, Object?> _itemOut(InventoryItem item) => {
  'id': item.id,
  'clinicId': item.clinicId,
  'name': item.name,
  'unit': item.unit,
  'minStock': item.minStock,
  'unitCost': item.unitCost,
};

InventoryItem _itemIn(Map<String, dynamic> json) => InventoryItem(
  id: _req(json, 'id'),
  clinicId: _req(json, 'clinicId'),
  name: _req(json, 'name'),
  unit: _req(json, 'unit'),
  minStock: _reqInt(json, 'minStock'),
  unitCost: _reqInt(json, 'unitCost'),
);

Map<String, Object?> _movementOut(InventoryMovement row) => {
  'id': row.id,
  'clinicId': row.clinicId,
  'itemId': row.itemId,
  'kind': row.kind.name,
  'quantity': row.quantity,
  'quantityDelta': row.quantityDelta,
  'reason': row.reason,
  'actorUserId': row.actorUserId,
  'at': _timeOut(row.at),
  'consultationId': row.consultationId,
};

InventoryMovement _movementIn(Map<String, dynamic> json) => InventoryMovement(
  id: _req(json, 'id'),
  clinicId: _req(json, 'clinicId'),
  itemId: _req(json, 'itemId'),
  kind: _enumByName(MovementKind.values, _req(json, 'kind')),
  quantity: _reqInt(json, 'quantity'),
  quantityDelta: _reqInt(json, 'quantityDelta'),
  reason: _req(json, 'reason'),
  actorUserId: _req(json, 'actorUserId'),
  at: _timeReq(json, 'at'),
  consultationId: _nul(json, 'consultationId'),
);
