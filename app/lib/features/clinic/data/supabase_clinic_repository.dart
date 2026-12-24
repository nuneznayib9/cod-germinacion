import 'dart:async';
import 'dart:convert';

import 'package:supabase_flutter/supabase_flutter.dart' hide Session;

import '../../appointments/domain/appointment.dart';
import '../../auth/domain/role.dart';
import '../../clinical_records/domain/consultation.dart';
import '../../dentistry/domain/dental_chart.dart';
import '../../inventory/domain/inventory.dart';
import '../../owners_pets/domain/records.dart';
import '../../prescriptions/domain/prescription.dart';
import '../../prevention/domain/prevention.dart';
import '../domain/clinic.dart';
import '../domain/local_write.dart';
import 'in_memory_clinic_repository.dart';
import 'memory_snapshot.dart';
import 'uuid_ids.dart';

class ClinicCloudException implements Exception {
  ClinicCloudException(this.message, {this.code});

  final String message;
  final String? code;
}

/// Reads and writes the clinic in Supabase. A write is confirmed only after
/// the server accepts the row. The service role key never enters this class.
class SupabaseClinicRepository extends InMemoryClinicRepository {
  SupabaseClinicRepository({
    required this._client,
    required this._supabaseUrl,
    required this._anonKey,
  }) : super(MemorySnapshot.empty(), uuidIds: true);

  final SupabaseClient _client;
  final String _supabaseUrl;
  final String _anonKey;
  SupabaseClient? _signupClient;

  @override
  bool get usesClinicCloud => true;

  Future<void> hydrate() async {
    final user = _client.auth.currentUser;
    if (user == null) return;
    try {
      await _open(user.id);
    } catch (_) {
      await _client.auth.signOut();
      super.signOut();
    }
  }

  @override
  Future<LocalWrite<Session>> signInWithPassword({
    required String email,
    required String password,
  }) async {
    try {
      final response = await _client.auth.signInWithPassword(
        email: email.trim(),
        password: password,
      );
      final user = response.user;
      if (user == null) return const LocalWrite.rejected('bad_credentials');
      return await _open(user.id);
    } on AuthException {
      return const LocalWrite.rejected('bad_credentials');
    } catch (error) {
      return LocalWrite.rejected('not_persisted', detail: _explain(error));
    }
  }

  @override
  void signOut() {
    unawaited(_client.auth.signOut());
    super.signOut();
  }

  @override
  Future<LocalWrite<T>> finish<T>(LocalWrite<T> Function() action) async {
    final before = capture();
    final result = action();
    if (!result.confirmed && result.value == null) return result;
    try {
      await _push(before);
      forgetPasswords();
      if (result.confirmed && result.value != null) {
        return LocalWrite.cloud(result.value as T);
      }
      return result;
    } on ClinicCloudException catch (error) {
      replaceSnapshot(before);
      if (error.code != null) return LocalWrite.rejected(error.code!);
      return LocalWrite.rejected('not_persisted', detail: error.message);
    } catch (error) {
      replaceSnapshot(before);
      return LocalWrite.rejected('not_persisted', detail: _explain(error));
    }
  }

  @override
  void dispose() {
    final signup = _signupClient;
    if (signup != null) unawaited(signup.realtime.disconnect());
    super.dispose();
  }

  Future<LocalWrite<Session>> _open(String userId) async {
    final membershipRows = _rows(
      await _client
          .from('memberships')
          .select()
          .eq('user_id', userId)
          .eq('active', true),
    );
    if (membershipRows.isEmpty) {
      await _client.auth.signOut();
      super.signOut();
      return const LocalWrite.rejected('not_found');
    }
    final clinicId = membershipRows.first['clinic_id'] as String;
    await _load(clinicId);
    StaffAccount? account;
    for (final row in capture().staff) {
      if (row.id == userId) account = row;
    }
    if (account == null || !account.active) {
      await _client.auth.signOut();
      super.signOut();
      return LocalWrite.rejected(account == null ? 'not_found' : 'inactive');
    }
    Membership? membership;
    for (final row in account.memberships) {
      if (row.clinicId == clinicId) membership = row;
    }
    membership ??= account.memberships.first;
    adoptSession(
      Session(
        userId: account.id,
        displayName: account.displayName,
        activeClinicId: membership.clinicId,
        role: membership.role,
        memberships: account.memberships,
      ),
    );
    final current = session;
    if (current == null) return const LocalWrite.rejected('not_found');
    return LocalWrite.cloud(current);
  }

