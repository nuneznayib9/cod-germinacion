import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/providers.dart';
import '../../../shared/clinic_art.dart';
import '../../../shared/clinic_widgets.dart';
import '../../../shared/labels.dart';

class AgendaScreen extends ConsumerWidget {
  const AgendaScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.agenda),
        leading: IconButton(
          tooltip: l10n.appTitle,
          onPressed: () => context.go('/home'),
          icon: const Icon(Icons.arrow_back),
        ),
      ),
      body: PageBody(
        children: [
          PageHero(
            asset: ClinicArt.agenda,
            title: l10n.agenda,
            subtitle: l10n.pageAgendaBlurb,
          ),
          const SizedBox(height: 12),
          PageSection(title: l10n.agendaToday, child: const TodayAgenda()),
        ],
      ),
    );
  }
}

class TodayAgenda extends ConsumerWidget {
  const TodayAgenda({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final repo = ref.watch(clinicRepositoryProvider);
    final rows = repo.appointmentsOn(DateTime.now());
    if (rows.isEmpty) {
      return Text(l10n.agendaEmpty, key: const Key('agenda-empty'));
    }
    return Column(
      children: [
        for (final row in rows)
          Card(
            child: ListTile(
              key: Key('appointment-${row.id}'),
              title: Text(repo.petById(row.petId)?.name ?? l10n.notFound),
              subtitle: Text(
                '${clinicTime(row.startsAt)} · ${appointmentStatusLabel(l10n, row.status)} · ${row.reason}',
              ),
              onTap: () => context.push('/appointments/${row.id}'),
            ),
          ),
      ],
    );
  }
}
