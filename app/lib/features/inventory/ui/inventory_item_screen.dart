import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/providers.dart';
import '../../../core/theme/clinical_theme.dart';
import '../../../l10n/gen/app_localizations.dart';
import '../../../shared/clinic_widgets.dart';
import '../../../shared/labels.dart';
import '../../clinic/domain/clinic_repository.dart';
import '../domain/inventory.dart';

class InventoryItemScreen extends ConsumerWidget {
  const InventoryItemScreen({super.key, required this.itemId});

  final String itemId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final repo = ref.watch(clinicRepositoryProvider);
    final session = repo.session;
    final item = repo.itemById(itemId);
    if (session == null ||
        item == null ||
        !InventoryRules.canView(session.role)) {
      return Scaffold(
        appBar: AppBar(title: Text(l10n.inventoryItem)),
        body: Center(child: Text(l10n.notFound)),
      );
    }
    final stock = repo.stockOf(item.id);
    final value = InventoryStock.visibleValue(session.role, item, stock);
    final low = InventoryStock.isLow(item, stock);
    final movements = repo.movementsFor(item.id);
    final canMove = InventoryRules.canRecordAny(session.role);
    return Scaffold(
      appBar: AppBar(
        title: Text(item.name),
        leading: IconButton(
          tooltip: l10n.inventory,
          onPressed: () {
            if (context.canPop()) {
              context.pop();
            } else {
              context.go('/inventory');
            }
          },
          icon: const Icon(Icons.arrow_back),
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Text(
            l10n.stockLine(stock, item.unit),
            style: Theme.of(context).textTheme.titleMedium,
          ),
          if (InventoryRules.canSeeValue(session.role))
            Text(l10n.unitCostLine(item.unitCost)),
          if (value != null) Text(l10n.stockValue(value)),
          if (low)
            Text(
              l10n.lowStock,
              style: const TextStyle(
                color: ClinicalTheme.warning,
                fontWeight: FontWeight.w700,
              ),
            ),
          const SizedBox(height: 16),
          if (canMove) ...[
            SecondaryAction(
              key: const Key('record-movement'),
              label: l10n.recordMovement,
              onPressed: () => context.push('/inventory/${item.id}/move'),
            ),
            const SizedBox(height: 16),
          ],
          Text(l10n.movements, style: Theme.of(context).textTheme.titleMedium),
          const SizedBox(height: 8),
          if (movements.isEmpty)
            Text(l10n.noMovements)
          else
            for (final movement in movements)
              Card(
                child: ListTile(
                  title: Text(
                    '${movementKindLabel(l10n, movement.kind)} · ${signedAmount(movement.quantityDelta)} ${item.unit}',
                  ),
                  subtitle: Text(_detail(l10n, repo, movement)),
                  isThreeLine: true,
                ),
              ),
        ],
      ),
    );
  }

  String _detail(
    AppLocalizations l10n,
    ClinicRepository repo,
    InventoryMovement movement,
  ) {
    final lines = <String>[
      '${clinicDate(movement.at)} ${clinicTime(movement.at)}',
      movement.reason,
      l10n.recordedBy(repo.displayNameFor(movement.actorUserId)),
    ];
    final consultationId = movement.consultationId;
    if (consultationId != null) {
      final consultation = repo.consultationById(consultationId);
      final petName = consultation == null
          ? consultationId
          : repo.petById(consultation.petId)?.name ?? consultationId;
      lines.add(l10n.movementConsultation(petName));
    }
    return lines.join('\n');
  }
}

String signedAmount(int delta) => delta > 0 ? '+$delta' : '$delta';