  Future<void> _load(String clinicId) async {
    final results = await Future.wait([
      _client.from('clinics').select().eq('id', clinicId),
      _client.from('memberships').select().eq('clinic_id', clinicId),
      _client.from('owners').select().eq('clinic_id', clinicId),
      _client.from('pets').select().eq('clinic_id', clinicId),
      _client.from('clinical_alerts').select().eq('clinic_id', clinicId),
      _client.from('weight_records').select().eq('clinic_id', clinicId),
      _client.from('consultations').select().eq('clinic_id', clinicId),
      _client.from('addenda').select().eq('clinic_id', clinicId),
      _client.from('prescriptions').select().eq('clinic_id', clinicId),
      _client.from('dental_charts').select().eq('clinic_id', clinicId),
      _client.from('appointments').select().eq('clinic_id', clinicId),
      _client.from('vaccinations').select().eq('clinic_id', clinicId),
      _client.from('dewormings').select().eq('clinic_id', clinicId),
      _client.from('inventory_items').select().eq('clinic_id', clinicId),
      _client.from('inventory_movements').select().eq('clinic_id', clinicId),
    ]);
    final clinicRows = _rows(results[0]);
    final membershipRows = _rows(results[1]);
    final ownerRows = _rows(results[2]);
    final petRows = _rows(results[3]);
    final alertRows = _rows(results[4]);
    final weightRows = _rows(results[5]);
    final consultationRows = _rows(results[6]);
    final addendumRows = _rows(results[7]);
    final prescriptionRows = _rows(results[8]);
    final chartRows = _rows(results[9]);
    final appointmentRows = _rows(results[10]);
    final vaccinationRows = _rows(results[11]);
    final dewormingRows = _rows(results[12]);
    final itemRows = _rows(results[13]);
    final movementRows = _rows(results[14]);

    final userIds = [
      for (final row in membershipRows) row['user_id'] as String,
    ];
    final profileRows = userIds.isEmpty
        ? const <Map<String, dynamic>>[]
        : _rows(
            await _client
                .from('staff_profiles')
                .select()
                .inFilter('id', userIds),
          );
    final staff = <StaffAccount>[];
    for (final profile in profileRows) {
      final id = profile['id'] as String;
      final memberships = [
        for (final row in membershipRows)
          if (row['user_id'] == id)
            Membership(
              id: row['id'] as String,
              userId: id,
              clinicId: row['clinic_id'] as String,
              role: _roleIn(row['role'] as String),
            ),
      ];
      staff.add(
        StaffAccount(
          id: id,
          displayName: profile['display_name'] as String? ?? '',
          email: profile['email'] as String? ?? '',
          localPassword: '',
          loginName: profile['login_name'] as String? ?? '',
          licenseNumber: profile['license_number'] as String?,
          active: profile['active'] != false,
          memberships: memberships,
        ),
      );
    }

    final alertsByPet = <String, List<Map<String, dynamic>>>{};
    for (final row in alertRows) {
      alertsByPet.putIfAbsent(row['pet_id'] as String, () => []).add(row);
    }
    final addendaByConsultation = <String, List<Addendum>>{};
    for (final row in addendumRows) {
      final addendum = _addendumIn(row);
      addendaByConsultation
          .putIfAbsent(addendum.consultationId, () => [])
          .add(addendum);
    }

    replaceSnapshot(
      MemorySnapshot(
        clinics: [for (final row in clinicRows) _clinicIn(row)],
        staff: staff,
        owners: [for (final row in ownerRows) _ownerIn(row)],
        pets: [
          for (final row in petRows)
            _petIn(row, alertsByPet[row['id'] as String] ?? const []),
        ],
        weights: [for (final row in weightRows) _weightIn(row)],
        consultations: [
          for (final row in consultationRows)
            _consultationIn(
              row,
              addendaByConsultation[row['id'] as String] ?? const [],
            ),
        ],
        prescriptions: [
          for (final row in prescriptionRows) _prescriptionIn(row),
        ],
        charts: [for (final row in chartRows) _chartIn(row)],
        appointments: [for (final row in appointmentRows) _appointmentIn(row)],
        vaccinations: [for (final row in vaccinationRows) _vaccinationIn(row)],
        dewormings: [for (final row in dewormingRows) _dewormingIn(row)],
        items: [for (final row in itemRows) _itemIn(row)],
        movements: [for (final row in movementRows) _movementRow(row)],
      ),
    );
  }

  Future<void> _push(MemorySnapshot before) async {
    final known = {for (final row in before.staff) row.id: row};
    for (final staff in capture().staff) {
      if (known.containsKey(staff.id)) continue;
      final authId = await _ensureAuthUser(staff);
      if (authId != staff.id) relinkStaff(staff.id, authId);
    }
    final after = capture();
    await _pushStaff(before, after);
    await _pushClinics(before, after);
    await _pushOwners(before, after);
    await _pushPets(before, after);
    await _pushWeights(before, after);
    await _pushConsultations(before, after);
    await _pushAddenda(before, after);
    await _pushPrescriptions(before, after);
    await _pushCharts(before, after);
    await _pushAppointments(before, after);
    await _pushVaccinations(before, after);
    await _pushDewormings(before, after);
    await _pushItems(before, after);
    await _pushMovements(before, after);
  }

