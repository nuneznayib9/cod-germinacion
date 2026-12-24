import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/providers.dart';
import '../../../core/theme/clinical_theme.dart';
import '../../../shared/clinic_art.dart';
import '../../../shared/clinic_widgets.dart';
import '../../../shared/labels.dart';
import '../../auth/domain/role.dart';
import '../../clinic/domain/clinic_repository.dart';
import '../domain/inventory.dart';

class InventoryListScreen extends ConsumerWidget {
  const InventoryListScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final repo = ref.watch(clinicRepositoryProvider);
    final session = repo.session;
    if (session == null || !InventoryRules.canView(session.role)) {
      return Scaffold(
        appBar: AppBar(title: Text(l10n.inventory)),
        body: Center(child: Text(l10n.noInventoryAccess)),
      );
    }
    final items = repo.listItems();
    final canCreate = InventoryRules.canCreateItem(session.role);
    return Scaffold(
      appBar: AppBar(title: Text(l10n.inventory)),
      body: PageBody(
        children: [
          PageHero(
            asset: ClinicArt.inventory,
            title: l10n.inventory,
            subtitle: l10n.pageInventoryBlurb,
          ),
          const SizedBox(height: 12),
          if (canCreate) ...[
            PrimaryAction(
              key: const Key('new-inventory-item'),
              label: l10n.newInventoryItem,
              onPressed: () => context.push('/inventory/new'),
            ),
            const SizedBox(height: 12),
          ],
          if (items.isEmpty)
            Text(l10n.inventoryEmpty)
          else
            for (final item in items)
              _ItemTile(repo: repo, item: item, role: session.role),
        ],
      ),
    );
  }
}

class _ItemTile extends StatelessWidget {
  const _ItemTile({required this.repo, required this.item, required this.role});

  final ClinicRepository repo;
  final InventoryItem item;
  final Role role;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final stock = repo.stockOf(item.id);
    final value = InventoryStock.visibleValue(role, item, stock);
    final low = InventoryStock.isLow(item, stock);
    return Card(
      child: ListTile(
        title: Text(item.name),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(l10n.stockLine(stock, item.unit)),
            if (low)
              Text(
                l10n.lowStock,
                key: Key('low-stock-${item.id}'),
                style: const TextStyle(
                  color: ClinicalTheme.warning,
                  fontWeight: FontWeight.w700,
                ),
              ),
            if (value != null) Text(l10n.stockValue(value)),
          ],
        ),
        isThreeLine: low || value != null,
        onTap: () => context.push('/inventory/${item.id}'),
      ),
    );
  }
}

class InventoryItemFormScreen extends ConsumerStatefulWidget {
  const InventoryItemFormScreen({super.key});

  @override
  ConsumerState<InventoryItemFormScreen> createState() =>
      _InventoryItemFormScreenState();
}

class _InventoryItemFormScreenState
    extends ConsumerState<InventoryItemFormScreen> {
  final _name = TextEditingController();
  final _unit = TextEditingController();
  final _min = TextEditingController();
  final _cost = TextEditingController();
  String? _notice;

  @override
  void dispose() {
    _name.dispose();
    _unit.dispose();
    _min.dispose();
    _cost.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final repo = ref.watch(clinicRepositoryProvider);
    final role = repo.session?.role;
    if (role == null || !InventoryRules.canCreateItem(role)) {
      return Scaffold(
        appBar: AppBar(title: Text(l10n.newInventoryItem)),
        body: Center(child: Text(l10n.roleCannotCreateItem)),
      );
    }
    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.newInventoryItem),
        leading: IconButton(
          tooltip: l10n.inventory,
          onPressed: () => _close(),
          icon: const Icon(Icons.arrow_back),
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          TextField(
            key: const Key('item-name'),
            controller: _name,
            textCapitalization: TextCapitalization.sentences,
            decoration: InputDecoration(labelText: l10n.productName),
          ),
          const SizedBox(height: 12),
          TextField(
            key: const Key('item-unit'),
            controller: _unit,
            decoration: InputDecoration(labelText: l10n.unitLabel),
          ),
          const SizedBox(height: 12),
          TextField(
            key: const Key('item-min'),
            controller: _min,
            keyboardType: TextInputType.number,
            decoration: InputDecoration(labelText: l10n.minStock),
          ),
          const SizedBox(height: 12),
          TextField(
            key: const Key('item-cost'),
            controller: _cost,
            keyboardType: TextInputType.number,
            decoration: InputDecoration(labelText: l10n.unitCost),
          ),
          const SizedBox(height: 16),
          PrimaryAction(
            key: const Key('item-save'),
            label: l10n.save,
            onPressed: () => _save(repo),
          ),
          NoticeText(text: _notice, isError: _notice != null),
        ],
      ),
    );
  }

  Future<void> _save(ClinicRepository repo) async {
    final l10n = context.l10n;
    final minStock = int.tryParse(_min.text.trim());
    final unitCost = int.tryParse(_cost.text.trim());
    if (minStock == null) {
      setState(() => _notice = l10n.minStockInvalid);
      return;
    }
    if (unitCost == null) {
      setState(() => _notice = l10n.unitCostInvalid);
      return;
    }
    final write = await repo.finish(
      () => repo.saveItem(
        name: _name.text,
        unit: _unit.text,
        minStock: minStock,
        unitCost: unitCost,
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
      context.go('/inventory');
    }
  }
}
