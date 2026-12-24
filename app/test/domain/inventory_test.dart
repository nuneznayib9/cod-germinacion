import 'package:clinica_veterinaria/features/auth/domain/role.dart';
import 'package:clinica_veterinaria/features/clinic/data/demo_seed.dart';
import 'package:clinica_veterinaria/features/clinic/data/in_memory_clinic_repository.dart';
import 'package:clinica_veterinaria/features/clinic/domain/local_write.dart';
import 'package:clinica_veterinaria/features/clinical_records/domain/consultation.dart';
import 'package:clinica_veterinaria/features/inventory/domain/inventory.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('stock is the sum of signed deltas', () {
    final rows = [
      _row(MovementKind.purchaseIn, 10, 10),
      _row(MovementKind.clinicalUse, 3, -3, consultationId: 'consult-1'),
      _row(MovementKind.adjustment, 2, -2),
      _row(MovementKind.loss, 1, -1),
      _row(MovementKind.expired, 1, -1),
    ];
    expect(InventoryStock.onHand(rows), 3);
    expect(rows.every((row) => row.quantityDelta != 0), isTrue);

    final repo = _demo();
    _as(repo, DemoSeed.adminId, 'admin-local');
    expect(
      repo
          .saveItem(name: '   ', unit: 'ml', minStock: 0, unitCost: 1)
          .errorCode,
      'name_required',
    );
    final created = repo.saveItem(
      name: 'Gasa',
      unit: 'unidad',
      minStock: 4,
      unitCost: 20,
    );
    expect(created.acceptedOnDevice, isTrue);
    final item = created.value!;
    final purchase = _move(repo, item.id, MovementKind.purchaseIn, 10);
    expect(purchase.value!.actorUserId, DemoSeed.adminId);
    expect(purchase.value!.quantityDelta, 10);
    final consultationId = _draft(repo);
    final beforeUse = repo.stockOf(item.id);
    expect(repo.movementsFor(item.id), hasLength(1));
    expect(beforeUse, 10);
    expect(
      _move(
        repo,
        item.id,
        MovementKind.clinicalUse,
        3,
        consultationId: consultationId,
      ).value!.quantityDelta,
      -3,
    );
    final adjustment = _move(repo, item.id, MovementKind.adjustment, -2);
    expect(adjustment.value!.quantity, 2);
    expect(adjustment.value!.quantityDelta, -2);
    expect(_move(repo, item.id, MovementKind.loss, 1).confirmed, isTrue);
    expect(_move(repo, item.id, MovementKind.expired, 1).confirmed, isTrue);
    expect(repo.stockOf(item.id), 3);
    expect(InventoryStock.visibleValue(Role.clinicAdmin, item, 3), 60);
    expect(InventoryStock.isLow(item, 3), isTrue);
    expect(repo.movementsFor(item.id), hasLength(5));
    final movementId = repo.movementsFor(item.id).first.id;
    expect(repo.deleteMovement(movementId).errorCode, 'movement_immutable');
    expect(repo.movementsFor(item.id), hasLength(5));
    expect(repo.stockOf(item.id), 3);
  });

  test('a movement that would make stock negative is rejected', () {
    expect(
      InventoryRules.movementBlock(
        role: Role.clinicAdmin,
        kind: MovementKind.loss,
        quantity: 5,
        quantityDelta: -5,
        stockBefore: 2,
        reason: 'spill',
        consultationExists: false,
      ),
      'stock_would_be_negative',
    );
    final repo = _demo();
    _as(repo, DemoSeed.adminId, 'admin-local');
    final item = repo.saveItem(
      name: 'Suero',
      unit: 'ml',
      minStock: 0,
      unitCost: 5,
    );
    final id = item.value!.id;
    expect(_move(repo, id, MovementKind.purchaseIn, 2).confirmed, isTrue);
    final denied = _move(repo, id, MovementKind.loss, 5);
    expect(denied.confirmed, isFalse);
    expect(denied.errorCode, 'stock_would_be_negative');
    expect(repo.stockOf(id), 2);
    expect(repo.movementsFor(id), hasLength(1));
  });

  test('clinical use without a consultation is rejected', () {
    expect(
      InventoryRules.movementBlock(
        role: Role.veterinarian,
        kind: MovementKind.clinicalUse,
        quantity: 1,
        quantityDelta: -1,
        stockBefore: 8,
        reason: 'dose',
        consultationId: null,
        consultationExists: false,
      ),
      'consultation_required',
    );
    final repo = _demo();
    _as(repo, DemoSeed.adminId, 'admin-local');
    final id = repo
        .saveItem(name: 'Amoxicilina', unit: 'ml', minStock: 1, unitCost: 12)
        .value!
        .id;
    expect(_move(repo, id, MovementKind.purchaseIn, 4).confirmed, isTrue);
    _as(repo, DemoSeed.vetId, 'vet-local');
    final missing = _move(repo, id, MovementKind.clinicalUse, 1);
    expect(missing.confirmed, isFalse);
    expect(missing.errorCode, 'consultation_required');
    final unknown = _move(
      repo,
      id,
      MovementKind.clinicalUse,
      1,
      consultationId: 'missing-consult',
    );
    expect(unknown.errorCode, 'consultation_required');
    expect(repo.stockOf(id), 4);
    expect(repo.movementsFor(id), hasLength(1));
    final consultationId = _draft(repo);
    expect(repo.stockOf(id), 4);
    expect(repo.movementsFor(id), hasLength(1));
    final used = _move(
      repo,
      id,
      MovementKind.clinicalUse,
      1,
      consultationId: consultationId,
    );
    expect(used.acceptedOnDevice, isTrue);
    expect(used.value!.consultationId, consultationId);
    expect(repo.stockOf(id), 3);
  });

  test('a zero adjustment is rejected', () {
    expect(
      InventoryRules.signedDelta(
        kind: MovementKind.adjustment,
        quantity: 4,
        adjustmentDelta: 0,
      ),
      isNull,
    );
    expect(
      InventoryRules.signedDelta(
        kind: MovementKind.adjustment,
        quantity: 4,
        adjustmentDelta: null,
      ),
      isNull,
    );
    expect(
      InventoryRules.movementBlock(
        role: Role.clinicAdmin,
        kind: MovementKind.adjustment,
        quantity: 0,
        quantityDelta: 0,
        stockBefore: 5,
        reason: 'recount',
        consultationExists: false,
      ),
      'adjustment_zero',
    );
    final repo = _demo();
    _as(repo, DemoSeed.adminId, 'admin-local');
    final id = repo
        .saveItem(name: 'Jeringa', unit: 'unidad', minStock: 2, unitCost: 3)
        .value!
        .id;
    expect(_move(repo, id, MovementKind.purchaseIn, 5).confirmed, isTrue);
    final zero = repo.recordMovement(
      itemId: id,
      kind: MovementKind.adjustment,
      quantity: 5,
      adjustmentDelta: 0,
      reason: 'recount',
      at: DateTime.utc(2026, 12, 9, 12),
    );
    expect(zero.confirmed, isFalse);
    expect(zero.errorCode, 'adjustment_zero');
    expect(repo.stockOf(id), 5);
    expect(repo.movementsFor(id), hasLength(1));
    expect(_move(repo, id, MovementKind.adjustment, 2).value!.quantityDelta, 2);
    expect(repo.stockOf(id), 7);
  });

  test('receptionist is not authorized for inventory', () {
    expect(InventoryRules.canView(Role.receptionist), isFalse);
    expect(InventoryRules.canRecordAny(Role.receptionist), isFalse);
    expect(InventoryRules.canSeeValue(Role.receptionist), isFalse);
    expect(InventoryRules.canSeeValue(Role.veterinarian), isFalse);
    expect(InventoryRules.canSeeValue(Role.assistant), isFalse);
    expect(InventoryRules.canCreateItem(Role.veterinarian), isFalse);
    expect(InventoryRules.canRecordAny(Role.assistant), isFalse);
    expect(InventoryRules.kindsFor(Role.veterinarian), [
      MovementKind.clinicalUse,
    ]);
    expect(
      InventoryRules.movementBlock(
        role: Role.receptionist,
        kind: MovementKind.purchaseIn,
        quantity: 1,
        quantityDelta: 1,
        stockBefore: 0,
        reason: 'buy',
        consultationExists: false,
      ),
      'role_cannot_view_inventory',
    );
    expect(
      InventoryRules.itemBlock(
        role: Role.veterinarian,
        name: 'Gasa',
        unit: 'unidad',
        minStock: 1,
        unitCost: 20,
      ),
      'role_cannot_create_item',
    );

    final repo = _demo();
    _as(repo, DemoSeed.vetId, 'vet-local');
    expect(
      repo
          .saveItem(name: 'Gasa', unit: 'unidad', minStock: 1, unitCost: 500)
          .errorCode,
      'role_cannot_create_item',
    );
    expect(repo.listItems(), isEmpty);

    _as(repo, DemoSeed.adminId, 'admin-local');
    final id = repo
        .saveItem(name: 'Guantes', unit: 'par', minStock: 1, unitCost: 8)
        .value!
        .id;
    expect(_move(repo, id, MovementKind.purchaseIn, 6).confirmed, isTrue);

    _as(repo, DemoSeed.receptionId, 'reception-local');
    expect(repo.listItems(), isEmpty);
    expect(repo.itemById(id), isNull);
    expect(repo.stockOf(id), 0);
    expect(repo.movementsFor(id), isEmpty);
    expect(
      _move(repo, id, MovementKind.purchaseIn, 1).errorCode,
      'role_cannot_view_inventory',
    );

    _as(repo, DemoSeed.assistantId, 'assistant-local');
    expect(repo.listItems(), hasLength(1));
    expect(repo.stockOf(id), 6);
    expect(
      InventoryStock.visibleValue(Role.assistant, repo.itemById(id)!, 6),
      isNull,
    );
    expect(
      _move(repo, id, MovementKind.loss, 1).errorCode,
      'role_cannot_move_stock',
    );
    expect(repo.stockOf(id), 6);

    _as(repo, DemoSeed.vetId, 'vet-local');
    expect(
      _move(repo, id, MovementKind.purchaseIn, 1).errorCode,
      'role_cannot_move_stock',
    );
    expect(repo.stockOf(id), 6);

    _as(repo, DemoSeed.adminId, 'admin-local');
    expect(repo.listItems(), hasLength(1));
    expect(repo.stockOf(id), 6);
  });
}