  Future<String> _ensureAuthUser(StaffAccount staff) async {
    final email = staff.email.contains('@') ? staff.email : staff.loginName;
    if (!email.contains('@') || staff.localPassword.trim().isEmpty) {
      throw ClinicCloudException(
        'El usuario tiene que ser un correo y tener clave.',
        code: 'staff_required',
      );
    }
    final signup = _signupClient ??= SupabaseClient(
      _supabaseUrl,
      _anonKey,
      authOptions: const AuthClientOptions(autoRefreshToken: false),
    );
    try {
      final created = await signup.auth.signUp(
        email: email,
        password: staff.localPassword,
        data: {'display_name': staff.displayName},
      );
      final id = created.user?.id;
      if (id != null) return id;
      throw ClinicCloudException('No se pudo crear el acceso.');
    } on AuthException catch (error) {
      final message = error.message.toLowerCase();
      if (message.contains('registered') || message.contains('already')) {
        try {
          final signed = await signup.auth.signInWithPassword(
            email: email,
            password: staff.localPassword,
          );
          final id = signed.user?.id;
          if (id != null) return id;
        } on AuthException {
          throw ClinicCloudException(
            'Ese usuario ya existe.',
            code: 'login_taken',
          );
        }
      }
      throw ClinicCloudException(error.message);
    } finally {
      await signup.auth.signOut();
    }
  }

  Future<void> _pushStaff(MemorySnapshot before, MemorySnapshot after) async {
    final previous = {for (final row in before.staff) row.id: row};
    for (final staff in after.staff) {
      final prior = previous[staff.id];
      if (prior != null && _staffKey(prior) == _staffKey(staff)) continue;
      await _client.from('staff_profiles').upsert({
        'id': staff.id,
        'display_name': staff.displayName,
        'email': staff.email,
        'login_name': staff.loginName.isEmpty ? staff.email : staff.loginName,
        'license_number': staff.licenseNumber,
        'active': staff.active,
      });
      for (final membership in staff.memberships) {
        Membership? old;
        if (prior != null) {
          for (final row in prior.memberships) {
            if (row.id == membership.id) old = row;
          }
        }
        if (old != null &&
            old.role == membership.role &&
            old.clinicId == membership.clinicId &&
            old.userId == membership.userId) {
          continue;
        }
        await _client.from('memberships').upsert({
          'id': membership.id,
          'user_id': membership.userId,
          'clinic_id': membership.clinicId,
          'role': _roleOut(membership.role),
          'active': true,
        });
      }
    }
  }

  Future<void> _pushClinics(MemorySnapshot before, MemorySnapshot after) async {
    final previous = {for (final row in before.clinics) row.id: row};
    for (final clinic in after.clinics) {
      final prior = previous[clinic.id];
      if (prior == null) continue;
      if (prior.name == clinic.name &&
          prior.phone == clinic.phone &&
          prior.address == clinic.address) {
        continue;
      }
      await _client
          .from('clinics')
          .update({
            'name': clinic.name,
            'phone': clinic.phone,
            'address': clinic.address,
          })
          .eq('id', clinic.id);
    }
  }

  Future<void> _pushOwners(MemorySnapshot before, MemorySnapshot after) async {
    final previous = {for (final row in before.owners) row.id: row};
    for (final owner in after.owners) {
      final prior = previous[owner.id];
      if (prior != null &&
          prior.name == owner.name &&
          prior.phone == owner.phone &&
          prior.clinicId == owner.clinicId) {
        continue;
      }
      await _client.from('owners').upsert({
        'id': owner.id,
        'clinic_id': owner.clinicId,
        'name': owner.name,
        'phone': owner.phone,
      });
    }
  }

  Future<void> _pushPets(MemorySnapshot before, MemorySnapshot after) async {
    final previous = {for (final row in before.pets) row.id: row};
    for (final pet in after.pets) {
      final prior = previous[pet.id];
      if (prior == null ||
          prior.name != pet.name ||
          prior.ownerId != pet.ownerId ||
          prior.species != pet.species ||
          prior.sex != pet.sex ||
          prior.status != pet.status ||
          prior.clinicId != pet.clinicId) {
        await _client.from('pets').upsert({
          'id': pet.id,
          'clinic_id': pet.clinicId,
          'owner_id': pet.ownerId,
          'name': pet.name,
          'species': pet.species.name,
          'sex': pet.sex.name,
          'status': pet.status.name,
        });
      }
      if (prior != null && _alertKey(prior) == _alertKey(pet)) continue;
      if (prior != null) {
        await _client.from('clinical_alerts').delete().eq('pet_id', pet.id);
      }
      final rows = <Map<String, dynamic>>[
        for (final allergy in pet.allergies)
          {
            'id': _uuidOrNew(allergy.id),
            'clinic_id': pet.clinicId,
            'pet_id': pet.id,
            'kind': 'allergy',
            'label': allergy.substance,
          },
        for (final chronic in pet.chronicConditions)
          {
            'id': newUuid(),
            'clinic_id': pet.clinicId,
            'pet_id': pet.id,
            'kind': 'chronic',
            'label': chronic,
          },
      ];
      if (rows.isNotEmpty) {
        await _client.from('clinical_alerts').insert(rows);
      }
    }
  }

