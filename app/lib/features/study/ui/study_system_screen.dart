import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../core/theme/clinical_theme.dart';
import '../../../shared/clinic_widgets.dart';
import '../domain/study_catalog.dart';
import 'scheme_view.dart';
import 'study_animal_screen.dart';
import 'study_labels.dart';

class StudySystemScreen extends StatelessWidget {
  const StudySystemScreen({
    super.key,
    required this.animalId,
    required this.systemId,
  });

  final String animalId;
  final String systemId;

  @override
  Widget build(BuildContext context) {
    final animal = StudyAnimal.tryParse(animalId);
    final system = StudySystem.tryParse(systemId);
    if (animal == null || system == null) return const StudyMissingScreen();
    final l10n = context.l10n;
    final tone = studyTone(animal);
    final name = studyAnimalName(l10n, animal);
    final systemName = studySystemName(l10n, system);
    final parts = StudyCatalog.parts(animal, system);
    final axial = StudyCatalog.axialCount(animal);
    final lines = <Widget>[];
    StudyRegion? previous;
    for (final part in parts) {
      if (previous != part.region) {
        previous = part.region;
        lines.add(const SizedBox(height: 10));
        lines.add(
          Text(
            studyRegionName(l10n, part.region),
            style: Theme.of(context).textTheme.titleSmall
                ?.copyWith(color: tone.accent),
          ),
        );
      }
      lines.add(
        Text(
          studyPartName(l10n, animal, part.id),
          style: TextStyle(
            color: part.absence ? ClinicalTheme.alert : null,
            fontWeight: part.absence ? FontWeight.w700 : null,
          ),
        ),
      );
    }
    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.studyHeading(name, systemName)),
        leading: IconButton(
          tooltip: l10n.studyBackAnimal(name),
          onPressed: () => context.go('/study/${animal.slug}'),
          icon: const Icon(Icons.arrow_back),
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Text(studyNote(l10n, animal, system)),
          const SizedBox(height: 8),
          if (system == StudySystem.skeletal && axial != null)
            Text(
              axial.sacral == null
                  ? l10n.axialFormula(
                      axial.cervical,
                      axial.thoracic,
                      axial.lumbar,
                    )
                  : l10n.axialFormulaSacral(
                      axial.cervical,
                      axial.thoracic,
                      axial.lumbar,
                      axial.sacral!,
                    ),
              style: Theme.of(context).textTheme.titleSmall,
            ),
          if (system == StudySystem.skeletal && axial == null)
            Text(l10n.axialUncounted),
          if (system == StudySystem.reproductive) ...[
            const SizedBox(height: 8),
            Row(
              children: [
                Expanded(child: Text(l10n.studyMale)),
                Expanded(
                  child: Text(l10n.studyFemale, textAlign: TextAlign.right),
                ),
              ],
            ),
          ],
          const SizedBox(height: 16),
          Text(
            l10n.studyStructures,
            style: Theme.of(context).textTheme.titleMedium,
          ),
          ...lines,
          const SizedBox(height: 12),
          TextButton(
            onPressed: () => context.go('/study/${animal.slug}'),
            child: Text(l10n.studyBackAnimal(name)),
          ),
          TextButton(
            onPressed: () => context.go('/study'),
            child: Text(l10n.studyBackIndex),
          ),
        ],
      ),
    );
  }
}
