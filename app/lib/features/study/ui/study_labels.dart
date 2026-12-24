import '../../../l10n/gen/app_localizations.dart';
import '../domain/study_catalog.dart';
import '../domain/study_plates.dart';

String studyAnimalName(AppLocalizations l10n, StudyAnimal animal) {
  return switch (animal) {
    StudyAnimal.horse => l10n.studyAnimalHorse,
    StudyAnimal.dog => l10n.studyAnimalDog,
    StudyAnimal.turtle => l10n.studyAnimalTurtle,
    StudyAnimal.cat => l10n.studyAnimalCat,
    StudyAnimal.rabbit => l10n.studyAnimalRabbit,
    StudyAnimal.caiman => l10n.studyAnimalCaiman,
    StudyAnimal.parrot => l10n.studyAnimalParrot,
    StudyAnimal.duck => l10n.studyAnimalDuck,
    StudyAnimal.tiger => l10n.studyAnimalTiger,
    StudyAnimal.cow => l10n.studyAnimalCow,
    StudyAnimal.bull => l10n.studyAnimalBull,
    StudyAnimal.sheep => l10n.studyAnimalSheep,
    StudyAnimal.monkey => l10n.studyAnimalMonkey,
    StudyAnimal.pig => l10n.studyAnimalPig,
    StudyAnimal.goat => l10n.studyAnimalGoat,
    StudyAnimal.hen => l10n.studyAnimalHen,
    StudyAnimal.guineaPig => l10n.studyAnimalGuineaPig,
    StudyAnimal.llama => l10n.studyAnimalLlama,
    StudyAnimal.iguana => l10n.studyAnimalIguana,
    StudyAnimal.hamster => l10n.studyAnimalHamster,
  };
}

String studyAnimalBlurb(AppLocalizations l10n, StudyAnimal animal) {
  return switch (animal) {
    StudyAnimal.horse => l10n.studyBlurbHorse,
    StudyAnimal.dog => l10n.studyBlurbDog,
    StudyAnimal.turtle => l10n.studyBlurbTurtle,
    StudyAnimal.cat => l10n.studyBlurbCat,
    StudyAnimal.rabbit => l10n.studyBlurbRabbit,
    StudyAnimal.caiman => l10n.studyBlurbCaiman,
    StudyAnimal.parrot => l10n.studyBlurbParrot,
    StudyAnimal.duck => l10n.studyBlurbDuck,
    StudyAnimal.tiger => l10n.studyBlurbTiger,
    StudyAnimal.cow => l10n.studyBlurbCow,
    StudyAnimal.bull => l10n.studyBlurbBull,
    StudyAnimal.sheep => l10n.studyBlurbSheep,
    StudyAnimal.monkey => l10n.studyBlurbMonkey,
    StudyAnimal.pig => l10n.studyBlurbPig,
    StudyAnimal.goat => l10n.studyBlurbGoat,
    StudyAnimal.hen => l10n.studyBlurbHen,
    StudyAnimal.guineaPig => l10n.studyBlurbGuineaPig,
    StudyAnimal.llama => l10n.studyBlurbLlama,
    StudyAnimal.iguana => l10n.studyBlurbIguana,
    StudyAnimal.hamster => l10n.studyBlurbHamster,
  };
}

String studyHabitatName(AppLocalizations l10n, StudyHabitat habitat) {
  return switch (habitat) {
    StudyHabitat.domestic => l10n.studyHabitatDomestic,
    StudyHabitat.wetland => l10n.studyHabitatWetland,
    StudyHabitat.landAndWater => l10n.studyHabitatLandWater,
    StudyHabitat.jungle => l10n.studyHabitatJungle,
  };
}

String studyHabitatAnatomy(AppLocalizations l10n, StudyAnimal animal) {
  return switch (animal) {
    StudyAnimal.horse => l10n.studyHabitatHorse,
    StudyAnimal.dog => l10n.studyHabitatDog,
    StudyAnimal.cat => l10n.studyHabitatCat,
    StudyAnimal.rabbit => l10n.studyHabitatRabbit,
    StudyAnimal.turtle => l10n.studyHabitatTurtle,
    StudyAnimal.caiman => l10n.studyHabitatCaiman,
    StudyAnimal.parrot => l10n.studyHabitatParrot,
    StudyAnimal.duck => l10n.studyHabitatDuck,
    StudyAnimal.tiger => l10n.studyHabitatTiger,
    StudyAnimal.cow => l10n.studyHabitatCow,
    StudyAnimal.bull => l10n.studyHabitatBull,
    StudyAnimal.sheep => l10n.studyHabitatSheep,
    StudyAnimal.monkey => l10n.studyHabitatMonkey,
    StudyAnimal.pig => l10n.studyHabitatPig,
    StudyAnimal.goat => l10n.studyHabitatGoat,
    StudyAnimal.hen => l10n.studyHabitatHen,
    StudyAnimal.guineaPig => l10n.studyHabitatGuineaPig,
    StudyAnimal.llama => l10n.studyHabitatLlama,
    StudyAnimal.iguana => l10n.studyHabitatIguana,
    StudyAnimal.hamster => l10n.studyHabitatHamster,
  };
}

