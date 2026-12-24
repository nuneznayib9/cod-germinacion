enum Species { dog, cat }

enum PetSex { male, female, unknown }

enum PetStatus { active, deceased, transferred, lost }

enum AlertKind { allergy, chronic }

class Owner {
  const Owner({
    required this.id,
    required this.clinicId,
    required this.name,
    this.phone = '',
  });

  final String id;
  final String clinicId;
  final String name;
  final String phone;

  Owner copyWith({String? id, String? clinicId, String? name, String? phone}) {
    return Owner(
      id: id ?? this.id,
      clinicId: clinicId ?? this.clinicId,
      name: name ?? this.name,
      phone: phone ?? this.phone,
    );
  }
}

class AllergyAlert {
  const AllergyAlert({required this.id, required this.substance});

  final String id;
  final String substance;
}

class ClinicalAlert {
  const ClinicalAlert({required this.kind, required this.label});

  final AlertKind kind;
  final String label;
}

class Pet {
  const Pet({
    required this.id,
    required this.clinicId,
    required this.ownerId,
    required this.name,
    required this.species,
    this.sex = PetSex.unknown,
    required this.status,
    required this.allergies,
    required this.chronicConditions,
  });

  final String id;
  final String clinicId;
  final String ownerId;
  final String name;
  final Species species;
  final PetSex sex;
  final PetStatus status;
  final List<AllergyAlert> allergies;
  final List<String> chronicConditions;

  Pet copyWith({
    String? id,
    String? clinicId,
    String? ownerId,
    String? name,
    Species? species,
    PetSex? sex,
    PetStatus? status,
    List<AllergyAlert>? allergies,
    List<String>? chronicConditions,
  }) {
    return Pet(
      id: id ?? this.id,
      clinicId: clinicId ?? this.clinicId,
      ownerId: ownerId ?? this.ownerId,
      name: name ?? this.name,
      species: species ?? this.species,
      sex: sex ?? this.sex,
      status: status ?? this.status,
      allergies: allergies ?? this.allergies,
      chronicConditions: chronicConditions ?? this.chronicConditions,
    );
  }
}

class WeightRecord {
  const WeightRecord({
    required this.id,
    required this.clinicId,
    required this.petId,
    required this.kilograms,
    required this.recordedAt,
  });

  final String id;
  final String clinicId;
  final String petId;
  final double kilograms;
  final DateTime recordedAt;
}

/// Header shown before a consultation or a prescription.
List<ClinicalAlert> visibleAlerts(Pet pet) {
  return [
    for (final allergy in pet.allergies)
      ClinicalAlert(kind: AlertKind.allergy, label: allergy.substance),
    for (final chronic in pet.chronicConditions)
      ClinicalAlert(kind: AlertKind.chronic, label: chronic),
  ];
}

class PetLifecycle {
  const PetLifecycle._();

  /// Status changes stay on the same record. There is no physical delete.
  static Pet transition(Pet pet, PetStatus status) {
    return pet.copyWith(status: status);
  }
}
