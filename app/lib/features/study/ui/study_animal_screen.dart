import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../core/theme/clinical_theme.dart';
import '../../../shared/clinic_art.dart';
import '../../../shared/clinic_widgets.dart';
import '../domain/study_catalog.dart';
import '../domain/study_plates.dart';
import 'scheme_view.dart';
import 'study_labels.dart';

class StudyAnimalScreen extends StatelessWidget {
  const StudyAnimalScreen({super.key, required this.animalId});

  final String animalId;

  @override
  Widget build(BuildContext context) {
    final animal = StudyAnimal.tryParse(animalId);
    if (animal == null) return const StudyMissingScreen();
    final l10n = context.l10n;
    final tone = studyTone(animal);
    final name = studyAnimalName(l10n, animal);
    return Scaffold(
      appBar: AppBar(
        title: Text(name),
        leading: IconButton(
          tooltip: l10n.studyBackIndex,
          onPressed: () => context.go('/study'),
          icon: const Icon(Icons.arrow_back),
        ),
      ),
      body: PageBody(
        children: [
          PageHero(
            asset: ClinicArt.studyAnimal(animal.slug),
            title: name,
            subtitle: studyAnimalBlurb(l10n, animal),
          ),
          const SizedBox(height: 12),
          const SizedBox(height: 8),
          Text(
            l10n.studyHabitatSentence(
              studyHabitatName(l10n, StudyCatalog.habitatOf(animal)),
              studyHabitatAnatomy(l10n, animal),
            ),
          ),
          const SizedBox(height: 16),
          for (final plate in StudyPlates.forAnimal(animal)) ...[
            Text(
              studyPlateTitle(l10n, plate),
              style: Theme.of(context).textTheme.titleMedium,
            ),
            const SizedBox(height: 8),
            InkWell(
              onTap: () => context.push('/study/${animal.slug}/${plate.slug}'),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(ClinicalTheme.radius),
                child: Image.asset(
                  StudyPlates.asset(animal, plate),
                  width: double.infinity,
                  fit: BoxFit.fitWidth,
                  errorBuilder: (context, error, stackTrace) =>
                      const SizedBox(height: 180),
                ),
              ),
            ),
            Align(
              alignment: Alignment.centerLeft,
              child: TextButton(
                onPressed: () =>
                    context.push('/study/${animal.slug}/${plate.slug}'),
                child: Text(l10n.studyOpenPlate),
              ),
            ),
          ],
          Text(
            l10n.studyWrittenSystems,
            style: Theme.of(context).textTheme.titleMedium,
          ),
          const SizedBox(height: 8),
          for (final system in _writtenSystems) ...[
            Card(
              child: ListTile(
                title: Text(studySystemName(l10n, system)),
                subtitle: Text(studyNote(l10n, animal, system)),
                trailing: Icon(Icons.chevron_right, color: tone.accent),
                onTap: () =>
                    context.push('/study/${animal.slug}/${system.slug}'),
              ),
            ),
            const SizedBox(height: 8),
          ],
          TextButton(
            onPressed: () => context.go('/study'),
            child: Text(l10n.studyBackIndex),
          ),
        ],
      ),
    );
  }
}

const _writtenSystems = <StudySystem>[
  StudySystem.muscular,
  StudySystem.urinary,
  StudySystem.nervous,
  StudySystem.reproductive,
];

class StudyMissingScreen extends StatelessWidget {
  const StudyMissingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return Scaffold(
      appBar: AppBar(title: Text(l10n.studyTitle)),
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(l10n.studyMissing),
            TextButton(
              onPressed: () => context.go('/study'),
              child: Text(l10n.studyBackIndex),
            ),
          ],
        ),
      ),
    );
  }
}