InventoryMovement _row(
  MovementKind kind,
  int quantity,
  int quantityDelta, {
  String? consultationId,
}) {
  return InventoryMovement(
    id: 'mov-$kind',
    clinicId: DemoSeed.clinicId,
    itemId: 'item-1',
    kind: kind,
    quantity: quantity,
    quantityDelta: quantityDelta,
    reason: 'count',
    actorUserId: DemoSeed.adminId,
    at: DateTime.utc(2026, 12, 9, 12),
    consultationId: consultationId,
  );
}

InMemoryClinicRepository _demo() =>
    InMemoryClinicRepository(DemoSeed.snapshot());

void _as(InMemoryClinicRepository repo, String userId, String password) {
  final write = repo.signInLocal(userId: userId, password: password);
  expect(write.confirmed, isTrue, reason: write.errorCode);
}

LocalWrite<InventoryMovement> _move(
  InMemoryClinicRepository repo,
  String itemId,
  MovementKind kind,
  int quantity, {
  String? consultationId,
}) {
  return repo.recordMovement(
    itemId: itemId,
    kind: kind,
    quantity: quantity.abs(),
    adjustmentDelta: kind == MovementKind.adjustment ? quantity : null,
    reason: 'count',
    at: DateTime.utc(2026, 12, 9, 12),
    consultationId: consultationId,
  );
}

String _draft(InMemoryClinicRepository repo) {
  final write = repo.saveDraft(
    const Consultation(
      id: '',
      clinicId: '',
      petId: DemoSeed.dogId,
      authorUserId: '',
      kind: ConsultationKind.general,
      status: ConsultationStatus.draft,
      subjective: 'cough',
      objective: 'alert',
      assessment: '',
      plan: 'rest',
      photos: [],
      vitals: VitalSigns(),
      addenda: [],
    ),
  );
  expect(write.confirmed, isTrue, reason: write.errorCode);
  return write.value!.id;
}
