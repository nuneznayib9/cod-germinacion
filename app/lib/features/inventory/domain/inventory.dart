import '../../auth/domain/role.dart';

enum MovementKind { purchaseIn, clinicalUse, adjustment, loss, expired }

class InventoryItem {
  const InventoryItem({
    required this.id,
    required this.clinicId,
    required this.name,
    required this.unit,
    required this.minStock,
    required this.unitCost,
  });

  final String id;
  final String clinicId;
  final String name;
  final String unit;
  final int minStock;

  /// Purchase price for this clinic. Not an accounting entry.
  final int unitCost;
}

/// One stock change. Rows are not deleted to force a count to match.
///
/// [quantity] is the absolute amount and is always greater than zero.
/// [quantityDelta] is the signed stock effect and is never zero.
/// [MovementKind.purchaseIn] adds [quantity]. Clinical use, loss and expiry
/// subtract it. An adjustment stores the count correction in [quantityDelta]
/// (positive or negative); [quantity] is the absolute value of that correction.
class InventoryMovement {
  const InventoryMovement({
    required this.id,
    required this.clinicId,
    required this.itemId,
    required this.kind,
    required this.quantity,
    required this.quantityDelta,
    required this.reason,
    required this.actorUserId,
    required this.at,
    this.consultationId,
  });

  final String id;
  final String clinicId;
  final String itemId;
  final MovementKind kind;
  final int quantity;
  final int quantityDelta;
  final String reason;
  final String actorUserId;
  final DateTime at;
  final String? consultationId;
}

class InventoryStock {
  const InventoryStock._();

  static int onHand(Iterable<InventoryMovement> movements) {
    var total = 0;
    for (final movement in movements) {
      total += movement.quantityDelta;
    }
    return total;
  }

  static bool isLow(InventoryItem item, int stock) => stock <= item.minStock;

  /// Purchase value of the units on hand. Hidden unless the role may see it.
  static int? visibleValue(Role role, InventoryItem item, int stock) {
    if (!InventoryRules.canSeeValue(role)) return null;
    return stock * item.unitCost;
  }
}

class InventoryRules {
  const InventoryRules._();

  static bool canView(Role role) =>
      role == Role.clinicAdmin ||
      role == Role.veterinarian ||
      role == Role.assistant;

  static bool canSeeValue(Role role) => role == Role.clinicAdmin;

  static bool canCreateItem(Role role) => role == Role.clinicAdmin;

  static bool canRecordMovement(Role role, MovementKind kind) {
    if (role == Role.clinicAdmin) return true;
    if (role == Role.veterinarian) return kind == MovementKind.clinicalUse;
    return false;
  }

  static List<MovementKind> kindsFor(Role role) {
    return [
      for (final kind in MovementKind.values)
        if (canRecordMovement(role, kind)) kind,
    ];
  }

  static bool canRecordAny(Role role) => kindsFor(role).isNotEmpty;

  /// Signed stock effect. Null when the numbers cannot be a movement:
  /// a non-positive quantity, or an adjustment of zero.
  static int? signedDelta({
    required MovementKind kind,
    required int quantity,
    int? adjustmentDelta,
  }) {
    if (kind == MovementKind.adjustment) {
      if (adjustmentDelta == null || adjustmentDelta == 0) return null;
      return adjustmentDelta;
    }
    if (quantity <= 0) return null;
    if (kind == MovementKind.purchaseIn) return quantity;
    return -quantity;
  }

  static String? itemBlock({
    required Role role,
    required String name,
    required String unit,
    required int minStock,
    required int unitCost,
  }) {
    if (!canCreateItem(role)) return 'role_cannot_create_item';
    if (name.trim().isEmpty) return 'name_required';
    if (unit.trim().isEmpty) return 'unit_required';
    if (minStock < 0) return 'min_stock_invalid';
    if (unitCost < 0) return 'unit_cost_invalid';
    return null;
  }

  static String? movementBlock({
    required Role role,
    required MovementKind kind,
    required int quantity,
    required int quantityDelta,
    required int stockBefore,
    required String reason,
    String? consultationId,
    required bool consultationExists,
  }) {
    if (!canView(role)) return 'role_cannot_view_inventory';
    if (!canRecordMovement(role, kind)) return 'role_cannot_move_stock';
    if (reason.trim().isEmpty) return 'reason_required';
    if (kind == MovementKind.adjustment && quantityDelta == 0) {
      return 'adjustment_zero';
    }
    if (quantityDelta == 0 ||
        quantity <= 0 ||
        quantity != quantityDelta.abs()) {
      return kind == MovementKind.adjustment
          ? 'adjustment_zero'
          : 'quantity_required';
    }
    if (kind == MovementKind.purchaseIn && quantityDelta <= 0) {
      return 'quantity_required';
    }
    final subtracts =
        kind == MovementKind.clinicalUse ||
        kind == MovementKind.loss ||
        kind == MovementKind.expired;
    if (subtracts && quantityDelta >= 0) return 'quantity_required';
    if (kind == MovementKind.clinicalUse) {
      final linked = consultationId?.trim() ?? '';
      if (linked.isEmpty || !consultationExists) return 'consultation_required';
    }
    if (stockBefore + quantityDelta < 0) return 'stock_would_be_negative';
    return null;
  }

  /// A movement is never removed to make the count match.
  static String deleteBlock() => 'movement_immutable';
}
