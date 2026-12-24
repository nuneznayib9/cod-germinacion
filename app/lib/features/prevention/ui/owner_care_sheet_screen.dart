import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/providers.dart';
import '../../../shared/clinic_art.dart';
import '../../../shared/clinic_widgets.dart';
import '../../../shared/labels.dart';

class OwnerCareSheetScreen extends ConsumerWidget {
  const OwnerCareSheetScreen({super.key, required this.petId});

  final String petId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final repo = ref.watch(clinicRepositoryProvider);
    final pet = repo.petById(petId);
    if (pet == null) {
      return Scaffold(
        appBar: AppBar(title: Text(l10n.ownerCareSheet)),
        body: Center(child: Text(l10n.notFound)),
      );
    }
    final owner = repo.ownerById(pet.ownerId);
    final clinic = repo.session == null
        ? null
        : repo.clinicById(repo.session!.activeClinicId);
    final weights = [...repo.weightsFor(pet.id)]
      ..sort((a, b) => a.recordedAt.compareTo(b.recordedAt));
    final latestWeight = weights.isEmpty ? null : weights.last;

    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.ownerCareSheet),
        leading: IconButton(
          tooltip: pet.name,
          onPressed: () => context.go('/pets/${pet.id}'),
          icon: const Icon(Icons.arrow_back),
        ),
      ),
      body: PageBody(
        children: [
          PageHero(
            asset: ClinicArt.care,
            title: l10n.ownerCareSheet,
            subtitle: l10n.ownerCareIntro,
          ),
          const SizedBox(height: 12),
          const SizedBox(height: 12),
          PageSection(
            title: pet.name,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                if ((clinic?.name ?? '').isNotEmpty)
                  InfoLine(label: l10n.activeClinic, value: clinic!.name),
                InfoLine(
                  label: l10n.speciesLabel,
                  value: speciesLabel(l10n, pet.species),
                ),
                InfoLine(
                  label: l10n.sexLabel,
                  value: petSexLabel(l10n, pet.sex),
                ),
                InfoLine(label: l10n.tutorLabel, value: owner?.name ?? ''),
                if ((owner?.phone ?? '').isNotEmpty)
                  InfoLine(label: l10n.ownerPhone, value: owner!.phone),
                if (latestWeight != null)
                  InfoLine(
                    label: l10n.careWeight,
                    value:
                        '${latestWeight.kilograms} kg · ${clinicDate(latestWeight.recordedAt)}',
                  ),
              ],
            ),
          ),
          const SizedBox(height: 12),
          AllergyPanel(pet: pet),
          const SizedBox(height: 12),
          PageSection(
            title: l10n.vaccinations,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                if (repo.vaccinationsForPet(pet.id).isEmpty)
                  Text(l10n.noVaccinations),
                for (final shot in repo.vaccinationsForPet(pet.id))
                  Padding(
                    padding: const EdgeInsets.only(bottom: 8),
                    child: Text(
                      _line(
                        l10n.nextDueShort,
                        shot.productName,
                        shot.appliedAt,
                        shot.nextDueAt,
                        l10n.careNoDue,
                      ),
                    ),
                  ),
              ],
            ),
          ),
          const SizedBox(height: 12),
          PageSection(
            title: l10n.dewormings,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                if (repo.dewormingsForPet(pet.id).isEmpty)
                  Text(l10n.noDewormings),
                for (final dose in repo.dewormingsForPet(pet.id))
                  Padding(
                    padding: const EdgeInsets.only(bottom: 8),
                    child: Text(
                      _line(
                        l10n.nextDueShort,
                        dose.productName,
                        dose.appliedAt,
                        dose.nextDueAt,
                        l10n.careNoDue,
                      ),
                    ),
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  String _line(
    String nextLabel,
    String product,
    DateTime? appliedAt,
    DateTime? nextDueAt,
    String noDue,
  ) {
    final applied = appliedAt == null ? '' : clinicDate(appliedAt);
    if (nextDueAt == null) return '$product · $applied · $noDue';
    return '$product · $applied · $nextLabel ${clinicDate(nextDueAt)}';
  }
}
