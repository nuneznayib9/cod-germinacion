import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/providers.dart';
import '../../../core/theme/clinical_theme.dart';
import '../../../shared/clinic_art.dart';
import '../../../shared/clinic_widgets.dart';
import '../../../shared/labels.dart';
import '../../clinic/domain/clinic_repository.dart';
import 'dev_access.dart';

class LoginScreen extends ConsumerStatefulWidget {
  const LoginScreen({super.key});

  @override
  ConsumerState<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends ConsumerState<LoginScreen> {
  final _email = TextEditingController();
  final _password = TextEditingController();
  String? _notice;
  bool _busy = false;

  @override
  void dispose() {
    _email.dispose();
    _password.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final repo = ref.watch(clinicRepositoryProvider);
    if (repo.usesClinicCloud) return _cloud(context, repo);
    final accounts = repo.demoAccounts();
    return Scaffold(
      appBar: AppBar(title: Text(l10n.loginTitle)),
      body: PageBody(
        children: [
          PageHero(
            asset: ClinicArt.login,
            title: l10n.appTitle,
            subtitle: l10n.loginLocalNotice,
          ),
          const SizedBox(height: ClinicalTheme.space3),
          Text(l10n.chooseUser),
          const SizedBox(height: ClinicalTheme.space4),
          for (final account in accounts) ...[
            Card(
              child: Padding(
                padding: const EdgeInsets.all(ClinicalTheme.space3),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      account.displayName,
                      style: Theme.of(context).textTheme.titleMedium,
                    ),
                    const SizedBox(height: ClinicalTheme.space1),
                    Text(roleLabel(l10n, account.memberships.first.role)),
                    Text('${l10n.loginName}: ${account.loginLabel}'),
                    const SizedBox(height: ClinicalTheme.space3),
                    PrimaryAction(
                      key: Key('sign-in-${account.id}'),
                      label: l10n.signIn,
                      onPressed: () {
                        final write = repo.signInLocal(
                          userId: account.id,
                          password: account.localPassword,
                        );
                        if (!write.confirmed) {
                          setState(
                            () => _notice = messageFor(l10n, write.errorCode),
                          );
                        }
                      },
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: ClinicalTheme.space2),
          ],
          NoticeText(text: _notice, isError: _notice != null),
        ],
      ),
    );
  }

  Widget _cloud(BuildContext context, ClinicRepository repo) {
    final l10n = context.l10n;
    return Scaffold(
      appBar: AppBar(title: Text(l10n.loginTitle)),
      body: PageBody(
        children: [
          PageHero(
            asset: ClinicArt.login,
            title: l10n.appTitle,
            subtitle: l10n.loginCloudHint,
          ),
          const SizedBox(height: ClinicalTheme.space4),
          TextField(
            key: const Key('cloud-email'),
            controller: _email,
            keyboardType: TextInputType.emailAddress,
            autocorrect: false,
            decoration: InputDecoration(labelText: l10n.emailLabel),
          ),
          const SizedBox(height: ClinicalTheme.space3),
          TextField(
            key: const Key('cloud-password'),
            controller: _password,
            obscureText: true,
            decoration: InputDecoration(labelText: l10n.staffPassword),
          ),
          const SizedBox(height: ClinicalTheme.space4),
          PrimaryAction(
            key: const Key('cloud-sign-in'),
            label: l10n.signIn,
            onPressed: _busy
                ? null
                : () => _enter(repo, _email.text, _password.text),
          ),
          const SizedBox(height: ClinicalTheme.space4),
          for (final account in DevAccess.accounts) ...[
            Card(
              child: Padding(
                padding: const EdgeInsets.all(ClinicalTheme.space3),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      account.name,
                      style: Theme.of(context).textTheme.titleMedium,
                    ),
                    const SizedBox(height: ClinicalTheme.space1),
                    Text(roleLabel(l10n, account.role)),
                    Text('${l10n.emailLabel}: ${account.email}'),
                    const SizedBox(height: ClinicalTheme.space3),
                    PrimaryAction(
                      label: l10n.signIn,
                      onPressed: _busy
                          ? null
                          : () =>
                                _enter(repo, account.email, DevAccess.password),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: ClinicalTheme.space2),
          ],
          NoticeText(text: _notice, isError: _notice != null),
        ],
      ),
    );
  }

  Future<void> _enter(
    ClinicRepository repo,
    String email,
    String password,
  ) async {
    setState(() => _busy = true);
    final write = await repo.signInWithPassword(
      email: email,
      password: password,
    );
    if (!mounted) return;
    setState(() {
      _busy = false;
      _notice = write.confirmed ? null : failedText(context.l10n, write);
    });
  }
}
