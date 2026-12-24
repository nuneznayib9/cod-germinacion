import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:go_router/go_router.dart';

import '../../../core/theme/clinical_theme.dart';
import '../../../shared/clinic_widgets.dart';
import '../domain/study_catalog.dart';
import '../domain/study_plates.dart';
import 'study_animal_screen.dart';
import 'study_labels.dart';

class StudyPlateScreen extends StatelessWidget {
  const StudyPlateScreen({
    super.key,
    required this.animalId,
    required this.plateId,
  });

  final String animalId;
  final String plateId;

  @override
  Widget build(BuildContext context) {
    final animal = StudyAnimal.tryParse(animalId);
    final plate = StudyPlate.tryParse(plateId);
    if (animal == null ||
        plate == null ||
        !StudyPlates.available(animal, plate)) {
      return const StudyMissingScreen();
    }
    final l10n = context.l10n;
    final name = studyAnimalName(l10n, animal);
    final title = studyPlateTitle(l10n, plate);
    final guide = StudyPlates.guide(animal, plate);
    final asset = StudyPlates.asset(animal, plate);
    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.studyHeading(name, title)),
        leading: IconButton(
          tooltip: l10n.studyBackAnimal(name),
          onPressed: () => context.go('/study/${animal.slug}'),
          icon: const Icon(Icons.arrow_back),
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          _StudyPlateFigure(asset: asset, hint: l10n.studyPlateHint),
          const SizedBox(height: 20),
          Text(
            l10n.studyPlateGuide,
            style: Theme.of(context).textTheme.titleMedium,
          ),
          const SizedBox(height: 8),
          for (final item in guide) ...[
            Text(item.name, style: Theme.of(context).textTheme.titleSmall),
            const SizedBox(height: 2),
            Text(item.line),
            const SizedBox(height: 12),
          ],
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

/// Muestra el PNG con zoom. Si el asset no está en el bundle, no deja un recuadro vacío.
class _StudyPlateFigure extends StatefulWidget {
  const _StudyPlateFigure({required this.asset, required this.hint});

  final String asset;
  final String hint;

  @override
  State<_StudyPlateFigure> createState() => _StudyPlateFigureState();
}

class _StudyPlateFigureState extends State<_StudyPlateFigure> {
  late final Future<bool> _present = _assetPresent(widget.asset);

  static Future<bool> _assetPresent(String asset) async {
    try {
      await rootBundle.load(asset);
      return true;
    } catch (_) {
      return false;
    }
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<bool>(
      future: _present,
      builder: (context, snapshot) {
        if (snapshot.data != true) return const SizedBox.shrink();
        return Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(widget.hint),
            const SizedBox(height: 12),
            ClipRRect(
              borderRadius: BorderRadius.circular(ClinicalTheme.radius),
              child: ColoredBox(
                color: ClinicalTheme.surface,
                child: LayoutBuilder(
                  builder: (context, constraints) {
                    final width = constraints.maxWidth;
                    return SizedBox(
                      width: width,
                      height: width * 9 / 16,
                      child: InteractiveViewer(
                        minScale: 1,
                        maxScale: 4,
                        child: Image.asset(
                          widget.asset,
                          width: width,
                          fit: BoxFit.contain,
                          errorBuilder: (context, error, stackTrace) =>
                              const SizedBox.shrink(),
                        ),
                      ),
                    );
                  },
                ),
              ),
            ),
          ],
        );
      },
    );
  }
}
