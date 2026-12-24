import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../core/theme/clinical_theme.dart';
import '../../../shared/clinic_art.dart';
import '../../../shared/clinic_widgets.dart';
import '../domain/study_catalog.dart';
import 'scheme_view.dart';
import 'study_labels.dart';

class StudyIndexScreen extends StatelessWidget {
  const StudyIndexScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.studyTitle),
        leading: IconButton(
          tooltip: l10n.appTitle,
          onPressed: () => context.go('/home'),
          icon: const Icon(Icons.arrow_back),
        ),
      ),
      body: PageBody(
        children: [
          PageHero(
            asset: ClinicArt.study,
            title: l10n.studyTitle,
            subtitle: l10n.studyIntro,
          ),
          const SizedBox(height: 16),
          Card(
            child: ListTile(
              title: Text(l10n.studyHabitatsTitle),
              subtitle: Text(l10n.studyHabitatsBlurb),
              trailing: Icon(Icons.park_outlined, color: ClinicalTheme.accent),
              onTap: () => context.push('/study/habitats'),
            ),
          ),
          const SizedBox(height: 8),
          for (final animal in StudyAnimal.values) ...[
            _AnimalCard(animal: animal),
            const SizedBox(height: 8),
          ],
        ],
      ),
    );
  }
}

class _AnimalCard extends StatelessWidget {
  const _AnimalCard({required this.animal});

  final StudyAnimal animal;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final tone = studyTone(animal);
    return Card(
      child: InkWell(
        borderRadius: BorderRadius.circular(ClinicalTheme.radius),
        onTap: () => context.push('/study/${animal.slug}'),
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Row(
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(8),
                child: ColoredBox(
                  color: ClinicalTheme.paper,
                  child: Image.asset(
                    ClinicArt.studyAnimal(animal.slug),
                    width: 88,
                    height: 88,
                    fit: BoxFit.contain,
                  ),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      studyAnimalName(l10n, animal),
                      style: Theme.of(context).textTheme.titleMedium,
                    ),
                    const SizedBox(height: 2),
                    Text(studyAnimalBlurb(l10n, animal)),
                  ],
                ),
              ),
              Icon(Icons.chevron_right, color: tone.accent),
            ],
          ),
        ),
      ),
    );
  }
}
