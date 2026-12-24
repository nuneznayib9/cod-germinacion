import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/providers.dart';
import '../../../core/theme/clinical_theme.dart';
import '../../../shared/clinic_art.dart';
import '../../../shared/clinic_widgets.dart';
import '../../../shared/labels.dart';
import '../../prevention/domain/care_control.dart';
import '../../prevention/domain/prevention.dart';

class CareBoardScreen extends ConsumerWidget {
  const CareBoardScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final repo = ref.watch(clinicRepositoryProvider);
    final pets = repo.listPets();
    final vaccinations = <Vaccination>[
      for (final pet in pets) ...repo.vaccinationsForPet(pet.id),
    ];
    final dewormings = <Deworming>[
      for (final pet in pets) ...repo.dewormingsForPet(pet.id),
    ];
    final rows = CareControl.board(
      pets: pets,
      vaccinations: vaccinations,
      dewormings: dewormings,
      today: DateTime.now(),
    );
    final overdue = rows.where((row) => row.urgency == CareUrgency.overdue);
    final soon = rows.where((row) => row.urgency == CareUrgency.soon);

    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.careBoardTitle),
        leading: IconButton(
          tooltip: l10n.appTitle,
          onPressed: () => context.go('/home'),
          icon: const Icon(Icons.arrow_back),
        ),
      ),
      body: PageBody(
        children: [
          PageHero(
            asset: ClinicArt.care,
            title: l10n.careBoardTitle,
            subtitle: l10n.careBoardIntro,
          ),
          const SizedBox(height: 12),
          const SizedBox(height: 12),
          _CareSection(
            title: l10n.careOverdue,
            empty: l10n.careOverdueEmpty,
            tone: ClinicalTheme.alertSoft,
            ink: ClinicalTheme.alert,
            rows: [
              for (final row in overdue)
                _CareTile(
                  petName: repo.petById(row.petId)?.name ?? '',
                  ownerName:
                      repo
                          .ownerById(repo.petById(row.petId)?.ownerId ?? '')
                          ?.name ??
                      '',
                  line: row,
                ),
            ],
          ),
          const SizedBox(height: 12),
          _CareSection(
            title: l10n.careSoon,
            empty: l10n.careSoonEmpty,
            tone: ClinicalTheme.warningSoft,
            ink: ClinicalTheme.warning,
            rows: [
              for (final row in soon)
                _CareTile(
                  petName: repo.petById(row.petId)?.name ?? '',
                  ownerName:
                      repo
                          .ownerById(repo.petById(row.petId)?.ownerId ?? '')
                          ?.name ??
                      '',
                  line: row,
                ),
            ],
          ),
        ],
      ),
    );
  }
}

class _CareSection extends StatelessWidget {
  const _CareSection({
    required this.title,
    required this.empty,
    required this.tone,
    required this.ink,
    required this.rows,
  });

  final String title;
  final String empty;
  final Color tone;
  final Color ink;
  final List<Widget> rows;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return PageSection(
      title: title,
      trailing: Text(
        l10n.careCount(rows.length),
        style: TextStyle(color: ink, fontWeight: FontWeight.w800),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (rows.isEmpty)
            Material(
              color: tone,
              borderRadius: BorderRadius.circular(ClinicalTheme.radius),
              child: Padding(
                padding: const EdgeInsets.all(12),
                child: Text(empty, style: TextStyle(color: ink)),
              ),
            )
          else
            ...rows,
        ],
      ),
    );
  }
}

class _CareTile extends StatelessWidget {
  const _CareTile({
    required this.petName,
    required this.ownerName,
    required this.line,
  });

  final String petName;
  final String ownerName;
  final CareDue line;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final kind = line.kind == CareKind.vaccine
        ? l10n.vaccinations
        : l10n.dewormings;
    return Card(
      child: ListTile(
        title: Text('$petName · ${line.productName}'),
        subtitle: Text(
          '$kind · ${l10n.tutorLabel}: $ownerName\n${l10n.nextDueShort} ${clinicDate(line.dueAt)}',
        ),
        isThreeLine: true,
        onTap: () => context.push('/pets/${line.petId}'),
      ),
    );
  }
}