String studyPlateTitle(AppLocalizations l10n, StudyPlate plate) {
  return switch (plate) {
    StudyPlate.body => l10n.studyPlateBody,
    StudyPlate.skeleton => l10n.studyPlateSkeleton,
    StudyPlate.organs => l10n.studyPlateOrgans,
    StudyPlate.teethFront => l10n.studyPlateTeethFront,
    StudyPlate.teethSide => l10n.studyPlateTeethSide,
    StudyPlate.gynecoFront => l10n.studyPlateGynecoFront,
    StudyPlate.gynecoSide => l10n.studyPlateGynecoSide,
  };
}

String studySystemName(AppLocalizations l10n, StudySystem system) {
  return switch (system) {
    StudySystem.skeletal => l10n.studySystemSkeletal,
    StudySystem.muscular => l10n.studySystemMuscular,
    StudySystem.digestive => l10n.studySystemDigestive,
    StudySystem.respiratory => l10n.studySystemRespiratory,
    StudySystem.circulatory => l10n.studySystemCirculatory,
    StudySystem.urinary => l10n.studySystemUrinary,
    StudySystem.nervous => l10n.studySystemNervous,
    StudySystem.reproductive => l10n.studySystemReproductive,
  };
}

String studyRegionName(AppLocalizations l10n, StudyRegion region) {
  return switch (region) {
    StudyRegion.head => l10n.studyRegionHead,
    StudyRegion.axial => l10n.studyRegionAxial,
    StudyRegion.forelimb => l10n.studyRegionFore,
    StudyRegion.hindlimb => l10n.studyRegionHind,
    StudyRegion.shell => l10n.studyRegionShell,
    StudyRegion.tail => l10n.studyRegionTail,
    StudyRegion.viscera => l10n.studyRegionViscera,
    StudyRegion.male => l10n.studyRegionMale,
    StudyRegion.female => l10n.studyRegionFemale,
  };
}