  Future<void> _pushWeights(MemorySnapshot before, MemorySnapshot after) async {
    final known = {for (final row in before.weights) row.id};
    for (final row in after.weights) {
      if (known.contains(row.id)) continue;
      await _client.from('weight_records').insert({
        'id': row.id,
        'clinic_id': row.clinicId,
        'pet_id': row.petId,
        'kilograms': row.kilograms,
        'recorded_at': _time(row.recordedAt),
      });
    }
  }

  Future<void> _pushConsultations(
    MemorySnapshot before,
    MemorySnapshot after,
  ) async {
    final previous = {for (final row in before.consultations) row.id: row};
    for (final row in after.consultations) {
      final prior = previous[row.id];
      if (prior != null && _consultationKey(prior) == _consultationKey(row)) {
        continue;
      }
      await _client.from('consultations').upsert({
        'id': row.id,
        'clinic_id': row.clinicId,
        'pet_id': row.petId,
        'author_user_id': row.authorUserId,
        'kind': row.kind.name,
        'status': _consultationStatusOut(row.status),
        'subjective': row.subjective,
        'objective': row.objective,
        'assessment': row.assessment,
        'plan': row.plan,
        'photos': [
          for (final photo in row.photos)
            {
              'angle': photo.angle.name,
              'file_ref': photo.fileRef,
              'skip_reason': photo.skipReason,
            },
        ],
        'vitals': {
          'temperature_c': row.vitals.temperatureC,
          'heart_rate_bpm': row.vitals.heartRateBpm,
          'respiratory_rate': row.vitals.respiratoryRate,
        },
        'signed_by_user_id': row.signedByUserId,
        'signed_at': _timeOpt(row.signedAt),
        'opened_at': _time(row.openedAt ?? DateTime.now()),
      });
    }
  }

  Future<void> _pushAddenda(MemorySnapshot before, MemorySnapshot after) async {
    final known = {
      for (final consultation in before.consultations)
        for (final addendum in consultation.addenda) addendum.id,
    };
    for (final consultation in after.consultations) {
      for (final addendum in consultation.addenda) {
        if (known.contains(addendum.id)) continue;
        await _client.from('addenda').insert({
          'id': addendum.id,
          'clinic_id': addendum.clinicId,
          'consultation_id': addendum.consultationId,
          'reason': addendum.reason,
          'body': addendum.text,
          'signed_by_user_id': addendum.signedByUserId,
          'signed_at': _time(addendum.signedAt),
        });
      }
    }
  }

  Future<void> _pushPrescriptions(
    MemorySnapshot before,
    MemorySnapshot after,
  ) async {
    final previous = {for (final row in before.prescriptions) row.id: row};
    for (final row in after.prescriptions) {
      final prior = previous[row.id];
      if (prior != null && _prescriptionKey(prior) == _prescriptionKey(row)) {
        continue;
      }
      await _client.from('prescriptions').upsert({
        'id': row.id,
        'clinic_id': row.clinicId,
        'consultation_id': row.consultationId,
        'drug_name': row.drugName,
        'mg_per_kg': row.mgPerKg,
        'weight_kg': row.weightKg,
        'veterinarian_confirmed': row.veterinarianConfirmed,
        'prescriber_license': row.prescriberLicense,
        'issued': row.issued,
        'administration_route': row.administrationRoute,
        'frequency': row.frequency,
      });
    }
  }

