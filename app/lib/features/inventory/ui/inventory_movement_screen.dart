import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/providers.dart';
import '../../../shared/clinic_widgets.dart';
import '../../../shared/labels.dart';
import '../../clinic/domain/clinic_repository.dart';
import '../../clinical_records/domain/consultation.dart';
import '../domain/inventory.dart';

class InventoryMovementScreen extends ConsumerStatefulWidget {
  const InventoryMovementScreen({super.key, required this.itemId});

  final String itemId;

  @override
  ConsumerState<InventoryMovementScreen> createState() =>
      _InventoryMovementScreenState();
}

class _InventoryMovementScreenState
    extends ConsumerState<InventoryMovementScreen> {
  final _quantity = TextEditingController();
  final _reason = TextEditingController();
  MovementKind? _kind;
  String? _consultationId;
  String? _notice;

  @override
  void dispose() {
    _quantity.dispose();
    _reason.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final repo = ref.watch(clinicRepositoryProvider);
    final session = repo.session;
    final item = repo.itemById(widget.itemId);
    if (session == null || item == null) {
      return Scaffold(
        appBar: AppBar(title: Text(l10n.recordMovement)),
        body: Center(child: Text(l10n.notFound)),
      );
    }
    final kinds = InventoryRules.kindsFor(session.role);
    if (kinds.isEmpty) {
      return Scaffold(
        appBar: AppBar(title: Text(l10n.recordMovement)),
        body: Center(child: Text(l10n.roleCannotMoveStock)),
      );
    }
    final kind = kinds.contains(_kind) ? _kind! : kinds.first;
    final consultations = repo.listConsultations();
    return Scaffold(
      appBar: AppBar(
        title: Text(item.name),
        leading: IconButton(
          tooltip: l10n.inventoryItem,
          onPressed: () => _close('/inventory/${item.id}'),
          icon: const Icon(Icons.arrow_back),
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Text(l10n.movementKind),
          DropdownButton<MovementKind>(
            key: const Key('move-kind'),
            isExpanded: true,
            value: kind,
            items: [
              for (final option in kinds)
                DropdownMenuItem(
                  value: option,
                  child: Text(movementKindLabel(l10n, option)),
                ),
            ],
            onChanged: (value) => setState(() => _kind = value),
          ),
          const SizedBox(height: 12),
          TextField(
            key: const Key('move-quantity'),
            controller: _quantity,
            keyboardType: TextInputType.numberWithOptions(
              signed: kind == MovementKind.adjustment,
              decimal: false,
            ),
            decoration: InputDecoration(
              labelText: kind == MovementKind.adjustment
                  ? l10n.adjustmentDelta
                  : l10n.quantityLabel,
            ),
          ),
          const SizedBox(height: 12),
          TextField(
            key: const Key('move-reason'),
            controller: _reason,
            decoration: InputDecoration(labelText: l10n.movementReason),
          ),
          if (kind == MovementKind.clinicalUse) ...[
            const SizedBox(height: 12),
            if (consultations.isEmpty)
              Text(l10n.noConsultationsForUse)
            else
              DropdownButton<String>(
                key: const Key('move-consultation'),
                isExpanded: true,
                value: consultations.any((row) => row.id == _consultationId)
                    ? _consultationId
                    : null,
                hint: Text(l10n.chooseConsultation),
                items: [
                  for (final row in consultations)
                    DropdownMenuItem(
                      value: row.id,
                      child: Text(_consultationLabel(repo, row)),
                    ),
                ],
                onChanged: (value) => setState(() => _consultationId = value),
              ),
          ],
          const SizedBox(height: 16),
          PrimaryAction(
            key: const Key('move-save'),
            label: kind == MovementKind.clinicalUse
                ? l10n.confirmUse
                : l10n.recordMovement,
            onPressed: () => _save(repo, item.id, kind),
          ),
          NoticeText(text: _notice, isError: _notice != null),
        ],
      ),
    );
  }

  Future<void> _save(
    ClinicRepository repo,
    String itemId,
    MovementKind kind,
  ) async {
    final l10n = context.l10n;
    final parsed = int.tryParse(_quantity.text.trim());
    if (parsed == null) {
      setState(() {
        _notice = kind == MovementKind.adjustment
            ? l10n.adjustmentZero
            : l10n.quantityRequired;
      });
      return;
    }
    final write = await repo.finish(
      () => repo.recordMovement(
        itemId: itemId,
        kind: kind,
        quantity: kind == MovementKind.adjustment ? parsed.abs() : parsed,
        adjustmentDelta: kind == MovementKind.adjustment ? parsed : null,
        reason: _reason.text,
        at: DateTime.now(),
        consultationId: kind == MovementKind.clinicalUse
            ? _consultationId
            : null,
      ),
    );
    if (!mounted) return;
    if (!write.confirmed || write.value == null) {
      setState(() => _notice = failedText(l10n, write));
      return;
    }
    _close('/inventory/$itemId');
  }

  void _close(String fallback) {
    if (context.canPop()) {
      context.pop();
    } else {
      context.go(fallback);
    }
  }
}