String studyNote(
  AppLocalizations l10n,
  StudyAnimal animal,
  StudySystem system,
) {
  return switch ((animal, system)) {
    (StudyAnimal.horse, StudySystem.skeletal) => l10n.noteHorseSkeletal,
    (StudyAnimal.horse, StudySystem.muscular) => l10n.noteHorseMuscular,
    (StudyAnimal.horse, StudySystem.digestive) => l10n.noteHorseDigestive,
    (StudyAnimal.horse, StudySystem.respiratory) => l10n.noteHorseRespiratory,
    (StudyAnimal.horse, StudySystem.circulatory) => l10n.noteHorseCirculatory,
    (StudyAnimal.horse, StudySystem.urinary) => l10n.noteHorseUrinary,
    (StudyAnimal.horse, StudySystem.nervous) => l10n.noteHorseNervous,
    (StudyAnimal.horse, StudySystem.reproductive) => l10n.noteHorseReproductive,
    (StudyAnimal.dog, StudySystem.skeletal) => l10n.noteDogSkeletal,
    (StudyAnimal.dog, StudySystem.muscular) => l10n.noteDogMuscular,
    (StudyAnimal.dog, StudySystem.digestive) => l10n.noteDogDigestive,
    (StudyAnimal.dog, StudySystem.respiratory) => l10n.noteDogRespiratory,
    (StudyAnimal.dog, StudySystem.circulatory) => l10n.noteDogCirculatory,
    (StudyAnimal.dog, StudySystem.urinary) => l10n.noteDogUrinary,
    (StudyAnimal.dog, StudySystem.nervous) => l10n.noteDogNervous,
    (StudyAnimal.dog, StudySystem.reproductive) => l10n.noteDogReproductive,
    (StudyAnimal.cat, StudySystem.skeletal) => l10n.noteCatSkeletal,
    (StudyAnimal.cat, StudySystem.muscular) => l10n.noteCatMuscular,
    (StudyAnimal.cat, StudySystem.digestive) => l10n.noteCatDigestive,
    (StudyAnimal.cat, StudySystem.respiratory) => l10n.noteCatRespiratory,
    (StudyAnimal.cat, StudySystem.circulatory) => l10n.noteCatCirculatory,
    (StudyAnimal.cat, StudySystem.urinary) => l10n.noteCatUrinary,
    (StudyAnimal.cat, StudySystem.nervous) => l10n.noteCatNervous,
    (StudyAnimal.cat, StudySystem.reproductive) => l10n.noteCatReproductive,
    (StudyAnimal.rabbit, StudySystem.skeletal) => l10n.noteRabbitSkeletal,
    (StudyAnimal.rabbit, StudySystem.muscular) => l10n.noteRabbitMuscular,
    (StudyAnimal.rabbit, StudySystem.digestive) => l10n.noteRabbitDigestive,
    (StudyAnimal.rabbit, StudySystem.respiratory) => l10n.noteRabbitRespiratory,
    (StudyAnimal.rabbit, StudySystem.circulatory) => l10n.noteRabbitCirculatory,
    (StudyAnimal.rabbit, StudySystem.urinary) => l10n.noteRabbitUrinary,
    (StudyAnimal.rabbit, StudySystem.nervous) => l10n.noteRabbitNervous,
    (StudyAnimal.rabbit, StudySystem.reproductive) =>
      l10n.noteRabbitReproductive,
    (StudyAnimal.turtle, StudySystem.skeletal) => l10n.noteTurtleSkeletal,
    (StudyAnimal.turtle, StudySystem.muscular) => l10n.noteTurtleMuscular,
    (StudyAnimal.turtle, StudySystem.digestive) => l10n.noteTurtleDigestive,
    (StudyAnimal.turtle, StudySystem.respiratory) => l10n.noteTurtleRespiratory,
    (StudyAnimal.turtle, StudySystem.circulatory) => l10n.noteTurtleCirculatory,
    (StudyAnimal.turtle, StudySystem.urinary) => l10n.noteTurtleUrinary,
    (StudyAnimal.turtle, StudySystem.nervous) => l10n.noteTurtleNervous,
    (StudyAnimal.turtle, StudySystem.reproductive) =>
      l10n.noteTurtleReproductive,
    (StudyAnimal.caiman, StudySystem.skeletal) => l10n.noteCaimanSkeletal,
    (StudyAnimal.caiman, StudySystem.muscular) => l10n.noteCaimanMuscular,
    (StudyAnimal.caiman, StudySystem.digestive) => l10n.noteCaimanDigestive,
    (StudyAnimal.caiman, StudySystem.respiratory) => l10n.noteCaimanRespiratory,
    (StudyAnimal.caiman, StudySystem.circulatory) => l10n.noteCaimanCirculatory,
    (StudyAnimal.caiman, StudySystem.urinary) => l10n.noteCaimanUrinary,
    (StudyAnimal.caiman, StudySystem.nervous) => l10n.noteCaimanNervous,
    (StudyAnimal.caiman, StudySystem.reproductive) =>
      l10n.noteCaimanReproductive,
    (StudyAnimal.parrot, StudySystem.skeletal) => l10n.noteParrotSkeletal,
    (StudyAnimal.parrot, StudySystem.muscular) => l10n.noteParrotMuscular,
    (StudyAnimal.parrot, StudySystem.digestive) => l10n.noteParrotDigestive,
    (StudyAnimal.parrot, StudySystem.respiratory) => l10n.noteParrotRespiratory,
    (StudyAnimal.parrot, StudySystem.circulatory) => l10n.noteParrotCirculatory,
    (StudyAnimal.parrot, StudySystem.urinary) => l10n.noteParrotUrinary,
    (StudyAnimal.parrot, StudySystem.nervous) => l10n.noteParrotNervous,
    (StudyAnimal.parrot, StudySystem.reproductive) =>
      l10n.noteParrotReproductive,
    (StudyAnimal.duck, StudySystem.skeletal) => l10n.noteDuckSkeletal,
    (StudyAnimal.duck, StudySystem.muscular) => l10n.noteDuckMuscular,
    (StudyAnimal.duck, StudySystem.digestive) => l10n.noteDuckDigestive,
    (StudyAnimal.duck, StudySystem.respiratory) => l10n.noteDuckRespiratory,
    (StudyAnimal.duck, StudySystem.circulatory) => l10n.noteDuckCirculatory,
    (StudyAnimal.duck, StudySystem.urinary) => l10n.noteDuckUrinary,
    (StudyAnimal.duck, StudySystem.nervous) => l10n.noteDuckNervous,
    (StudyAnimal.duck, StudySystem.reproductive) => l10n.noteDuckReproductive,
    (StudyAnimal.tiger, StudySystem.skeletal) => l10n.noteTigerSkeletal,
    (StudyAnimal.tiger, StudySystem.muscular) => l10n.noteTigerMuscular,
    (StudyAnimal.tiger, StudySystem.digestive) => l10n.noteTigerDigestive,
    (StudyAnimal.tiger, StudySystem.respiratory) => l10n.noteTigerRespiratory,
    (StudyAnimal.tiger, StudySystem.circulatory) => l10n.noteTigerCirculatory,
    (StudyAnimal.tiger, StudySystem.urinary) => l10n.noteTigerUrinary,
    (StudyAnimal.tiger, StudySystem.nervous) => l10n.noteTigerNervous,
    (StudyAnimal.tiger, StudySystem.reproductive) => l10n.noteTigerReproductive,
    (StudyAnimal.cow, StudySystem.skeletal) => l10n.noteCowSkeletal,
    (StudyAnimal.cow, StudySystem.muscular) => l10n.noteCowMuscular,
    (StudyAnimal.cow, StudySystem.digestive) => l10n.noteCowDigestive,
    (StudyAnimal.cow, StudySystem.respiratory) => l10n.noteCowRespiratory,
    (StudyAnimal.cow, StudySystem.circulatory) => l10n.noteCowCirculatory,
    (StudyAnimal.cow, StudySystem.urinary) => l10n.noteCowUrinary,
    (StudyAnimal.cow, StudySystem.nervous) => l10n.noteCowNervous,
    (StudyAnimal.cow, StudySystem.reproductive) => l10n.noteCowReproductive,
    (StudyAnimal.bull, StudySystem.skeletal) => l10n.noteBullSkeletal,
    (StudyAnimal.bull, StudySystem.muscular) => l10n.noteBullMuscular,
    (StudyAnimal.bull, StudySystem.digestive) => l10n.noteBullDigestive,
    (StudyAnimal.bull, StudySystem.respiratory) => l10n.noteBullRespiratory,
    (StudyAnimal.bull, StudySystem.circulatory) => l10n.noteBullCirculatory,
    (StudyAnimal.bull, StudySystem.urinary) => l10n.noteBullUrinary,
    (StudyAnimal.bull, StudySystem.nervous) => l10n.noteBullNervous,
    (StudyAnimal.bull, StudySystem.reproductive) => l10n.noteBullReproductive,
    (StudyAnimal.sheep, StudySystem.skeletal) => l10n.noteSheepSkeletal,
    (StudyAnimal.sheep, StudySystem.muscular) => l10n.noteSheepMuscular,
    (StudyAnimal.sheep, StudySystem.digestive) => l10n.noteSheepDigestive,
    (StudyAnimal.sheep, StudySystem.respiratory) => l10n.noteSheepRespiratory,
    (StudyAnimal.sheep, StudySystem.circulatory) => l10n.noteSheepCirculatory,
    (StudyAnimal.sheep, StudySystem.urinary) => l10n.noteSheepUrinary,
    (StudyAnimal.sheep, StudySystem.nervous) => l10n.noteSheepNervous,
    (StudyAnimal.sheep, StudySystem.reproductive) => l10n.noteSheepReproductive,
    (StudyAnimal.monkey, StudySystem.skeletal) => l10n.noteMonkeySkeletal,
    (StudyAnimal.monkey, StudySystem.muscular) => l10n.noteMonkeyMuscular,
    (StudyAnimal.monkey, StudySystem.digestive) => l10n.noteMonkeyDigestive,
    (StudyAnimal.monkey, StudySystem.respiratory) => l10n.noteMonkeyRespiratory,
    (StudyAnimal.monkey, StudySystem.circulatory) => l10n.noteMonkeyCirculatory,
    (StudyAnimal.monkey, StudySystem.urinary) => l10n.noteMonkeyUrinary,
    (StudyAnimal.monkey, StudySystem.nervous) => l10n.noteMonkeyNervous,
    (StudyAnimal.monkey, StudySystem.reproductive) =>
      l10n.noteMonkeyReproductive,
    (StudyAnimal.pig, StudySystem.skeletal) => l10n.notePigSkeletal,
    (StudyAnimal.pig, StudySystem.muscular) => l10n.notePigMuscular,
    (StudyAnimal.pig, StudySystem.digestive) => l10n.notePigDigestive,
    (StudyAnimal.pig, StudySystem.respiratory) => l10n.notePigRespiratory,
    (StudyAnimal.pig, StudySystem.circulatory) => l10n.notePigCirculatory,
    (StudyAnimal.pig, StudySystem.urinary) => l10n.notePigUrinary,
    (StudyAnimal.pig, StudySystem.nervous) => l10n.notePigNervous,
    (StudyAnimal.pig, StudySystem.reproductive) => l10n.notePigReproductive,
    (StudyAnimal.goat, StudySystem.skeletal) => l10n.noteGoatSkeletal,
    (StudyAnimal.goat, StudySystem.muscular) => l10n.noteGoatMuscular,
    (StudyAnimal.goat, StudySystem.digestive) => l10n.noteGoatDigestive,
    (StudyAnimal.goat, StudySystem.respiratory) => l10n.noteGoatRespiratory,
    (StudyAnimal.goat, StudySystem.circulatory) => l10n.noteGoatCirculatory,
    (StudyAnimal.goat, StudySystem.urinary) => l10n.noteGoatUrinary,
    (StudyAnimal.goat, StudySystem.nervous) => l10n.noteGoatNervous,
    (StudyAnimal.goat, StudySystem.reproductive) => l10n.noteGoatReproductive,
    (StudyAnimal.hen, StudySystem.skeletal) => l10n.noteHenSkeletal,
    (StudyAnimal.hen, StudySystem.muscular) => l10n.noteHenMuscular,
    (StudyAnimal.hen, StudySystem.digestive) => l10n.noteHenDigestive,
    (StudyAnimal.hen, StudySystem.respiratory) => l10n.noteHenRespiratory,
    (StudyAnimal.hen, StudySystem.circulatory) => l10n.noteHenCirculatory,
    (StudyAnimal.hen, StudySystem.urinary) => l10n.noteHenUrinary,
    (StudyAnimal.hen, StudySystem.nervous) => l10n.noteHenNervous,
    (StudyAnimal.hen, StudySystem.reproductive) => l10n.noteHenReproductive,
    (StudyAnimal.guineaPig, StudySystem.skeletal) => l10n.noteGuineaPigSkeletal,
    (StudyAnimal.guineaPig, StudySystem.muscular) => l10n.noteGuineaPigMuscular,
    (StudyAnimal.guineaPig, StudySystem.digestive) =>
      l10n.noteGuineaPigDigestive,
    (StudyAnimal.guineaPig, StudySystem.respiratory) =>
      l10n.noteGuineaPigRespiratory,
    (StudyAnimal.guineaPig, StudySystem.circulatory) =>
      l10n.noteGuineaPigCirculatory,
    (StudyAnimal.guineaPig, StudySystem.urinary) => l10n.noteGuineaPigUrinary,
    (StudyAnimal.guineaPig, StudySystem.nervous) => l10n.noteGuineaPigNervous,
    (StudyAnimal.guineaPig, StudySystem.reproductive) =>
      l10n.noteGuineaPigReproductive,
    (StudyAnimal.llama, StudySystem.skeletal) => l10n.noteLlamaSkeletal,
    (StudyAnimal.llama, StudySystem.muscular) => l10n.noteLlamaMuscular,
    (StudyAnimal.llama, StudySystem.digestive) => l10n.noteLlamaDigestive,
    (StudyAnimal.llama, StudySystem.respiratory) => l10n.noteLlamaRespiratory,
    (StudyAnimal.llama, StudySystem.circulatory) => l10n.noteLlamaCirculatory,
    (StudyAnimal.llama, StudySystem.urinary) => l10n.noteLlamaUrinary,
    (StudyAnimal.llama, StudySystem.nervous) => l10n.noteLlamaNervous,
    (StudyAnimal.llama, StudySystem.reproductive) => l10n.noteLlamaReproductive,
    (StudyAnimal.iguana, StudySystem.skeletal) => l10n.noteIguanaSkeletal,
    (StudyAnimal.iguana, StudySystem.muscular) => l10n.noteIguanaMuscular,
    (StudyAnimal.iguana, StudySystem.digestive) => l10n.noteIguanaDigestive,
    (StudyAnimal.iguana, StudySystem.respiratory) => l10n.noteIguanaRespiratory,
    (StudyAnimal.iguana, StudySystem.circulatory) => l10n.noteIguanaCirculatory,
    (StudyAnimal.iguana, StudySystem.urinary) => l10n.noteIguanaUrinary,
    (StudyAnimal.iguana, StudySystem.nervous) => l10n.noteIguanaNervous,
    (StudyAnimal.iguana, StudySystem.reproductive) =>
      l10n.noteIguanaReproductive,
    (StudyAnimal.hamster, StudySystem.skeletal) => l10n.noteHamsterSkeletal,
    (StudyAnimal.hamster, StudySystem.muscular) => l10n.noteHamsterMuscular,
    (StudyAnimal.hamster, StudySystem.digestive) => l10n.noteHamsterDigestive,
    (StudyAnimal.hamster, StudySystem.respiratory) =>
      l10n.noteHamsterRespiratory,
    (StudyAnimal.hamster, StudySystem.circulatory) =>
      l10n.noteHamsterCirculatory,
    (StudyAnimal.hamster, StudySystem.urinary) => l10n.noteHamsterUrinary,
    (StudyAnimal.hamster, StudySystem.nervous) => l10n.noteHamsterNervous,
    (StudyAnimal.hamster, StudySystem.reproductive) =>
      l10n.noteHamsterReproductive,
  };
}