  Future<void> _pushCharts(MemorySnapshot before, MemorySnapshot after) async {
    final previous = {for (final row in before.charts) row.id: row};
    for (final chart in after.charts) {
      final prior = previous[chart.id];
      if (prior != null && _chartKey(prior) == _chartKey(chart)) continue;
      await _client.from('dental_charts').upsert({
        'id': chart.id,
        'clinic_id': chart.clinicId,
        'consultation_id': chart.consultationId,
        'pet_id': chart.petId,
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
              'consultation_id': procedure.consultationId,
              'kind': procedure.kind.name,
              'tooth_triadan': procedure.toothTriadan,
            },
        ],
      });
    }
  }

  Future<void> _pushAppointments(
    MemorySnapshot before,
    MemorySnapshot after,
  ) async {
    final previous = {for (final row in before.appointments) row.id: row};
    for (final row in after.appointments) {
      final prior = previous[row.id];
      if (prior != null && _appointmentKey(prior) == _appointmentKey(row)) {
        continue;
      }
      await _client.from('appointments').upsert({
        'id': row.id,
        'clinic_id': row.clinicId,
        'pet_id': row.petId,
        'veterinarian_user_id': row.veterinarianUserId,
        'starts_at': _time(row.startsAt),
        'duration_minutes': row.durationMinutes,
        'reason': row.reason,
        'status': _appointmentStatusOut(row.status),
      });
    }
  }

  Future<void> _pushVaccinations(
    MemorySnapshot before,
    MemorySnapshot after,
  ) async {
    final previous = {for (final row in before.vaccinations) row.id: row};
    for (final row in after.vaccinations) {
      final prior = previous[row.id];
      if (prior != null && _vaccinationKey(prior) == _vaccinationKey(row)) {
        continue;
      }
      await _client.from('vaccinations').upsert({
        'id': row.id,
        'clinic_id': row.clinicId,
        'pet_id': row.petId,
        'product_name': row.productName,
        'manufacturer': row.manufacturer,
        'batch_number': row.batchNumber,
        'applied_at': _timeOpt(row.appliedAt),
        'next_due_at': _timeOpt(row.nextDueAt),
        'veterinarian_id': row.veterinarianId,
        'notes': row.notes,
      });
    }
  }

  Future<void> _pushDewormings(
    MemorySnapshot before,
    MemorySnapshot after,
  ) async {
    final previous = {for (final row in before.dewormings) row.id: row};
    for (final row in after.dewormings) {
      final prior = previous[row.id];
      if (prior != null && _dewormingKey(prior) == _dewormingKey(row)) {
        continue;
      }
      await _client.from('dewormings').upsert({
        'id': row.id,
        'clinic_id': row.clinicId,
        'pet_id': row.petId,
        'product_name': row.productName,
        'active_ingredient': row.activeIngredient,
        'weight_at_application': row.weightAtApplication,
        'dose': row.dose,
        'route': row.route,
        'applied_at': _timeOpt(row.appliedAt),
        'next_due_at': _timeOpt(row.nextDueAt),
        'veterinarian_id': row.veterinarianId,
        'notes': row.notes,
      });
    }
  }

  Future<void> _pushItems(MemorySnapshot before, MemorySnapshot after) async {
    final previous = {for (final row in before.items) row.id: row};
    for (final item in after.items) {
      final prior = previous[item.id];
      if (prior != null &&
          prior.name == item.name &&
          prior.unit == item.unit &&
          prior.minStock == item.minStock &&
          prior.unitCost == item.unitCost) {
        continue;
      }
      await _client.from('inventory_items').upsert({
        'id': item.id,
        'clinic_id': item.clinicId,
        'name': item.name,
        'unit': item.unit,
        'min_stock': item.minStock,
        'unit_cost': item.unitCost,
      });
    }
  }

  Future<void> _pushMovements(
    MemorySnapshot before,
    MemorySnapshot after,
  ) async {
    final known = {for (final row in before.movements) row.id};
    for (final row in after.movements) {
      if (known.contains(row.id)) continue;
      await _client.from('inventory_movements').insert({
        'id': row.id,
        'clinic_id': row.clinicId,
        'item_id': row.itemId,
        'kind': _movementKindOut(row.kind),
        'quantity': row.quantity,
        'quantity_delta': row.quantityDelta,
        'reason': row.reason,
        'actor_user_id': row.actorUserId,
        'at': _time(row.at),
        'consultation_id': row.consultationId,
      });
    }
  }
}

List<Map<String, dynamic>> _rows(dynamic raw) {
  if (raw is! List) return const [];
  return [
    for (final row in raw)
      if (row is Map) Map<String, dynamic>.from(row),
  ];
}

String _explain(Object error) {
  if (error is ClinicCloudException) return _clip(error.message);
  if (error is PostgrestException) {
    final message = error.message;
    if (message.contains('closed_signed')) {
      return 'La consulta firmada no se edita. La corrección es un addendum.';
    }
    if (message.contains('row-level security') || error.code == '42501') {
      return 'La clínica no permitió este cambio.';
    }
    if (message.contains('unit_cost')) {
      return 'Este rol no cambia el precio de compra.';
    }
    if (message.contains('role_cannot_move_stock') ||
        message.contains('movement_immutable')) {
      return 'Este rol no registra ese movimiento.';
    }
    return _clip(message);
  }
  if (error is AuthException) return _clip(error.message);
  return 'No se pudo guardar.';
}

String _clip(String value) {
  final cleaned = value.replaceAll(RegExp(r'eyJ[A-Za-z0-9_\-\.]+'), '');
  final compact = cleaned.trim();
  if (compact.length <= 240) return compact;
  return compact.substring(0, 240);
}

String _time(DateTime value) => value.toUtc().toIso8601String();

String? _timeOpt(DateTime? value) => value?.toUtc().toIso8601String();

DateTime _timeIn(Object? value) => DateTime.parse(value as String);

DateTime? _timeInOpt(Object? value) {
  if (value == null) return null;
  return DateTime.parse(value as String);
}

double _double(Object? value) {
  if (value is num) return value.toDouble();
  if (value is String) return double.parse(value);
  throw FormatException('number');
}

double? _doubleOpt(Object? value) {
  if (value == null) return null;
  return _double(value);
}

int _int(Object? value) {
  if (value is int) return value;
  if (value is num) return value.toInt();
  if (value is String) return int.parse(value);
  throw FormatException('int');
}

int? _intOpt(Object? value) {
  if (value == null) return null;
  return _int(value);
}

String _text(Map<String, dynamic> row, String key) => row[key] as String? ?? '';

String? _textOpt(Map<String, dynamic> row, String key) => row[key] as String?;

