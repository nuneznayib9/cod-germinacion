import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../shared/clinic_widgets.dart';
import '../domain/study_catalog.dart';
import 'scheme_view.dart';
import 'study_labels.dart';

class StudyHabitatsScreen extends StatelessWidget {
  const StudyHabitatsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.studyHabitatsTitle),
        leading: IconButton(
          tooltip: l10n.studyBackIndex,
          onPressed: () => context.go('/study'),
          icon: const Icon(Icons.arrow_back),
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Text(l10n.studyHabitatsIntro),
          for (final habitat in StudyHabitat.values) ...[
            const SizedBox(height: 16),
            Text(
              studyHabitatName(l10n, habitat),
              style: Theme.of(context).textTheme.titleMedium,
            ),
            if (habitat == StudyHabitat.landAndWater) ...[
              const SizedBox(height: 4),
              Text(l10n.studyHabitatTurtleNote),
            ],
            const SizedBox(height: 8),
            for (final animal in StudyCatalog.animalsIn(habitat))
              Card(
                child: ListTile(
                  title: Text(studyAnimalName(l10n, animal)),
                  subtitle: Text(studyHabitatAnatomy(l10n, animal)),
                  trailing: Icon(
                    Icons.chevron_right,
                    color: studyTone(animal).accent,
                  ),
                  onTap: () => context.push('/study/${animal.slug}'),
                ),
              ),
          ],
          const SizedBox(height: 8),
          TextButton(
            onPressed: () => context.go('/study'),
            child: Text(l10n.studyBackIndex),
          ),
        ],
      ),
    );
  }
}