String studyPartName(AppLocalizations l10n, StudyAnimal animal, String id) {
  final axial = StudyCatalog.axialCount(animal);
  switch (id) {
    case 'cervical':
      final count = axial?.cervical;
      return count == null ? l10n.partCervical : l10n.partCervicalN(count);
    case 'thoracic':
      final count = axial?.thoracic;
      return count == null ? l10n.partThoracic : l10n.partThoracicN(count);
    case 'lumbar':
      final count = axial?.lumbar;
      return count == null ? l10n.partLumbar : l10n.partLumbarN(count);
    case 'sacral':
      final count = axial?.sacral;
      return count == null ? l10n.partSacral : l10n.partSacralN(count);
    case 'elongatedSkull':
      return l10n.partElongatedSkull;
    case 'mandible':
      return l10n.partMandible;
    case 'caudalVar':
      return l10n.partCaudalVar;
    case 'ribs':
      return l10n.partRibs;
    case 'sternum':
      return l10n.partSternum;
    case 'noClavicle':
      return l10n.partNoClavicle;
    case 'scapula':
      return l10n.partScapula;
    case 'humerus':
      return l10n.partHumerus;
    case 'radiusUlnaFused':
      return l10n.partRadiusUlnaFused;
    case 'carpus':
      return l10n.partCarpus;
    case 'cannonMc3':
      return l10n.partCannonMc3;
    case 'fetlock':
      return l10n.partFetlock;
    case 'pastern':
      return l10n.partPastern;
    case 'coronet':
      return l10n.partCoronet;
    case 'coffin':
      return l10n.partCoffin;
    case 'pelvis':
      return l10n.partPelvis;
    case 'femur':
      return l10n.partFemur;
    case 'tibia':
      return l10n.partTibia;
    case 'fibulaReduced':
      return l10n.partFibulaReduced;
    case 'hock':
      return l10n.partHock;
    case 'cannonMt3':
      return l10n.partCannonMt3;
    case 'hindFetlock':
      return l10n.partHindFetlock;
    case 'hindDigit':
      return l10n.partHindDigit;
    case 'skull':
      return l10n.partSkull;
    case 'radius':
      return l10n.partRadius;
    case 'ulna':
      return l10n.partUlna;
    case 'metacarpus':
      return l10n.partMetacarpus;
    case 'phalanges':
      return l10n.partPhalanges;
    case 'coxal':
      return l10n.partCoxal;
    case 'fibula':
      return l10n.partFibula;
    case 'tarsus':
      return l10n.partTarsus;
    case 'metatarsus':
      return l10n.partMetatarsus;
    case 'hindPhalanges':
      return l10n.partHindPhalanges;
    case 'caudalLong':
      return l10n.partCaudalLong;
    case 'vestigialClavicle':
      return l10n.partVestigialClavicle;
    case 'lightSkull':
      return l10n.partLightSkull;
    case 'incisors':
      return l10n.partIncisors;
    case 'longPelvis':
      return l10n.partLongPelvis;
    case 'largeTibia':
      return l10n.partLargeTibia;
    case 'fibulaPartial':
      return l10n.partFibulaPartial;
    case 'anapsidSkull':
      return l10n.partAnapsidSkull;
    case 'carapace':
      return l10n.partCarapace;
    case 'plastron':
      return l10n.partPlastron;
    case 'fusedRibs':
      return l10n.partFusedRibs;
    case 'fusedTrunkVertebrae':
      return l10n.partFusedTrunkVertebrae;
    case 'scapulaInside':
      return l10n.partScapulaInside;
    case 'coracoid':
      return l10n.partCoracoid;
    case 'manusDigits':
      return l10n.partManusDigits;
    case 'pelvisInside':
      return l10n.partPelvisInside;
    case 'pesDigits':
      return l10n.partPesDigits;
    case 'osteoderms':
      return l10n.partOsteoderms;
    case 'gastralia':
      return l10n.partGastralia;
    case 'trunkVertebrae':
      return l10n.partTrunkVertebrae;
    case 'caudalVertebrae':
      return l10n.partCaudalVertebrae;
    case 'oral':
      return l10n.partOral;
    case 'esophagus':
      return l10n.partEsophagus;
    case 'smallStomach':
      return l10n.partSmallStomach;
    case 'smallIntestine':
      return l10n.partSmallIntestine;
    case 'largeCecum':
      return l10n.partLargeCecum;
    case 'largeColon':
      return l10n.partLargeColon;
    case 'smallColon':
      return l10n.partSmallColon;
    case 'rectum':
      return l10n.partRectum;
    case 'simpleStomach':
      return l10n.partSimpleStomach;
    case 'smallCecum':
      return l10n.partSmallCecum;
    case 'colon':
      return l10n.partColon;
    case 'stomach':
      return l10n.partStomach;
    case 'hugeCecum':
      return l10n.partHugeCecum;
    case 'proximalColon':
      return l10n.partProximalColon;
    case 'intestine':
      return l10n.partIntestine;
    case 'cloaca':
      return l10n.partCloaca;
    case 'nares':
      return l10n.partNares;
    case 'larynx':
      return l10n.partLarynx;
    case 'trachea':
      return l10n.partTrachea;
    case 'bronchi':
      return l10n.partBronchi;
    case 'lungs':
      return l10n.partLungs;
    case 'diaphragm':
      return l10n.partDiaphragm;
    case 'dorsalLungs':
      return l10n.partDorsalLungs;
    case 'noDiaphragm':
      return l10n.partNoDiaphragm;
    case 'diaphragmaticMuscle':
      return l10n.partDiaphragmaticMuscle;
    case 'rightAtrium':
      return l10n.partRightAtrium;
    case 'leftAtrium':
      return l10n.partLeftAtrium;
    case 'rightVentricle':
      return l10n.partRightVentricle;
    case 'leftVentricle':
      return l10n.partLeftVentricle;
    case 'aorta':
      return l10n.partAorta;
    case 'venaCava':
      return l10n.partVenaCava;
    case 'pulmonaryArtery':
      return l10n.partPulmonaryArtery;
    case 'ventricle':
      return l10n.partVentricle;
    case 'aorticArches':
      return l10n.partAorticArches;
    case 'rightAorta':
      return l10n.partRightAorta;
    case 'leftAorta':
      return l10n.partLeftAorta;
    case 'panizza':
      return l10n.partPanizza;
    case 'kidney':
      return l10n.partKidney;
    case 'ureter':
      return l10n.partUreter;
    case 'bladder':
      return l10n.partBladder;
    case 'urethra':
      return l10n.partUrethra;
    case 'rightKidneyHeart':
      return l10n.partRightKidneyHeart;
    case 'leftKidney':
      return l10n.partLeftKidney;
    case 'noBladder':
      return l10n.partNoBladder;
    case 'olfactoryBulb':
      return l10n.partOlfactoryBulb;
    case 'cerebrum':
      return l10n.partCerebrum;
    case 'cerebellum':
      return l10n.partCerebellum;
    case 'brainstem':
      return l10n.partBrainstem;
    case 'spinalCord':
      return l10n.partSpinalCord;
    case 'spinalCordTail':
      return l10n.partSpinalCordTail;
    case 'neckMuscles':
      return l10n.partNeckMuscles;
    case 'epaxial':
      return l10n.partEpaxial;
    case 'thoracicLimbMuscles':
      return l10n.partThoracicLimbMuscles;
    case 'abdominalWall':
      return l10n.partAbdominalWall;
    case 'pelvicLimbMuscles':
      return l10n.partPelvicLimbMuscles;
    case 'stayApparatus':
      return l10n.partStayApparatus;
    case 'tailMuscles':
      return l10n.partTailMuscles;
    case 'pelvicExtensors':
      return l10n.partPelvicExtensors;
    case 'neckRetractors':
      return l10n.partNeckRetractors;
    case 'axialUnderShell':
      return l10n.partAxialUnderShell;
    case 'limbMuscles':
      return l10n.partLimbMuscles;
    case 'jawAdductors':
      return l10n.partJawAdductors;
    case 'testis':
      return l10n.partTestis;
    case 'epididymis':
      return l10n.partEpididymis;
    case 'deferens':
      return l10n.partDeferens;
    case 'penis':
      return l10n.partPenis;
    case 'ovary':
      return l10n.partOvary;
    case 'uterineHorn':
      return l10n.partUterineHorn;
    case 'uterineBody':
      return l10n.partUterineBody;
    case 'vagina':
      return l10n.partVagina;
    case 'duplexCervix':
      return l10n.partDuplexCervix;
    case 'phallus':
      return l10n.partPhallus;
    case 'oviduct':
      return l10n.partOviduct;
    case 'hookedBeak':
      return l10n.partHookedBeak;
    case 'noTeeth':
      return l10n.partNoTeeth;
    case 'pneumaticBones':
      return l10n.partPneumaticBones;
    case 'furcula':
      return l10n.partFurcula;
    case 'keel':
      return l10n.partKeel;
    case 'synsacrum':
      return l10n.partSynsacrum;
    case 'pygostyle':
      return l10n.partPygostyle;
    case 'carpometacarpus':
      return l10n.partCarpometacarpus;
    case 'tibiotarsus':
      return l10n.partTibiotarsus;
    case 'tarsometatarsus':
      return l10n.partTarsometatarsus;
    case 'zygodactyl':
      return l10n.partZygodactyl;
    case 'broadBeak':
      return l10n.partBroadBeak;
    case 'filterLamellae':
      return l10n.partFilterLamellae;
    case 'webMembrane':
      return l10n.partWebMembrane;
    case 'robustSkull':
      return l10n.partRobustSkull;
    case 'largeCanines':
      return l10n.partLargeCanines;
    case 'largeHumerus':
      return l10n.partLargeHumerus;
    case 'largeFemur':
      return l10n.partLargeFemur;
    case 'retractileClaws':
      return l10n.partRetractileClaws;
    case 'hindRetractileClaws':
      return l10n.partHindRetractileClaws;
    case 'crop':
      return l10n.partCrop;
    case 'proventriculus':
      return l10n.partProventriculus;
    case 'gizzard':
      return l10n.partGizzard;
    case 'syrinx':
      return l10n.partSyrinx;
    case 'airSacs':
      return l10n.partAirSacs;
    case 'noMammalDiaphragm':
      return l10n.partNoMammalDiaphragm;
    case 'rightAorticArch':
      return l10n.partRightAorticArch;
    case 'opticLobe':
      return l10n.partOpticLobe;
    case 'pectoralis':
      return l10n.partPectoralis;
    case 'wingMuscles':
      return l10n.partWingMuscles;
    case 'gripFlexors':
      return l10n.partGripFlexors;
    case 'paddleMuscles':
      return l10n.partPaddleMuscles;
    case 'leapExtensors':
      return l10n.partLeapExtensors;
    case 'leftOvary':
      return l10n.partLeftOvary;
    case 'twoDigitMetacarpus':
      return l10n.partTwoDigitMetacarpus;
    case 'twoDigitMetatarsus':
      return l10n.partTwoDigitMetatarsus;
    case 'rumen':
      return l10n.partRumen;
    case 'reticulum':
      return l10n.partReticulum;
    case 'omasum':
      return l10n.partOmasum;
    case 'abomasum':
      return l10n.partAbomasum;
    case 'udder':
      return l10n.partUdder;
    case 'snout':
      return l10n.partSnout;
    case 'clavicle':
      return l10n.partClavicle;
    case 'fiveDigits':
      return l10n.partFiveDigits;
    case 'hindFiveDigits':
      return l10n.partHindFiveDigits;
    case 'compartment1':
      return l10n.partCompartment1;
    case 'compartment2':
      return l10n.partCompartment2;
    case 'compartment3':
      return l10n.partCompartment3;
    default:
      throw StateError('Sin texto de estudio: $id');
  }
}