T _byName<T extends Enum>(List<T> values, String name) {
  for (final value in values) {
    if (value.name == name) return value;
  }
  throw FormatException(name);
}

String _roleOut(Role role) {
  return switch (role) {
    Role.clinicAdmin => 'clinic_admin',
    Role.veterinarian => 'veterinarian',
    Role.receptionist => 'receptionist',
    Role.assistant => 'assistant',
  };
}

Role _roleIn(String value) {
  return switch (value) {
    'clinic_admin' => Role.clinicAdmin,
    'veterinarian' => Role.veterinarian,
    'receptionist' => Role.receptionist,
    'assistant' => Role.assistant,
    _ => throw FormatException(value),
  };
}

String _consultationStatusOut(ConsultationStatus status) {
  return switch (status) {
    ConsultationStatus.draft => 'draft',
    ConsultationStatus.closedSigned => 'closed_signed',
  };
}

ConsultationStatus _consultationStatusIn(String value) {
  return switch (value) {
    'draft' => ConsultationStatus.draft,
    'closed_signed' => ConsultationStatus.closedSigned,
    _ => throw FormatException(value),
  };
}

String _appointmentStatusOut(AppointmentStatus status) {
  return switch (status) {
    AppointmentStatus.scheduled => 'scheduled',
    AppointmentStatus.confirmed => 'confirmed',
    AppointmentStatus.inProgress => 'in_progress',
    AppointmentStatus.completed => 'completed',
    AppointmentStatus.cancelled => 'cancelled',
    AppointmentStatus.noShow => 'no_show',
  };
}

AppointmentStatus _appointmentStatusIn(String value) {
  return switch (value) {
    'scheduled' => AppointmentStatus.scheduled,
    'confirmed' => AppointmentStatus.confirmed,
    'in_progress' => AppointmentStatus.inProgress,
    'completed' => AppointmentStatus.completed,
    'cancelled' => AppointmentStatus.cancelled,
    'no_show' => AppointmentStatus.noShow,
    _ => throw FormatException(value),
  };
}

String _movementKindOut(MovementKind kind) {
  return switch (kind) {
    MovementKind.purchaseIn => 'purchase_in',
    MovementKind.clinicalUse => 'clinical_use',
    MovementKind.adjustment => 'adjustment',
    MovementKind.loss => 'loss',
    MovementKind.expired => 'expired',
  };
}

MovementKind _movementKindIn(String value) {
  return switch (value) {
    'purchase_in' => MovementKind.purchaseIn,
    'clinical_use' => MovementKind.clinicalUse,
    'adjustment' => MovementKind.adjustment,
    'loss' => MovementKind.loss,
    'expired' => MovementKind.expired,
    _ => throw FormatException(value),
  };
}

String _uuidOrNew(String value) {
  final uuid = RegExp(
    r'^[0-9a-fA-F]{8}-[0-9a-fA-F]{4}-[0-9a-fA-F]{4}-[0-9a-fA-F]{4}-[0-9a-fA-F]{12}$',
  );
  if (uuid.hasMatch(value)) return value;
  return newUuid();
}

String _staffKey(StaffAccount account) {
  return jsonEncode({
    'name': account.displayName,
    'email': account.email,
    'login': account.loginName,
    'license': account.licenseNumber,
    'active': account.active,
  });
}

String _alertKey(Pet pet) {
  return jsonEncode({
    'a': [
      for (final allergy in pet.allergies)
        {'id': allergy.id, 's': allergy.substance},
    ],
    'c': pet.chronicConditions,
  });
}

String _consultationKey(Consultation row) {
  return jsonEncode({
    'pet': row.petId,
    'author': row.authorUserId,
    'kind': row.kind.name,
    'status': row.status.name,
    's': row.subjective,
    'o': row.objective,
    'a': row.assessment,
    'p': row.plan,
    'photos': [
      for (final photo in row.photos)
        {
          'angle': photo.angle.name,
          'file': photo.fileRef,
          'skip': photo.skipReason,
        },
    ],
    'temp': row.vitals.temperatureC,
    'heart': row.vitals.heartRateBpm,
    'resp': row.vitals.respiratoryRate,
    'signedBy': row.signedByUserId,
    'signedAt': row.signedAt?.toUtc().toIso8601String(),
    'opened': row.openedAt?.toUtc().toIso8601String(),
  });
}

String _prescriptionKey(PrescriptionItem row) {
  return jsonEncode({
    'c': row.consultationId,
    'd': row.drugName,
    'm': row.mgPerKg,
    'w': row.weightKg,
    'ok': row.veterinarianConfirmed,
    'l': row.prescriberLicense,
    'i': row.issued,
    'r': row.administrationRoute,
    'f': row.frequency,
  });
}

String _chartKey(DentalChart chart) {
  return jsonEncode({
    'c': chart.consultationId,
    'p': chart.petId,
    's': chart.species.name,
    'f': [
      for (final finding in chart.findings)
        {'t': finding.triadan, 'k': finding.kind.name, 'n': finding.note},
    ],
    'r': [
      for (final procedure in chart.procedures)
        {
          'id': procedure.id,
          'k': procedure.kind.name,
          't': procedure.toothTriadan,
        },
    ],
  });
}