class ClinicalUseScreen extends ConsumerStatefulWidget {
  const ClinicalUseScreen({super.key, required this.consultationId});

  final String consultationId;

  @override
  ConsumerState<ClinicalUseScreen> createState() => _ClinicalUseScreenState();
}

class _ClinicalUseScreenState extends ConsumerState<ClinicalUseScreen> {
  final _quantity = TextEditingController();
  final _reason = TextEditingController();
  String? _itemId;
  String? _notice;

  @override
  void dispose() {
    _quantity.dispose();
    _reason.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final repo = ref.watch(clinicRepositoryProvider);
    final session = repo.session;
    final consultation = repo.consultationById(widget.consultationId);
    if (session == null ||
        consultation == null ||
        !InventoryRules.canRecordMovement(
          session.role,
          MovementKind.clinicalUse,
        )) {
      return Scaffold(
        appBar: AppBar(title: Text(l10n.registerClinicalUse)),
        body: Center(child: Text(l10n.noInventoryAccess)),
      );
    }
    final items = repo.listItems();
    final pet = repo.petById(consultation.petId);
    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.registerClinicalUse),
        leading: IconButton(
          tooltip: l10n.consultationTitle,
          onPressed: () => _close(),
          icon: const Icon(Icons.arrow_back),
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Text(pet?.name ?? '', style: Theme.of(context).textTheme.titleMedium),
          const SizedBox(height: 12),
          if (items.isEmpty)
            Text(l10n.inventoryEmpty)
          else
            DropdownButton<String>(
              key: const Key('use-product'),
              isExpanded: true,
              value: items.any((item) => item.id == _itemId) ? _itemId : null,
              hint: Text(l10n.chooseProduct),
              items: [
                for (final item in items)
                  DropdownMenuItem(value: item.id, child: Text(item.name)),
              ],
              onChanged: (value) => setState(() => _itemId = value),
            ),
          const SizedBox(height: 12),
          TextField(
            key: const Key('use-quantity'),
            controller: _quantity,
            keyboardType: TextInputType.number,
            decoration: InputDecoration(labelText: l10n.quantityLabel),
          ),
          const SizedBox(height: 12),
          TextField(
            key: const Key('use-reason'),
            controller: _reason,
            decoration: InputDecoration(labelText: l10n.movementReason),
          ),
          const SizedBox(height: 16),
          PrimaryAction(
            key: const Key('use-save'),
            label: l10n.confirmUse,
            onPressed: () => _save(repo),
          ),
          NoticeText(text: _notice, isError: _notice != null),
        ],
      ),
    );
  }

  Future<void> _save(ClinicRepository repo) async {
    final l10n = context.l10n;
    final itemId = _itemId;
    if (itemId == null) {
      setState(() => _notice = l10n.chooseProduct);
      return;
    }
    final quantity = int.tryParse(_quantity.text.trim());
    if (quantity == null) {
      setState(() => _notice = l10n.quantityRequired);
      return;
    }
    final write = await repo.finish(
      () => repo.recordMovement(
        itemId: itemId,
        kind: MovementKind.clinicalUse,
        quantity: quantity,
        reason: _reason.text,
        at: DateTime.now(),
        consultationId: widget.consultationId,
      ),
    );
    if (!mounted) return;
    if (!write.confirmed || write.value == null) {
      setState(() => _notice = failedText(l10n, write));
      return;
    }
    _close();
  }

  void _close() {
    if (context.canPop()) {
      context.pop();
    } else {
      context.go('/consultations/${widget.consultationId}');
    }
  }
}

String _consultationLabel(ClinicRepository repo, Consultation consultation) {
  final pet = repo.petById(consultation.petId);
  final when = consultation.openedAt == null
      ? ''
      : clinicDate(consultation.openedAt!);
  final reason = consultation.subjective.trim();
  return '${pet?.name ?? ''} · $when · $reason';
}
