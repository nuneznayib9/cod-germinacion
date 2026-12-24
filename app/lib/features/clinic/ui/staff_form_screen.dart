import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/providers.dart';
import '../../../shared/clinic_widgets.dart';
import '../../../shared/labels.dart';
import '../../auth/domain/role.dart';

class StaffFormScreen extends ConsumerStatefulWidget {
  const StaffFormScreen({super.key});

  @override
  ConsumerState<StaffFormScreen> createState() => _StaffFormScreenState();
}

class _StaffFormScreenState extends ConsumerState<StaffFormScreen> {
  final _name = TextEditingController();
  final _login = TextEditingController();
  final _password = TextEditingController();
  Role _role = Role.veterinarian;
  String? _notice;

  @override
  void dispose() {
    _name.dispose();
    _login.dispose();
    _password.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.newStaff),
        leading: IconButton(
          tooltip: l10n.clinicEntry,
          onPressed: () => context.go('/clinic'),
          icon: const Icon(Icons.arrow_back),
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          TextField(
            key: const Key('staff-name'),
            controller: _name,
            textCapitalization: TextCapitalization.words,
            decoration: InputDecoration(labelText: l10n.fullName),
          ),
          const SizedBox(height: 12),
          TextField(
            key: const Key('staff-login'),
            controller: _login,
            autocorrect: false,
            decoration: InputDecoration(labelText: l10n.loginName),
          ),
          const SizedBox(height: 12),
          TextField(
            key: const Key('staff-password'),
            controller: _password,
            obscureText: true,
            decoration: InputDecoration(labelText: l10n.staffPassword),
          ),
          const SizedBox(height: 12),
          DropdownButtonFormField<Role>(
            key: const Key('staff-role'),
            initialValue: _role,
            decoration: InputDecoration(labelText: l10n.staffRole),
            items: [
              for (final role in Role.values)
                DropdownMenuItem(
                  value: role,
                  child: Text(roleLabel(l10n, role)),
                ),
            ],
            onChanged: (role) {
              if (role == null) return;
              setState(() => _role = role);
            },
          ),
          const SizedBox(height: 16),
          PrimaryAction(
            key: const Key('staff-save'),
            label: l10n.save,
            onPressed: _save,
          ),
          NoticeText(text: _notice, isError: _notice != null),
        ],
      ),
    );
  }

  Future<void> _save() async {
    final l10n = context.l10n;
    final repo = ref.read(clinicRepositoryProvider);
    final write = await repo.finish(
      () => repo.createStaff(
        fullName: _name.text,
        loginName: _login.text,
        password: _password.text,
        role: _role,
      ),
    );
    if (!mounted) return;
    if (!write.confirmed) {
      setState(() => _notice = failedText(l10n, write));
      return;
    }
    context.go('/clinic');
  }
}