String _appointmentKey(Appointment row) {
  return jsonEncode({
    'p': row.petId,
    'v': row.veterinarianUserId,
    's': row.startsAt.toUtc().toIso8601String(),
    'd': row.durationMinutes,
    'r': row.reason,
    't': row.status.name,
  });
}

String _vaccinationKey(Vaccination row) {
  return jsonEncode({
    'p': row.petId,
    'n': row.productName,
    'm': row.manufacturer,
    'b': row.batchNumber,
    'a': row.appliedAt?.toUtc().toIso8601String(),
    'd': row.nextDueAt?.toUtc().toIso8601String(),
    'v': row.veterinarianId,
    'o': row.notes,
  });
}

String _dewormingKey(Deworming row) {
  return jsonEncode({
    'p': row.petId,
    'n': row.productName,
    'i': row.activeIngredient,
    'w': row.weightAtApplication,
    'd': row.dose,
    'r': row.route,
    'a': row.appliedAt?.toUtc().toIso8601String(),
    'u': row.nextDueAt?.toUtc().toIso8601String(),
    'v': row.veterinarianId,
    'o': row.notes,
  });
}

Clinic _clinicIn(Map<String, dynamic> row) {
  return Clinic(
    id: row['id'] as String,
    name: _text(row, 'name'),
    phone: _text(row, 'phone'),
    address: _text(row, 'address'),
  );
}

Owner _ownerIn(Map<String, dynamic> row) {
  return Owner(
    id: row['id'] as String,
    clinicId: row['clinic_id'] as String,
    name: _text(row, 'name'),
    phone: _text(row, 'phone'),
  );
}

Pet _petIn(Map<String, dynamic> row, List<Map<String, dynamic>> alerts) {
  return Pet(
    id: row['id'] as String,
    clinicId: row['clinic_id'] as String,
    ownerId: row['owner_id'] as String,
    name: _text(row, 'name'),
    species: _byName(Species.values, _text(row, 'species')),
    sex: _byName(
      PetSex.values,
      _text(row, 'sex').isEmpty ? 'unknown' : _text(row, 'sex'),
    ),
    status: _byName(PetStatus.values, _text(row, 'status')),
    allergies: [
      for (final alert in alerts)
        if (alert['kind'] == 'allergy')
          AllergyAlert(
            id: alert['id'] as String,
            substance: alert['label'] as String? ?? '',
          ),
    ],
    chronicConditions: [
      for (final alert in alerts)
        if (alert['kind'] == 'chronic') alert['label'] as String? ?? '',
    ],
  );
}

WeightRecord _weightIn(Map<String, dynamic> row) {
  return WeightRecord(
    id: row['id'] as String,
    clinicId: row['clinic_id'] as String,
    petId: row['pet_id'] as String,
    kilograms: _double(row['kilograms']),
    recordedAt: _timeIn(row['recorded_at']),
  );
}

Addendum _addendumIn(Map<String, dynamic> row) {
  return Addendum(
    id: row['id'] as String,
    clinicId: row['clinic_id'] as String,
    consultationId: row['consultation_id'] as String,
    reason: _text(row, 'reason'),
    text: _text(row, 'body'),
    signedByUserId: row['signed_by_user_id'] as String,
    signedAt: _timeIn(row['signed_at']),
  );
}

List<ClinicalPhoto> _photosIn(Object? raw) {
  if (raw is! List) return const [];
  return [
    for (final item in raw)
      if (item is Map)
        ClinicalPhoto(
          angle: _byName(
            PhotoAngle.values,
            Map<String, dynamic>.from(item)['angle'] as String,
          ),
          fileRef: Map<String, dynamic>.from(item)['file_ref'] as String?,
          skipReason: Map<String, dynamic>.from(item)['skip_reason'] as String?,
        ),
  ];
}

VitalSigns _vitalsIn(Object? raw) {
  if (raw is! Map) return const VitalSigns();
  final row = Map<String, dynamic>.from(raw);
  return VitalSigns(
    temperatureC: _doubleOpt(row['temperature_c']),
    heartRateBpm: _intOpt(row['heart_rate_bpm']),
    respiratoryRate: _intOpt(row['respiratory_rate']),
  );
}

Consultation _consultationIn(Map<String, dynamic> row, List<Addendum> addenda) {
  return Consultation(
    id: row['id'] as String,
    clinicId: row['clinic_id'] as String,
    petId: row['pet_id'] as String,
    authorUserId: row['author_user_id'] as String,
    kind: _byName(ConsultationKind.values, _text(row, 'kind')),
    status: _consultationStatusIn(_text(row, 'status')),
    subjective: _text(row, 'subjective'),
    objective: _text(row, 'objective'),
    assessment: _text(row, 'assessment'),
    plan: _text(row, 'plan'),
    photos: _photosIn(row['photos']),
    vitals: _vitalsIn(row['vitals']),
    signedByUserId: _textOpt(row, 'signed_by_user_id'),
    signedAt: _timeInOpt(row['signed_at']),
    openedAt: _timeInOpt(row['opened_at']),
    addenda: addenda,
  );
}

