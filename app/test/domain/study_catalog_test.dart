import 'package:clinica_veterinaria/features/study/domain/study_catalog.dart';
import 'package:clinica_veterinaria/features/study/domain/study_plates.dart';
import 'package:clinica_veterinaria/features/study/ui/study_labels.dart';
import 'package:clinica_veterinaria/features/study/ui/study_schemes.dart';
import 'package:clinica_veterinaria/l10n/gen/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('una lámina de estudio solo abre si el nombre existe', () {
    expect(StudyPlate.tryParse('gineco_frente'), StudyPlate.gynecoFront);
    expect(StudyPlate.tryParse('no-existe'), isNull);
  });

  test('cada especie tiene huesos y la tortuga incluye el caparazón', () {
    for (final animal in StudyAnimal.values) {
      for (final system in StudySystem.values) {
        final parts = StudyCatalog.parts(animal, system);
        expect(parts, isNotEmpty, reason: '${animal.slug} ${system.slug}');
        final ids = parts.map((part) => part.id).toList();
        expect(ids.toSet().length, ids.length, reason: animal.slug);
        final marks = StudySchemes.of(
          animal,
          system,
        ).marks.map((mark) => mark.id);
        expect(
          marks.toSet(),
          ids.toSet(),
          reason: '${animal.slug} ${system.slug}',
        );
        expect(marks.length, ids.length);
      }
    }

    final turtle = _ids(StudyAnimal.turtle, StudySystem.skeletal);
    expect(
      turtle,
      containsAll(['carapace', 'plastron', 'anapsidSkull', 'manusDigits']),
    );
    expect(turtle, isNot(contains('cannonMc3')));

    final horse = StudyCatalog.parts(StudyAnimal.horse, StudySystem.skeletal);
    expect(
      horse.map((part) => part.id),
      containsAll([
        'cannonMc3',
        'hock',
        'noClavicle',
        'radiusUlnaFused',
        'coffin',
      ]),
    );
    expect(
      horse.singleWhere((part) => part.id == 'noClavicle').absence,
      isTrue,
    );
    expect(horse.map((part) => part.id), isNot(contains('vestigialClavicle')));

    expect(
      _ids(StudyAnimal.dog, StudySystem.skeletal),
      containsAll(['radius', 'ulna', 'coxal']),
    );
    expect(
      _ids(StudyAnimal.dog, StudySystem.skeletal),
      isNot(contains('cannonMc3')),
    );
    expect(
      _ids(StudyAnimal.dog, StudySystem.skeletal),
      isNot(contains('vestigialClavicle')),
    );
    expect(
      _ids(StudyAnimal.cat, StudySystem.skeletal),
      contains('vestigialClavicle'),
    );
    expect(
      _ids(StudyAnimal.rabbit, StudySystem.skeletal),
      containsAll(['incisors', 'largeTibia', 'fibulaPartial', 'longPelvis']),
    );
    expect(
      _ids(StudyAnimal.caiman, StudySystem.skeletal),
      containsAll([
        'osteoderms',
        'gastralia',
        'caudalVertebrae',
        'elongatedSkull',
      ]),
    );

    expect(StudyCatalog.axialCount(StudyAnimal.horse), StudyCatalog.horseAxial);
    expect(StudyCatalog.horseAxial.cervical, 7);
    expect(StudyCatalog.horseAxial.thoracic, 18);
    expect(StudyCatalog.horseAxial.lumbar, 6);
    expect(StudyCatalog.horseAxial.sacral, 5);
    expect(StudyCatalog.axialCount(StudyAnimal.dog), StudyCatalog.dogAxial);
    expect(StudyCatalog.dogAxial.thoracic, 13);
    expect(StudyCatalog.dogAxial.lumbar, 7);
    expect(StudyCatalog.dogAxial.sacral, isNull);
    expect(StudyCatalog.axialCount(StudyAnimal.cat), StudyCatalog.catAxial);
    expect(StudyCatalog.catAxial.thoracic, 13);
    expect(StudyCatalog.catAxial.lumbar, 7);
    expect(
      StudyCatalog.axialCount(StudyAnimal.rabbit),
      StudyCatalog.rabbitAxial,
    );
    expect(StudyCatalog.rabbitAxial.thoracic, 12);
    expect(StudyCatalog.rabbitAxial.lumbar, 7);
    expect(StudyCatalog.axialCount(StudyAnimal.turtle), isNull);
    expect(StudyCatalog.axialCount(StudyAnimal.caiman), isNull);

    expect(
      _ids(StudyAnimal.horse, StudySystem.digestive),
      containsAll(['smallStomach', 'largeCecum']),
    );
    expect(
      _ids(StudyAnimal.rabbit, StudySystem.digestive),
      contains('hugeCecum'),
    );
    expect(
      _ids(StudyAnimal.dog, StudySystem.digestive),
      contains('simpleStomach'),
    );
    expect(
      _ids(StudyAnimal.turtle, StudySystem.circulatory),
      contains('ventricle'),
    );
    expect(
      _ids(StudyAnimal.turtle, StudySystem.circulatory),
      isNot(contains('leftVentricle')),
    );
    expect(
      _ids(StudyAnimal.caiman, StudySystem.circulatory),
      contains('panizza'),
    );
    expect(
      StudyCatalog.parts(
        StudyAnimal.caiman,
        StudySystem.urinary,
      ).singleWhere((part) => part.id == 'noBladder').absence,
      isTrue,
    );
    expect(
      StudyCatalog.parts(
        StudyAnimal.turtle,
        StudySystem.respiratory,
      ).singleWhere((part) => part.id == 'noDiaphragm').absence,
      isTrue,
    );

    expect(StudyAnimal.tryParse('loro'), StudyAnimal.parrot);
    expect(StudyAnimal.tryParse('pato'), StudyAnimal.duck);
    expect(StudyAnimal.tryParse('tigre'), StudyAnimal.tiger);
    expect(_ids(StudyAnimal.parrot, StudySystem.skeletal), contains('keel'));
    expect(_ids(StudyAnimal.duck, StudySystem.skeletal), contains('keel'));
    expect(
      _ids(StudyAnimal.duck, StudySystem.skeletal),
      contains('webMembrane'),
    );
    expect(
      _ids(StudyAnimal.parrot, StudySystem.skeletal),
      isNot(contains('webMembrane')),
    );
    expect(
      _ids(StudyAnimal.tiger, StudySystem.skeletal),
      contains('largeCanines'),
    );
    expect(StudyCatalog.axialCount(StudyAnimal.parrot), isNull);
    expect(StudyCatalog.axialCount(StudyAnimal.duck), isNull);
    expect(StudyCatalog.tigerAxial.cervical, 7);
    expect(StudyCatalog.tigerAxial.thoracic, 13);
    expect(StudyCatalog.tigerAxial.lumbar, 7);

    final seen = <StudyAnimal>{};
    for (final habitat in StudyHabitat.values) {
      for (final animal in StudyCatalog.animalsIn(habitat)) {
        expect(seen.add(animal), isTrue, reason: animal.slug);
        expect(StudyCatalog.habitatOf(animal), habitat);
      }
    }
    expect(seen, StudyAnimal.values.toSet());
    expect(
      StudyCatalog.animalsIn(StudyHabitat.wetland),
      isNot(contains(StudyAnimal.turtle)),
    );

    for (final animal in StudyAnimal.values) {
      for (final plate in StudyPlates.forAnimal(animal)) {
        expect(StudyPlates.guide(animal, plate), isNotEmpty);
        expect(StudyPlates.asset(animal, plate), endsWith('.png'));
      }
      expect(
        StudyPlates.asset(animal, StudyPlate.teethFront),
        'assets/estudio/${animal.slug}_dientes_frente.png',
      );
      expect(
        StudyPlates.asset(animal, StudyPlate.teethSide),
        'assets/estudio/${animal.slug}_dientes_lateral.png',
      );
      if (animal == StudyAnimal.bull) {
        expect(
          StudyPlates.forAnimal(animal),
          isNot(contains(StudyPlate.gynecoFront)),
        );
        expect(StudyPlates.available(animal, StudyPlate.gynecoSide), isFalse);
      } else {
        expect(
          StudyPlates.asset(animal, StudyPlate.gynecoFront),
          'assets/estudio/${animal.slug}_gineco_frente.png',
        );
        expect(
          StudyPlates.asset(animal, StudyPlate.gynecoSide),
          'assets/estudio/${animal.slug}_gineco_lateral.png',
        );
      }
    }
    expect(
      StudyPlates.guide(
        StudyAnimal.rabbit,
        StudyPlate.gynecoFront,
      ).map((line) => line.line).join(' '),
      contains('No hay cuerpo uterino'),
    );
    expect(
      StudyPlates.guide(
        StudyAnimal.hen,
        StudyPlate.gynecoFront,
      ).map((line) => line.line).join(' '),
      contains('ovario izquierdo'),
    );
    expect(
      StudyPlates.guide(
        StudyAnimal.parrot,
        StudyPlate.skeleton,
      ).map((line) => line.name).join(' '),
      contains('Quilla'),
    );
    expect(
      StudyPlates.guide(
        StudyAnimal.tiger,
        StudyPlate.skeleton,
      ).map((line) => line.name).join(' '),
      contains('Caninos'),
    );
  });

  testWidgets('los nombres de estudio salen en español', (tester) async {
    final l10n = await _spanish(tester);
    expect(l10n.studyTitle, 'Estudio');
    for (final animal in StudyAnimal.values) {
      expect(studyAnimalName(l10n, animal).trim(), isNotEmpty);
      for (final system in StudySystem.values) {
        expect(studyNote(l10n, animal, system).trim().length, greaterThan(10));
        for (final part in StudyCatalog.parts(animal, system)) {
          final name = studyPartName(l10n, animal, part.id);
          expect(name.trim(), isNotEmpty);
          expect(name, isNot(part.id));
        }
      }
    }
    expect(studyPartName(l10n, StudyAnimal.horse, 'cervical'), contains('7'));
    expect(studyPartName(l10n, StudyAnimal.horse, 'thoracic'), contains('18'));
    expect(studyPartName(l10n, StudyAnimal.horse, 'sacral'), contains('5'));
    expect(studyPartName(l10n, StudyAnimal.dog, 'thoracic'), contains('13'));
    expect(studyPartName(l10n, StudyAnimal.rabbit, 'lumbar'), contains('7'));
    expect(
      studyPartName(l10n, StudyAnimal.turtle, 'cervical'),
      isNot(contains('7')),
    );
    expect(studyPartName(l10n, StudyAnimal.turtle, 'carapace'), 'Espaldar');
    expect(
      studyPlateTitle(l10n, StudyPlate.gynecoFront),
      'Ginecología, de frente',
    );
    expect(
      studyPlateTitle(l10n, StudyPlate.gynecoSide),
      'Ginecología, de lado',
    );
    expect(studyAnimalName(l10n, StudyAnimal.parrot), 'Loro');
    expect(studyAnimalName(l10n, StudyAnimal.duck), 'Pato');
    expect(studyAnimalName(l10n, StudyAnimal.tiger), 'Tigre');
    expect(studyPartName(l10n, StudyAnimal.parrot, 'keel'), 'Quilla');
    expect(
      studyPartName(l10n, StudyAnimal.tiger, 'largeCanines'),
      'Caninos grandes',
    );
    expect(
      studyPartName(l10n, StudyAnimal.parrot, 'cervical'),
      isNot(contains('7')),
    );
  });
}

Set<String> _ids(StudyAnimal animal, StudySystem system) {
  return StudyCatalog.parts(animal, system).map((part) => part.id).toSet();
}

Future<AppLocalizations> _spanish(WidgetTester tester) async {
  late AppLocalizations l10n;
  await tester.pumpWidget(
    MaterialApp(
      locale: const Locale('es'),
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      home: Builder(
        builder: (context) {
          l10n = AppLocalizations.of(context);
          return const SizedBox.shrink();
        },
      ),
    ),
  );
  return l10n;
}
