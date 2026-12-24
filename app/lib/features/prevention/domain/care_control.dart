import '../../owners_pets/domain/records.dart';
import 'prevention.dart';

enum CareKind { vaccine, deworming }

enum CareUrgency { overdue, soon }

class CareDue {
  const CareDue({
    required this.petId,
    required this.kind,
    required this.productName,
    required this.dueAt,
    required this.urgency,
  });

  final String petId;
  final CareKind kind;
  final String productName;
  final DateTime dueAt;
  final CareUrgency urgency;
}

class _LatestCare {
  _LatestCare({
    required this.petId,
    required this.kind,
    required this.productName,
    required this.appliedAt,
    required this.nextDueAt,
  });

  final String petId;
  final CareKind kind;
  final String productName;
  final DateTime appliedAt;
  final DateTime? nextDueAt;
}

/// Control de cuidado. Solo usa la fecha que escribió el veterinario.
/// No calcula una próxima dosis.
abstract final class CareControl {
  static const soonDays = 30;

  static DateTime dayOf(DateTime value) {
    final local = value.toLocal();
    return DateTime(local.year, local.month, local.day);
  }

  static CareUrgency? urgency(DateTime? dueAt, DateTime today) {
    if (dueAt == null) return null;
    final due = dayOf(dueAt);
    final now = dayOf(today);
    if (due.isBefore(now)) return CareUrgency.overdue;
    final limit = now.add(const Duration(days: soonDays));
    if (!due.isAfter(limit)) return CareUrgency.soon;
    return null;
  }

  static List<CareDue> board({
    required List<Pet> pets,
    required List<Vaccination> vaccinations,
    required List<Deworming> dewormings,
    required DateTime today,
  }) {
    final active = {
      for (final pet in pets)
        if (pet.status == PetStatus.active) pet.id,
    };
    final latest = <String, _LatestCare>{};

    void consider({
      required String petId,
      required CareKind kind,
      required String productName,
      required DateTime? appliedAt,
      required DateTime? nextDueAt,
    }) {
      if (!active.contains(petId)) return;
      final key = '$petId|${kind.name}|${productName.trim().toLowerCase()}';
      final applied = appliedAt ?? DateTime.fromMillisecondsSinceEpoch(0);
      final previous = latest[key];
      if (previous != null && applied.isBefore(previous.appliedAt)) return;
      latest[key] = _LatestCare(
        petId: petId,
        kind: kind,
        productName: productName,
        appliedAt: applied,
        nextDueAt: nextDueAt,
      );
    }

    for (final row in vaccinations) {
      consider(
        petId: row.petId,
        kind: CareKind.vaccine,
        productName: row.productName,
        appliedAt: row.appliedAt,
        nextDueAt: row.nextDueAt,
      );
    }
    for (final row in dewormings) {
      consider(
        petId: row.petId,
        kind: CareKind.deworming,
        productName: row.productName,
        appliedAt: row.appliedAt,
        nextDueAt: row.nextDueAt,
      );
    }

    final rows = <CareDue>[];
    for (final row in latest.values) {
      final state = urgency(row.nextDueAt, today);
      if (state == null || row.nextDueAt == null) continue;
      rows.add(
        CareDue(
          petId: row.petId,
          kind: row.kind,
          productName: row.productName,
          dueAt: row.nextDueAt!,
          urgency: state,
        ),
      );
    }
    rows.sort((a, b) {
      final urgency = a.urgency.index.compareTo(b.urgency.index);
      if (urgency != 0) return urgency;
      return a.dueAt.compareTo(b.dueAt);
    });
    return rows;
  }
}
