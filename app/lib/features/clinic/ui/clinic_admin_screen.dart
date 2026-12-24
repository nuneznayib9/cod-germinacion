import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/providers.dart';
import '../../../shared/clinic_art.dart';
import '../../../shared/clinic_widgets.dart';
import '../../../shared/labels.dart';
import '../../auth/domain/role.dart';
import '../domain/clinic.dart';

class ClinicAdminScreen extends ConsumerStatefulWidget {
  const ClinicAdminScreen({super.key});

  @override
  ConsumerState<ClinicAdminScreen> createState() => _ClinicAdminScreenState();
}

class _ClinicAdminScreenState extends ConsumerState<ClinicAdminScreen> {
  final _name = TextEditingController();
  final _phone = TextEditingController();
  final _address = TextEditingController();
  String? _notice;
  bool _error = false;

  @override
  void initState() {
    super.initState();
    final repo = ref.read(clinicRepositoryProvider);
    final session = repo.session;
    final clinic = session == null
        ? null
        : repo.clinicById(session.activeClinicId);
    _name.text = clinic?.name ?? '';
    _phone.text = clinic?.phone ?? '';
    _address.text = clinic?.address ?? '';
  }

  @override
  void dispose() {
    _name.dispose();
    _phone.dispose();
    _address.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final repo = ref.watch(clinicRepositoryProvider);
    final session = repo.session;
    if (session == null || !RoleAccess.canManageClinic(session.role)) {
      return Scaffold(
        appBar: AppBar(title: Text(l10n.clinicEntry)),
        body: Center(child: Text(l10n.notFound)),
      );
    }
    final staff = repo.listStaff();
    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.clinicEntry),
        leading: IconButton(
          tooltip: l10n.appTitle,
          onPressed: () => context.go('/home'),
          icon: const Icon(Icons.arrow_back),
        ),
      ),
      body: PageBody(
        children: [
          PageHero(
            asset: ClinicArt.clinic,
            title: l10n.clinicEntry,
            subtitle: l10n.pageClinicBlurb,
          ),
          const SizedBox(height: 12),
          Text(l10n.clinicData, style: Theme.of(context).textTheme.titleMedium),
          const SizedBox(height: 12),
          TextField(
            key: const Key('clinic-name'),
            controller: _name,
            textCapitalization: TextCapitalization.sentences,
            decoration: InputDecoration(labelText: l10n.clinicName),
          ),
          const SizedBox(height: 12),
          TextField(
            key: const Key('clinic-phone'),
            controller: _phone,
            keyboardType: TextInputType.phone,
            decoration: InputDecoration(labelText: l10n.clinicPhone),
          ),
          const SizedBox(height: 12),
          TextField(
            key: const Key('clinic-address'),
            controller: _address,
            textCapitalization: TextCapitalization.sentences,
            decoration: InputDecoration(labelText: l10n.clinicAddress),
          ),
          const SizedBox(height: 12),
          PrimaryAction(
            key: const Key('clinic-save'),
            label: l10n.save,
            onPressed: _saveProfile,
          ),
          const SizedBox(height: 24),
          Text(l10n.staffTitle, style: Theme.of(context).textTheme.titleMedium),
          const SizedBox(height: 8),
          if (staff.isEmpty) Text(l10n.staffEmpty),
          for (final account in staff)
            Card(
              child: ListTile(
                title: Text(account.displayName),
                subtitle: Text(
                  '${roleLabel(l10n, _roleOf(account, session.activeClinicId))} · ${account.active ? l10n.staffActive : l10n.staffInactive}',
                ),
                trailing: account.active
                    ? TextButton(
                        key: Key('deactivate-${account.id}'),
                        onPressed: () => _deactivate(account),
                        child: Text(l10n.deactivateStaff),
                      )
                    : null,
              ),
            ),
          const SizedBox(height: 8),
          SecondaryAction(
            key: const Key('open-new-staff'),
            label: l10n.newStaff,
            onPressed: () => context.push('/clinic/staff/new'),
          ),
          NoticeText(text: _notice, isError: _error),
        ],
      ),
    );
  }

  Role _roleOf(StaffAccount account, String clinicId) {
    for (final membership in account.memberships) {
      if (membership.clinicId == clinicId) return membership.role;
    }
    return account.memberships.first.role;
  }

  Future<void> _saveProfile() async {
    final l10n = context.l10n;
    final repo = ref.read(clinicRepositoryProvider);
    final write = await repo.finish(
      () => repo.updateClinicProfile(
        ClinicProfile(
          name: _name.text,
          phone: _phone.text,
          address: _address.text,
        ),
      ),
    );
    if (!mounted) return;
    setState(() {
      _error = !write.confirmed;
      _notice = write.confirmed
          ? savedText(l10n, write, l10n.clinicSaved)
          : failedText(l10n, write);
    });
  }

  Future<void> _deactivate(StaffAccount account) async {
    final l10n = context.l10n;
    final accepted = await showDialog<bool>(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          title: Text(l10n.deactivateTitle),
          content: Text(l10n.deactivateBody),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(dialogContext).pop(false),
              child: Text(l10n.cancelAction),
            ),
            FilledButton(
              onPressed: () => Navigator.of(dialogContext).pop(true),
              child: Text(l10n.confirmAction),
            ),
          ],
        );
      },
    );
    if (!mounted || accepted != true) return;
    final repo = ref.read(clinicRepositoryProvider);
    final write = await repo.finish(() => repo.deactivateStaff(account.id));
    if (!mounted) return;
    setState(() {
      _error = !write.confirmed;
      _notice = write.confirmed
          ? savedText(l10n, write, l10n.staffDeactivated)
          : failedText(l10n, write);
    });
  }
}