PrescriptionItem _prescriptionIn(Map<String, dynamic> row) {
  return PrescriptionItem(
    id: row['id'] as String,
    clinicId: row['clinic_id'] as String,
    consultationId: row['consultation_id'] as String,
    drugName: _text(row, 'drug_name'),
    mgPerKg: _double(row['mg_per_kg']),
    weightKg: _double(row['weight_kg']),
    veterinarianConfirmed: row['veterinarian_confirmed'] == true,
    prescriberLicense: _textOpt(row, 'prescriber_license'),
    issued: row['issued'] == true,
    administrationRoute: _text(row, 'administration_route'),
    frequency: _text(row, 'frequency'),
  );
}

DentalChart _chartIn(Map<String, dynamic> row) {
  final findingsRaw = row['findings'];
  final proceduresRaw = row['procedures'];
  return DentalChart(
    id: row['id'] as String,
    clinicId: row['clinic_id'] as String,
    consultationId: row['consultation_id'] as String,
    petId: row['pet_id'] as String,
    species: _byName(Species.values, _text(row, 'species')),
    findings: [
      if (findingsRaw is List)
        for (final item in findingsRaw)
          if (item is Map)
            ToothFinding(
              triadan: _int(Map<String, dynamic>.from(item)['triadan']),
              kind: _byName(
                ToothFindingKind.values,
                Map<String, dynamic>.from(item)['kind'] as String,
              ),
              note: Map<String, dynamic>.from(item)['note'] as String?,
            ),
    ],
    procedures: [
      if (proceduresRaw is List)
        for (final item in proceduresRaw)
          if (item is Map)
            DentalProcedure(
              id: Map<String, dynamic>.from(item)['id'] as String,
              consultationId:
                  Map<String, dynamic>.from(item)['consultation_id']
                      as String? ??
                  row['consultation_id'] as String,
              kind: _byName(
                DentalProcedureKind.values,
                Map<String, dynamic>.from(item)['kind'] as String,
              ),
              toothTriadan: _intOpt(
                Map<String, dynamic>.from(item)['tooth_triadan'],
              ),
            ),
    ],
  );
}

Appointment _appointmentIn(Map<String, dynamic> row) {
  return Appointment(
    id: row['id'] as String,
    clinicId: row['clinic_id'] as String,
    petId: row['pet_id'] as String,
    veterinarianUserId: row['veterinarian_user_id'] as String,
    startsAt: _timeIn(row['starts_at']),
    durationMinutes: _int(row['duration_minutes']),
    reason: _text(row, 'reason'),
    status: _appointmentStatusIn(_text(row, 'status')),
  );
}

Vaccination _vaccinationIn(Map<String, dynamic> row) {
  return Vaccination(
    id: row['id'] as String,
    clinicId: row['clinic_id'] as String,
    petId: row['pet_id'] as String,
    productName: _text(row, 'product_name'),
    manufacturer: _text(row, 'manufacturer'),
    batchNumber: _text(row, 'batch_number'),
    appliedAt: _timeInOpt(row['applied_at']),
    nextDueAt: _timeInOpt(row['next_due_at']),
    veterinarianId: row['veterinarian_id'] as String,
    notes: _text(row, 'notes'),
  );
}

Deworming _dewormingIn(Map<String, dynamic> row) {
  return Deworming(
    id: row['id'] as String,
    clinicId: row['clinic_id'] as String,
    petId: row['pet_id'] as String,
    productName: _text(row, 'product_name'),
    activeIngredient: _text(row, 'active_ingredient'),
    weightAtApplication: _doubleOpt(row['weight_at_application']),
    dose: _text(row, 'dose'),
    route: _text(row, 'route'),
    appliedAt: _timeInOpt(row['applied_at']),
    nextDueAt: _timeInOpt(row['next_due_at']),
    veterinarianId: row['veterinarian_id'] as String,
    notes: _text(row, 'notes'),
  );
}

InventoryItem _itemIn(Map<String, dynamic> row) {
  return InventoryItem(
    id: row['id'] as String,
    clinicId: row['clinic_id'] as String,
    name: _text(row, 'name'),
    unit: _text(row, 'unit'),
    minStock: _int(row['min_stock']),
    unitCost: _int(row['unit_cost']),
  );
}

InventoryMovement _movementRow(Map<String, dynamic> row) {
  return InventoryMovement(
    id: row['id'] as String,
    clinicId: row['clinic_id'] as String,
    itemId: row['item_id'] as String,
    kind: _movementKindIn(row['kind'] as String),
    quantity: _int(row['quantity']),
    quantityDelta: _int(row['quantity_delta']),
    reason: _text(row, 'reason'),
    actorUserId: row['actor_user_id'] as String,
    at: _timeIn(row['at']),
    consultationId: _textOpt(row, 'consultation_id'),
  );
}
