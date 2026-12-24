import '../../auth/domain/role.dart';
import '../../owners_pets/domain/records.dart';
import '../domain/clinic.dart';
import 'memory_snapshot.dart';

class DemoSeed {
  const DemoSeed._();

  static const clinicId = 'clinic-demo';
  static const adminId = 'user-admin';
  static const vetId = 'user-vet';
  static const receptionId = 'user-reception';
  static const assistantId = 'user-assistant';
  static const ownerId = 'owner-ana';
  static const dogId = 'pet-luna';
  static const catId = 'pet-miso';

  static MemorySnapshot snapshot() {
    Membership membership(String userId, String roleName, Role role) {
      return Membership(
        id: 'mem-$roleName',
        userId: userId,
        clinicId: clinicId,
        role: role,
      );
    }

    StaffAccount staff({
      required String id,
      required String name,
      required String email,
      required String password,
      required String roleName,
      required Role role,
      String? licenseNumber,
    }) {
      return StaffAccount(
        id: id,
        displayName: name,
        email: email,
        localPassword: password,
        loginName: email,
        licenseNumber: licenseNumber,
        memberships: [membership(id, roleName, role)],
      );
    }

    return MemorySnapshot(
      clinics: const [Clinic(id: clinicId, name: 'Clínica Norte')],
      staff: [
        staff(
          id: adminId,
          name: 'Ada Admin',
          email: 'admin@local.test',
          password: 'admin-local',
          roleName: 'admin',
          role: Role.clinicAdmin,
        ),
        staff(
          id: vetId,
          name: 'Vera Vet',
          email: 'vet@local.test',
          password: 'vet-local',
          roleName: 'vet',
          role: Role.veterinarian,
          licenseNumber: 'VET-100',
        ),
        staff(
          id: receptionId,
          name: 'Rita Reception',
          email: 'reception@local.test',
          password: 'reception-local',
          roleName: 'reception',
          role: Role.receptionist,
        ),
        staff(
          id: assistantId,
          name: 'Alex Assistant',
          email: 'assistant@local.test',
          password: 'assistant-local',
          roleName: 'assistant',
          role: Role.assistant,
        ),
      ],
      owners: const [
        Owner(
          id: ownerId,
          clinicId: clinicId,
          name: 'Ana Ruiz',
          phone: '3005550199',
        ),
      ],
      pets: const [
        Pet(
          id: dogId,
          clinicId: clinicId,
          ownerId: ownerId,
          name: 'Luna',
          species: Species.dog,
          sex: PetSex.female,
          status: PetStatus.active,
          allergies: [AllergyAlert(id: 'alg-luna', substance: 'carprofen')],
          chronicConditions: [],
        ),
        Pet(
          id: catId,
          clinicId: clinicId,
          ownerId: ownerId,
          name: 'Miso',
          species: Species.cat,
          sex: PetSex.male,
          status: PetStatus.active,
          allergies: [],
          chronicConditions: [],
        ),
      ],
      weights: [
        WeightRecord(
          id: 'wt-luna',
          clinicId: clinicId,
          petId: dogId,
          kilograms: 18.2,
          recordedAt: DateTime.utc(2026, 12, 1),
        ),
        WeightRecord(
          id: 'wt-miso',
          clinicId: clinicId,
          petId: catId,
          kilograms: 4.1,
          recordedAt: DateTime.utc(2026, 12, 1),
        ),
      ],
    );
  }
}
