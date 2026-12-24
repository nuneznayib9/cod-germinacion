import 'package:clinica_veterinaria/features/owners_pets/domain/records.dart';
import 'package:clinica_veterinaria/features/prevention/domain/care_control.dart';
import 'package:clinica_veterinaria/features/prevention/domain/prevention.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  final today = DateTime(2026, 12, 22);

  Pet pet(String id, {PetStatus status = PetStatus.active}) {
    return Pet(
      id: id,
      clinicId: 'clinic',
      ownerId: 'owner',
      name: id,
      species: Species.dog,
      status: status,
      allergies: const [],
      chronicConditions: const [],
    );
  }

  Vaccination shot({
    required String petId,
    required String product,
    required DateTime applied,
    DateTime? due,
  }) {
    return Vaccination(
      id: '$petId-$product-${applied.day}',
      clinicId: 'clinic',
      petId: petId,
      productName: product,
      manufacturer: '',
      batchNumber: '',
      appliedAt: applied,
      nextDueAt: due,
      veterinarianId: 'vet',
      notes: '',
    );
  }

  test('the board uses only the date the veterinarian wrote', () {
    expect(CareControl.urgency(null, today), isNull);
    expect(
      CareControl.urgency(DateTime(2026, 12, 20), today),
      CareUrgency.overdue,
    );
    expect(
      CareControl.urgency(DateTime(2026, 12, 22), today),
      CareUrgency.soon,
    );
    expect(CareControl.urgency(DateTime(2027, 1, 10), today), CareUrgency.soon);
    expect(CareControl.urgency(DateTime(2027, 2, 1), today), isNull);

    final rows = CareControl.board(
      pets: [
        pet('luna'),
        pet('miso'),
        pet('nina', status: PetStatus.deceased),
      ],
      vaccinations: [
        shot(
          petId: 'luna',
          product: 'Rabia',
          applied: DateTime(2025, 12, 1),
          due: DateTime(2026, 12, 1),
        ),
        shot(
          petId: 'luna',
          product: 'Rabia',
          applied: DateTime(2026, 12, 10),
          due: DateTime(2027, 12, 10),
        ),
        shot(
          petId: 'miso',
          product: 'Triple',
          applied: DateTime(2026, 6, 1),
          due: DateTime(2027, 1, 5),
        ),
        shot(petId: 'miso', product: 'Leucemia', applied: DateTime(2026, 6, 1)),
        shot(
          petId: 'nina',
          product: 'Rabia',
          applied: DateTime(2025, 1, 1),
          due: DateTime(2026, 1, 1),
        ),
      ],
      dewormings: [
        Deworming(
          id: 'dw-1',
          clinicId: 'clinic',
          petId: 'miso',
          productName: 'Milbemax',
          activeIngredient: '',
          dose: '',
          route: '',
          appliedAt: DateTime(2026, 11, 1),
          nextDueAt: DateTime(2026, 12, 15),
          veterinarianId: 'vet',
          notes: '',
        ),
      ],
      today: today,
    );

    expect(rows.map((row) => row.productName), ['Milbemax', 'Triple']);
    expect(rows.first.urgency, CareUrgency.overdue);
    expect(rows.last.urgency, CareUrgency.soon);
    expect(rows.any((row) => row.productName == 'Rabia'), isFalse);
    expect(rows.any((row) => row.productName == 'Leucemia'), isFalse);
  });
}
