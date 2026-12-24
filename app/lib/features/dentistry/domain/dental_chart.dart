import '../../owners_pets/domain/records.dart';

enum ToothFindingKind { tartar, gingivitis, fracture, missing, mobility }

enum DentalProcedureKind { cleaning, extraction }

class ToothFinding {
  const ToothFinding({required this.triadan, required this.kind, this.note});

  final int triadan;
  final ToothFindingKind kind;
  final String? note;
}

class DentalProcedure {
  const DentalProcedure({
    required this.id,
    required this.consultationId,
    required this.kind,
    this.toothTriadan,
  });

  final String id;
  final String consultationId;
  final DentalProcedureKind kind;
  final int? toothTriadan;
}

class DentalChart {
  const DentalChart({
    required this.id,
    required this.clinicId,
    required this.consultationId,
    required this.petId,
    required this.species,
    required this.findings,
    required this.procedures,
  });

  final String id;
  final String clinicId;
  final String consultationId;
  final String petId;
  final Species species;
  final List<ToothFinding> findings;
  final List<DentalProcedure> procedures;

  DentalChart copyWith({
    List<ToothFinding>? findings,
    List<DentalProcedure>? procedures,
  }) {
    return DentalChart(
      id: id,
      clinicId: clinicId,
      consultationId: consultationId,
      petId: petId,
      species: species,
      findings: findings ?? this.findings,
      procedures: procedures ?? this.procedures,
    );
  }
}

class DentalFormula {
  const DentalFormula._();

  static const Set<int> dogTeeth = {
    101,
    102,
    103,
    104,
    105,
    106,
    107,
    108,
    109,
    110,
    201,
    202,
    203,
    204,
    205,
    206,
    207,
    208,
    209,
    210,
    301,
    302,
    303,
    304,
    305,
    306,
    307,
    308,
    309,
    310,
    311,
    401,
    402,
    403,
    404,
    405,
    406,
    407,
    408,
    409,
    410,
    411,
  };

  static const Set<int> catTeeth = {
    101,
    102,
    103,
    104,
    106,
    107,
    108,
    109,
    201,
    202,
    203,
    204,
    206,
    207,
    208,
    209,
    301,
    302,
    303,
    304,
    307,
    308,
    309,
    401,
    402,
    403,
    404,
    407,
    408,
    409,
  };

  static Set<int> teethFor(Species species) {
    return switch (species) {
      Species.dog => dogTeeth,
      Species.cat => catTeeth,
    };
  }

  static bool exists(Species species, int triadan) =>
      teethFor(species).contains(triadan);

  static String? findingBlock(Species species, int triadan) {
    if (!exists(species, triadan)) return 'tooth_not_in_formula';
    return null;
  }

  static String? procedureBlock(
    Species species,
    DentalProcedureKind kind,
    int? triadan,
  ) {
    if (kind == DentalProcedureKind.extraction) {
      if (triadan == null || !exists(species, triadan)) {
        return 'tooth_not_in_formula';
      }
    }
    if (triadan != null && !exists(species, triadan)) {
      return 'tooth_not_in_formula';
    }
    return null;
  }
}
