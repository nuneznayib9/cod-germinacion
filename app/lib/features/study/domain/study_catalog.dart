/// Material de estudio del personal. No es la ficha de un paciente.
/// Los conteos vertebrales solo existen donde la fórmula es estándar.
enum StudyAnimal {
  horse('caballo'),
  dog('perro'),
  turtle('tortuga'),
  cat('gato'),
  rabbit('conejo'),
  caiman('caiman'),
  parrot('loro'),
  duck('pato'),
  tiger('tigre'),
  cow('vaca'),
  bull('toro'),
  sheep('oveja'),
  monkey('mono'),
  pig('cerdo'),
  goat('chiva'),
  hen('gallina'),
  guineaPig('cuy'),
  llama('llama'),
  iguana('iguana'),
  hamster('hamster');

  const StudyAnimal(this.slug);

  final String slug;

  static StudyAnimal? tryParse(String raw) {
    for (final animal in values) {
      if (animal.slug == raw) return animal;
    }
    return null;
  }
}

enum StudySystem {
  skeletal('oseo'),
  muscular('muscular'),
  digestive('digestivo'),
  respiratory('respiratorio'),
  circulatory('circulatorio'),
  urinary('urinario'),
  nervous('nervioso'),
  reproductive('reproductor');

  const StudySystem(this.slug);

  final String slug;

  static StudySystem? tryParse(String raw) {
    for (final system in values) {
      if (system.slug == raw) return system;
    }
    return null;
  }
}

/// Dónde vive el animal en el atlas. La tortuga terrestre no entra en humedal.
enum StudyHabitat { domestic, wetland, landAndWater, jungle }

enum StudyRegion {
  head,
  axial,
  forelimb,
  hindlimb,
  shell,
  tail,
  viscera,
  male,
  female,
}

/// Fórmula axial. [sacral] solo cuando el número es parte del material.
class AxialCount {
  const AxialCount({
    required this.cervical,
    required this.thoracic,
    required this.lumbar,
    this.sacral,
  });

  final int cervical;
  final int thoracic;
  final int lumbar;
  final int? sacral;

  @override
  bool operator ==(Object other) {
    return other is AxialCount &&
        other.cervical == cervical &&
        other.thoracic == thoracic &&
        other.lumbar == lumbar &&
        other.sacral == sacral;
  }

  @override
  int get hashCode => Object.hash(cervical, thoracic, lumbar, sacral);
}

class StudyPart {
  const StudyPart(this.id, this.region, {this.absence = false});

  final String id;
  final StudyRegion region;

  /// Se nombra para señalar que esa estructura no está.
  final bool absence;
}

abstract final class StudyCatalog {
  static const AxialCount horseAxial = AxialCount(
    cervical: 7,
    thoracic: 18,
    lumbar: 6,
    sacral: 5,
  );
  static const AxialCount dogAxial = AxialCount(
    cervical: 7,
    thoracic: 13,
    lumbar: 7,
  );
  static const AxialCount catAxial = AxialCount(
    cervical: 7,
    thoracic: 13,
    lumbar: 7,
  );
  static const AxialCount rabbitAxial = AxialCount(
    cervical: 7,
    thoracic: 12,
    lumbar: 7,
  );
  static const AxialCount tigerAxial = AxialCount(
    cervical: 7,
    thoracic: 13,
    lumbar: 7,
  );

  /// Fórmula del bovino, compartida por vaca y toro.
  static const AxialCount bovineAxial = AxialCount(
    cervical: 7,
    thoracic: 13,
    lumbar: 6,
    sacral: 5,
  );

  static AxialCount? axialCount(StudyAnimal animal) {
    return switch (animal) {
      StudyAnimal.horse => horseAxial,
      StudyAnimal.dog => dogAxial,
      StudyAnimal.cat => catAxial,
      StudyAnimal.rabbit => rabbitAxial,
      StudyAnimal.tiger => tigerAxial,
      StudyAnimal.cow || StudyAnimal.bull => bovineAxial,
      StudyAnimal.turtle ||
      StudyAnimal.caiman ||
      StudyAnimal.parrot ||
      StudyAnimal.duck ||
      StudyAnimal.sheep ||
      StudyAnimal.monkey ||
      StudyAnimal.pig ||
      StudyAnimal.goat ||
      StudyAnimal.hen ||
      StudyAnimal.guineaPig ||
      StudyAnimal.llama ||
      StudyAnimal.iguana ||
      StudyAnimal.hamster => null,
    };
  }

  static StudyHabitat habitatOf(StudyAnimal animal) {
    return switch (animal) {
      StudyAnimal.dog ||
      StudyAnimal.cat ||
      StudyAnimal.rabbit ||
      StudyAnimal.horse ||
      StudyAnimal.cow ||
      StudyAnimal.bull ||
      StudyAnimal.sheep ||
      StudyAnimal.pig ||
      StudyAnimal.goat ||
      StudyAnimal.hen ||
      StudyAnimal.guineaPig ||
      StudyAnimal.llama ||
      StudyAnimal.hamster => StudyHabitat.domestic,
      StudyAnimal.duck || StudyAnimal.caiman => StudyHabitat.wetland,
      StudyAnimal.turtle => StudyHabitat.landAndWater,
      StudyAnimal.tiger ||
      StudyAnimal.parrot ||
      StudyAnimal.monkey ||
      StudyAnimal.iguana => StudyHabitat.jungle,
    };
  }

  /// Orden de lectura de cada grupo. No es el orden del enum.
  static List<StudyAnimal> animalsIn(StudyHabitat habitat) {
    return switch (habitat) {
      StudyHabitat.domestic => const [
        StudyAnimal.dog,
        StudyAnimal.cat,
        StudyAnimal.rabbit,
        StudyAnimal.horse,
        StudyAnimal.cow,
        StudyAnimal.bull,
        StudyAnimal.sheep,
        StudyAnimal.pig,
        StudyAnimal.goat,
        StudyAnimal.hen,
        StudyAnimal.guineaPig,
        StudyAnimal.llama,
        StudyAnimal.hamster,
      ],
      StudyHabitat.wetland => const [StudyAnimal.duck, StudyAnimal.caiman],
      StudyHabitat.landAndWater => const [StudyAnimal.turtle],
      StudyHabitat.jungle => const [
        StudyAnimal.tiger,
        StudyAnimal.parrot,
        StudyAnimal.monkey,
        StudyAnimal.iguana,
      ],
    };
  }

  static List<StudyPart> parts(StudyAnimal animal, StudySystem system) {
    return switch (system) {
      StudySystem.skeletal => _skeletal[animal]!,
      StudySystem.muscular => _muscular[animal]!,
      StudySystem.digestive => _digestive[animal]!,
      StudySystem.respiratory => _respiratory[animal]!,
      StudySystem.circulatory => _circulatory[animal]!,
      StudySystem.urinary => _urinary[animal]!,
      StudySystem.nervous => _nervous[animal]!,
      StudySystem.reproductive => _reproductive[animal]!,
    };
  }
}

const _head = StudyRegion.head;
const _ax = StudyRegion.axial;
const _fore = StudyRegion.forelimb;
const _hind = StudyRegion.hindlimb;
const _shell = StudyRegion.shell;
const _tail = StudyRegion.tail;
const _vis = StudyRegion.viscera;
const _male = StudyRegion.male;
const _female = StudyRegion.female;

const _ruminantSkeleton = <StudyPart>[
  StudyPart('skull', _head),
  StudyPart('mandible', _head),
  StudyPart('cervical', _ax),
  StudyPart('thoracic', _ax),
  StudyPart('lumbar', _ax),
  StudyPart('sacral', _ax),
  StudyPart('caudalVar', _tail),
  StudyPart('ribs', _ax),
  StudyPart('sternum', _ax),
  StudyPart('noClavicle', _fore, absence: true),
  StudyPart('scapula', _fore),
  StudyPart('humerus', _fore),
  StudyPart('radiusUlnaFused', _fore),
  StudyPart('carpus', _fore),
  StudyPart('twoDigitMetacarpus', _fore),
  StudyPart('pelvis', _hind),
  StudyPart('femur', _hind),
  StudyPart('tibia', _hind),
  StudyPart('fibulaReduced', _hind),
  StudyPart('tarsus', _hind),
  StudyPart('twoDigitMetatarsus', _hind),
];

const _pigSkeleton = <StudyPart>[
  StudyPart('snout', _head),
  StudyPart('skull', _head),
  StudyPart('mandible', _head),
  StudyPart('cervical', _ax),
  StudyPart('thoracic', _ax),
  StudyPart('lumbar', _ax),
  StudyPart('sacral', _ax),
  StudyPart('caudalVar', _tail),
  StudyPart('ribs', _ax),
  StudyPart('sternum', _ax),
  StudyPart('noClavicle', _fore, absence: true),
  StudyPart('scapula', _fore),
  StudyPart('humerus', _fore),
  StudyPart('radius', _fore),
  StudyPart('ulna', _fore),
  StudyPart('carpus', _fore),
  StudyPart('metacarpus', _fore),
  StudyPart('phalanges', _fore),
  StudyPart('coxal', _hind),
  StudyPart('femur', _hind),
  StudyPart('tibia', _hind),
  StudyPart('fibula', _hind),
  StudyPart('tarsus', _hind),
  StudyPart('metatarsus', _hind),
  StudyPart('hindPhalanges', _hind),
];

const _monkeySkeleton = <StudyPart>[
  StudyPart('skull', _head),
  StudyPart('mandible', _head),
  StudyPart('cervical', _ax),
  StudyPart('thoracic', _ax),
  StudyPart('lumbar', _ax),
  StudyPart('sacral', _ax),
  StudyPart('caudalLong', _tail),
  StudyPart('ribs', _ax),
  StudyPart('sternum', _ax),
  StudyPart('clavicle', _fore),
  StudyPart('scapula', _fore),
  StudyPart('humerus', _fore),
  StudyPart('radius', _fore),
  StudyPart('ulna', _fore),
  StudyPart('carpus', _fore),
  StudyPart('metacarpus', _fore),
  StudyPart('fiveDigits', _fore),
  StudyPart('coxal', _hind),
  StudyPart('femur', _hind),
  StudyPart('tibia', _hind),
  StudyPart('fibula', _hind),
  StudyPart('tarsus', _hind),
  StudyPart('metatarsus', _hind),
  StudyPart('hindFiveDigits', _hind),
];

const _henSkeleton = <StudyPart>[
  StudyPart('noTeeth', _head, absence: true),
  StudyPart('cervical', _ax),
  StudyPart('pneumaticBones', _ax),
  StudyPart('furcula', _ax),
  StudyPart('ribs', _ax),
  StudyPart('keel', _ax),
  StudyPart('synsacrum', _ax),
  StudyPart('pygostyle', _tail),
  StudyPart('humerus', _fore),
  StudyPart('radius', _fore),
  StudyPart('ulna', _fore),
  StudyPart('carpometacarpus', _fore),
  StudyPart('femur', _hind),
  StudyPart('tibiotarsus', _hind),
  StudyPart('tarsometatarsus', _hind),
];

const _rodentSkeleton = <StudyPart>[
  StudyPart('lightSkull', _head),
  StudyPart('mandible', _head),
  StudyPart('incisors', _head),
  StudyPart('cervical', _ax),
  StudyPart('thoracic', _ax),
  StudyPart('lumbar', _ax),
  StudyPart('sacral', _ax),
  StudyPart('caudalVar', _tail),
  StudyPart('ribs', _ax),
  StudyPart('sternum', _ax),
  StudyPart('scapula', _fore),
  StudyPart('humerus', _fore),
  StudyPart('radius', _fore),
  StudyPart('ulna', _fore),
  StudyPart('carpus', _fore),
  StudyPart('metacarpus', _fore),
  StudyPart('phalanges', _fore),
  StudyPart('longPelvis', _hind),
  StudyPart('femur', _hind),
  StudyPart('largeTibia', _hind),
  StudyPart('fibulaPartial', _hind),
  StudyPart('tarsus', _hind),
  StudyPart('metatarsus', _hind),
];

const _iguanaSkeleton = <StudyPart>[
  StudyPart('elongatedSkull', _head),
  StudyPart('mandible', _head),
  StudyPart('osteoderms', _ax),
  StudyPart('ribs', _ax),
  StudyPart('gastralia', _ax),
  StudyPart('trunkVertebrae', _ax),
  StudyPart('caudalVertebrae', _tail),
  StudyPart('scapula', _fore),
  StudyPart('coracoid', _fore),
  StudyPart('humerus', _fore),
  StudyPart('radius', _fore),
  StudyPart('ulna', _fore),
  StudyPart('carpus', _fore),
  StudyPart('manusDigits', _fore),
  StudyPart('pelvis', _hind),
  StudyPart('femur', _hind),
  StudyPart('tibia', _hind),
  StudyPart('fibula', _hind),
  StudyPart('tarsus', _hind),
  StudyPart('pesDigits', _hind),
];

const _skeletal = <StudyAnimal, List<StudyPart>>{
  StudyAnimal.horse: [
    StudyPart('elongatedSkull', _head),
    StudyPart('mandible', _head),
    StudyPart('cervical', _ax),
    StudyPart('thoracic', _ax),
    StudyPart('lumbar', _ax),
    StudyPart('sacral', _ax),
    StudyPart('caudalVar', _tail),
    StudyPart('ribs', _ax),
    StudyPart('sternum', _ax),
    StudyPart('noClavicle', _fore, absence: true),
    StudyPart('scapula', _fore),
    StudyPart('humerus', _fore),
    StudyPart('radiusUlnaFused', _fore),
    StudyPart('carpus', _fore),
    StudyPart('cannonMc3', _fore),
    StudyPart('fetlock', _fore),
    StudyPart('pastern', _fore),
    StudyPart('coronet', _fore),
    StudyPart('coffin', _fore),
    StudyPart('pelvis', _hind),
    StudyPart('femur', _hind),
    StudyPart('tibia', _hind),
    StudyPart('fibulaReduced', _hind),
    StudyPart('hock', _hind),
    StudyPart('cannonMt3', _hind),
    StudyPart('hindFetlock', _hind),
    StudyPart('hindDigit', _hind),
  ],
  StudyAnimal.dog: [
    StudyPart('skull', _head),
    StudyPart('mandible', _head),
    StudyPart('cervical', _ax),
    StudyPart('thoracic', _ax),
    StudyPart('lumbar', _ax),
    StudyPart('sacral', _ax),
    StudyPart('caudalVar', _tail),
    StudyPart('ribs', _ax),
    StudyPart('sternum', _ax),
    StudyPart('scapula', _fore),
    StudyPart('humerus', _fore),
    StudyPart('radius', _fore),
    StudyPart('ulna', _fore),
    StudyPart('carpus', _fore),
    StudyPart('metacarpus', _fore),
    StudyPart('phalanges', _fore),
    StudyPart('coxal', _hind),
    StudyPart('femur', _hind),
    StudyPart('tibia', _hind),
    StudyPart('fibula', _hind),
    StudyPart('tarsus', _hind),
    StudyPart('metatarsus', _hind),
    StudyPart('hindPhalanges', _hind),
  ],
  StudyAnimal.cat: [
    StudyPart('skull', _head),
    StudyPart('mandible', _head),
    StudyPart('cervical', _ax),
    StudyPart('thoracic', _ax),
    StudyPart('lumbar', _ax),
    StudyPart('sacral', _ax),
    StudyPart('caudalLong', _tail),
    StudyPart('ribs', _ax),
    StudyPart('sternum', _ax),
    StudyPart('vestigialClavicle', _fore),
    StudyPart('scapula', _fore),
    StudyPart('humerus', _fore),
    StudyPart('radius', _fore),
    StudyPart('ulna', _fore),
    StudyPart('carpus', _fore),
    StudyPart('metacarpus', _fore),
    StudyPart('phalanges', _fore),
    StudyPart('coxal', _hind),
    StudyPart('femur', _hind),
    StudyPart('tibia', _hind),
    StudyPart('fibula', _hind),
    StudyPart('tarsus', _hind),
    StudyPart('metatarsus', _hind),
    StudyPart('hindPhalanges', _hind),
  ],
  StudyAnimal.rabbit: [
    StudyPart('lightSkull', _head),
    StudyPart('mandible', _head),
    StudyPart('incisors', _head),
    StudyPart('cervical', _ax),
    StudyPart('thoracic', _ax),
    StudyPart('lumbar', _ax),
    StudyPart('sacral', _ax),
    StudyPart('caudalVar', _tail),
    StudyPart('ribs', _ax),
    StudyPart('sternum', _ax),
    StudyPart('scapula', _fore),
    StudyPart('humerus', _fore),
    StudyPart('radius', _fore),
    StudyPart('ulna', _fore),
    StudyPart('carpus', _fore),
    StudyPart('metacarpus', _fore),
    StudyPart('phalanges', _fore),
    StudyPart('longPelvis', _hind),
    StudyPart('femur', _hind),
    StudyPart('largeTibia', _hind),
    StudyPart('fibulaPartial', _hind),
    StudyPart('tarsus', _hind),
    StudyPart('metatarsus', _hind),
  ],
  StudyAnimal.turtle: [
    StudyPart('anapsidSkull', _head),
    StudyPart('mandible', _head),
    StudyPart('cervical', _ax),
    StudyPart('carapace', _shell),
    StudyPart('plastron', _shell),
    StudyPart('fusedRibs', _shell),
    StudyPart('fusedTrunkVertebrae', _shell),
    StudyPart('scapulaInside', _fore),
    StudyPart('coracoid', _fore),
    StudyPart('humerus', _fore),
    StudyPart('radius', _fore),
    StudyPart('ulna', _fore),
    StudyPart('carpus', _fore),
    StudyPart('manusDigits', _fore),
    StudyPart('pelvisInside', _hind),
    StudyPart('femur', _hind),
    StudyPart('tibia', _hind),
    StudyPart('fibula', _hind),
    StudyPart('tarsus', _hind),
    StudyPart('pesDigits', _hind),
  ],
  StudyAnimal.caiman: [
    StudyPart('elongatedSkull', _head),
    StudyPart('mandible', _head),
    StudyPart('osteoderms', _ax),
    StudyPart('ribs', _ax),
    StudyPart('gastralia', _ax),
    StudyPart('trunkVertebrae', _ax),
    StudyPart('caudalVertebrae', _tail),
    StudyPart('scapula', _fore),
    StudyPart('coracoid', _fore),
    StudyPart('humerus', _fore),
    StudyPart('radius', _fore),
    StudyPart('ulna', _fore),
    StudyPart('carpus', _fore),
    StudyPart('manusDigits', _fore),
    StudyPart('pelvis', _hind),
    StudyPart('femur', _hind),
    StudyPart('tibia', _hind),
    StudyPart('fibula', _hind),
    StudyPart('tarsus', _hind),
    StudyPart('pesDigits', _hind),
  ],
  StudyAnimal.parrot: [
    StudyPart('hookedBeak', _head),
    StudyPart('noTeeth', _head, absence: true),
    StudyPart('cervical', _ax),
    StudyPart('pneumaticBones', _ax),
    StudyPart('furcula', _ax),
    StudyPart('ribs', _ax),
    StudyPart('keel', _ax),
    StudyPart('synsacrum', _ax),
    StudyPart('pygostyle', _tail),
    StudyPart('humerus', _fore),
    StudyPart('radius', _fore),
    StudyPart('ulna', _fore),
    StudyPart('carpometacarpus', _fore),
    StudyPart('femur', _hind),
    StudyPart('tibiotarsus', _hind),
    StudyPart('tarsometatarsus', _hind),
    StudyPart('zygodactyl', _hind),
  ],
  StudyAnimal.duck: [
    StudyPart('broadBeak', _head),
    StudyPart('filterLamellae', _head),
    StudyPart('noTeeth', _head, absence: true),
    StudyPart('cervical', _ax),
    StudyPart('pneumaticBones', _ax),
    StudyPart('furcula', _ax),
    StudyPart('ribs', _ax),
    StudyPart('keel', _ax),
    StudyPart('synsacrum', _ax),
    StudyPart('pygostyle', _tail),
    StudyPart('humerus', _fore),
    StudyPart('radius', _fore),
    StudyPart('ulna', _fore),
    StudyPart('carpometacarpus', _fore),
    StudyPart('femur', _hind),
    StudyPart('tibiotarsus', _hind),
    StudyPart('tarsometatarsus', _hind),
    StudyPart('webMembrane', _hind),
  ],
  StudyAnimal.tiger: [
    StudyPart('robustSkull', _head),
    StudyPart('largeCanines', _head),
    StudyPart('mandible', _head),
    StudyPart('cervical', _ax),
    StudyPart('thoracic', _ax),
    StudyPart('lumbar', _ax),
    StudyPart('sacral', _ax),
    StudyPart('caudalLong', _tail),
    StudyPart('ribs', _ax),
    StudyPart('sternum', _ax),
    StudyPart('vestigialClavicle', _fore),
    StudyPart('scapula', _fore),
    StudyPart('largeHumerus', _fore),
    StudyPart('radius', _fore),
    StudyPart('ulna', _fore),
    StudyPart('carpus', _fore),
    StudyPart('metacarpus', _fore),
    StudyPart('retractileClaws', _fore),
    StudyPart('coxal', _hind),
    StudyPart('largeFemur', _hind),
    StudyPart('tibia', _hind),
    StudyPart('fibula', _hind),
    StudyPart('tarsus', _hind),
    StudyPart('metatarsus', _hind),
    StudyPart('hindRetractileClaws', _hind),
  ],
  StudyAnimal.cow: _ruminantSkeleton,
  StudyAnimal.bull: _ruminantSkeleton,
  StudyAnimal.sheep: _ruminantSkeleton,
  StudyAnimal.goat: _ruminantSkeleton,
  StudyAnimal.hen: _henSkeleton,
  StudyAnimal.guineaPig: _rodentSkeleton,
  StudyAnimal.llama: _ruminantSkeleton,
  StudyAnimal.iguana: _iguanaSkeleton,
  StudyAnimal.hamster: _rodentSkeleton,
  StudyAnimal.pig: _pigSkeleton,
  StudyAnimal.monkey: _monkeySkeleton,
};

const _mammalMuscle = <StudyPart>[
  StudyPart('neckMuscles', _ax),
  StudyPart('epaxial', _ax),
  StudyPart('thoracicLimbMuscles', _fore),
  StudyPart('abdominalWall', _ax),
  StudyPart('pelvicLimbMuscles', _hind),
  StudyPart('tailMuscles', _tail),
];

const _muscular = <StudyAnimal, List<StudyPart>>{
  StudyAnimal.horse: [
    StudyPart('neckMuscles', _ax),
    StudyPart('epaxial', _ax),
    StudyPart('thoracicLimbMuscles', _fore),
    StudyPart('abdominalWall', _ax),
    StudyPart('pelvicLimbMuscles', _hind),
    StudyPart('stayApparatus', _fore),
  ],
  StudyAnimal.dog: _mammalMuscle,
  StudyAnimal.cat: _mammalMuscle,
  StudyAnimal.rabbit: [
    StudyPart('neckMuscles', _ax),
    StudyPart('epaxial', _ax),
    StudyPart('thoracicLimbMuscles', _fore),
    StudyPart('abdominalWall', _ax),
    StudyPart('pelvicExtensors', _hind),
  ],
  StudyAnimal.turtle: [
    StudyPart('neckRetractors', _ax),
    StudyPart('axialUnderShell', _shell),
    StudyPart('limbMuscles', _fore),
  ],
  StudyAnimal.caiman: [
    StudyPart('jawAdductors', _head),
    StudyPart('epaxial', _ax),
    StudyPart('limbMuscles', _fore),
    StudyPart('tailMuscles', _tail),
  ],
  StudyAnimal.parrot: [
    StudyPart('pectoralis', _ax),
    StudyPart('wingMuscles', _fore),
    StudyPart('neckMuscles', _ax),
    StudyPart('gripFlexors', _hind),
  ],
  StudyAnimal.duck: [
    StudyPart('pectoralis', _ax),
    StudyPart('wingMuscles', _fore),
    StudyPart('neckMuscles', _ax),
    StudyPart('paddleMuscles', _hind),
  ],
  StudyAnimal.tiger: [
    StudyPart('jawAdductors', _head),
    StudyPart('epaxial', _ax),
    StudyPart('thoracicLimbMuscles', _fore),
    StudyPart('abdominalWall', _ax),
    StudyPart('leapExtensors', _hind),
    StudyPart('tailMuscles', _tail),
  ],
  StudyAnimal.cow: _mammalMuscle,
  StudyAnimal.bull: _mammalMuscle,
  StudyAnimal.sheep: _mammalMuscle,
  StudyAnimal.goat: _mammalMuscle,
  StudyAnimal.hen: [
    StudyPart('pectoralis', _ax),
    StudyPart('wingMuscles', _fore),
    StudyPart('neckMuscles', _ax),
    StudyPart('gripFlexors', _hind),
  ],
  StudyAnimal.guineaPig: _mammalMuscle,
  StudyAnimal.llama: _mammalMuscle,
  StudyAnimal.iguana: [
    StudyPart('jawAdductors', _head),
    StudyPart('epaxial', _ax),
    StudyPart('limbMuscles', _fore),
    StudyPart('tailMuscles', _tail),
  ],
  StudyAnimal.hamster: _mammalMuscle,
  StudyAnimal.pig: _mammalMuscle,
  StudyAnimal.monkey: _mammalMuscle,
};

const _carnivoreGut = <StudyPart>[
  StudyPart('oral', _vis),
  StudyPart('esophagus', _vis),
  StudyPart('simpleStomach', _vis),
  StudyPart('smallIntestine', _vis),
  StudyPart('smallCecum', _vis),
  StudyPart('colon', _vis),
  StudyPart('rectum', _vis),
];

const _reptileGut = <StudyPart>[
  StudyPart('oral', _vis),
  StudyPart('esophagus', _vis),
  StudyPart('stomach', _vis),
  StudyPart('intestine', _vis),
  StudyPart('cloaca', _vis),
];

const _birdGut = <StudyPart>[
  StudyPart('oral', _vis),
  StudyPart('esophagus', _vis),
  StudyPart('crop', _vis),
  StudyPart('proventriculus', _vis),
  StudyPart('gizzard', _vis),
  StudyPart('intestine', _vis),
  StudyPart('cloaca', _vis),
];

const _ruminantGut = <StudyPart>[
  StudyPart('oral', _vis),
  StudyPart('esophagus', _vis),
  StudyPart('rumen', _vis),
  StudyPart('reticulum', _vis),
  StudyPart('omasum', _vis),
  StudyPart('abomasum', _vis),
  StudyPart('smallIntestine', _vis),
  StudyPart('colon', _vis),
  StudyPart('rectum', _vis),
];

const _simpleGut = <StudyPart>[
  StudyPart('oral', _vis),
  StudyPart('esophagus', _vis),
  StudyPart('simpleStomach', _vis),
  StudyPart('smallIntestine', _vis),
  StudyPart('colon', _vis),
  StudyPart('rectum', _vis),
];

const _llamaGut = <StudyPart>[
  StudyPart('oral', _vis),
  StudyPart('esophagus', _vis),
  StudyPart('compartment1', _vis),
  StudyPart('compartment2', _vis),
  StudyPart('compartment3', _vis),
  StudyPart('smallIntestine', _vis),
  StudyPart('colon', _vis),
  StudyPart('rectum', _vis),
];

const _digestive = <StudyAnimal, List<StudyPart>>{
  StudyAnimal.horse: [
    StudyPart('oral', _vis),
    StudyPart('esophagus', _vis),
    StudyPart('smallStomach', _vis),
    StudyPart('smallIntestine', _vis),
    StudyPart('largeCecum', _vis),
    StudyPart('largeColon', _vis),
    StudyPart('smallColon', _vis),
    StudyPart('rectum', _vis),
  ],
  StudyAnimal.dog: _carnivoreGut,
  StudyAnimal.cat: _carnivoreGut,
  StudyAnimal.rabbit: [
    StudyPart('oral', _vis),
    StudyPart('esophagus', _vis),
    StudyPart('stomach', _vis),
    StudyPart('smallIntestine', _vis),
    StudyPart('hugeCecum', _vis),
    StudyPart('proximalColon', _vis),
    StudyPart('rectum', _vis),
  ],
  StudyAnimal.turtle: _reptileGut,
  StudyAnimal.caiman: _reptileGut,
  StudyAnimal.parrot: _birdGut,
  StudyAnimal.duck: _birdGut,
  StudyAnimal.tiger: _carnivoreGut,
  StudyAnimal.cow: _ruminantGut,
  StudyAnimal.bull: _ruminantGut,
  StudyAnimal.sheep: _ruminantGut,
  StudyAnimal.goat: _ruminantGut,
  StudyAnimal.hen: _birdGut,
  StudyAnimal.guineaPig: [
    StudyPart('oral', _vis),
    StudyPart('esophagus', _vis),
    StudyPart('stomach', _vis),
    StudyPart('smallIntestine', _vis),
    StudyPart('hugeCecum', _vis),
    StudyPart('proximalColon', _vis),
    StudyPart('rectum', _vis),
  ],
  StudyAnimal.llama: _llamaGut,
  StudyAnimal.iguana: _reptileGut,
  StudyAnimal.hamster: _simpleGut,
  StudyAnimal.pig: _simpleGut,
  StudyAnimal.monkey: _simpleGut,
};

const _mammalLung = <StudyPart>[
  StudyPart('nares', _vis),
  StudyPart('larynx', _vis),
  StudyPart('trachea', _vis),
  StudyPart('bronchi', _vis),
  StudyPart('lungs', _vis),
  StudyPart('diaphragm', _vis),
];

const _birdLung = <StudyPart>[
  StudyPart('nares', _vis),
  StudyPart('syrinx', _vis),
  StudyPart('trachea', _vis),
  StudyPart('lungs', _vis),
  StudyPart('airSacs', _vis),
  StudyPart('noMammalDiaphragm', _vis, absence: true),
];

const _respiratory = <StudyAnimal, List<StudyPart>>{
  StudyAnimal.horse: _mammalLung,
  StudyAnimal.dog: _mammalLung,
  StudyAnimal.cat: _mammalLung,
  StudyAnimal.rabbit: _mammalLung,
  StudyAnimal.turtle: [
    StudyPart('nares', _vis),
    StudyPart('trachea', _vis),
    StudyPart('bronchi', _vis),
    StudyPart('dorsalLungs', _vis),
    StudyPart('noDiaphragm', _vis, absence: true),
  ],
  StudyAnimal.caiman: [
    StudyPart('nares', _vis),
    StudyPart('trachea', _vis),
    StudyPart('bronchi', _vis),
    StudyPart('lungs', _vis),
    StudyPart('diaphragmaticMuscle', _vis),
  ],
  StudyAnimal.parrot: _birdLung,
  StudyAnimal.duck: _birdLung,
  StudyAnimal.tiger: _mammalLung,
  StudyAnimal.cow: _mammalLung,
  StudyAnimal.bull: _mammalLung,
  StudyAnimal.sheep: _mammalLung,
  StudyAnimal.goat: _mammalLung,
  StudyAnimal.hen: _birdLung,
  StudyAnimal.guineaPig: _mammalLung,
  StudyAnimal.llama: _mammalLung,
  StudyAnimal.iguana: [
    StudyPart('nares', _vis),
    StudyPart('trachea', _vis),
    StudyPart('bronchi', _vis),
    StudyPart('dorsalLungs', _vis),
    StudyPart('noDiaphragm', _vis, absence: true),
  ],
  StudyAnimal.hamster: _mammalLung,
  StudyAnimal.pig: _mammalLung,
  StudyAnimal.monkey: _mammalLung,
};

const _mammalHeart = <StudyPart>[
  StudyPart('rightAtrium', _vis),
  StudyPart('leftAtrium', _vis),
  StudyPart('rightVentricle', _vis),
  StudyPart('leftVentricle', _vis),
  StudyPart('aorta', _vis),
  StudyPart('venaCava', _vis),
  StudyPart('pulmonaryArtery', _vis),
];

const _birdHeart = <StudyPart>[
  StudyPart('rightAtrium', _vis),
  StudyPart('leftAtrium', _vis),
  StudyPart('rightVentricle', _vis),
  StudyPart('leftVentricle', _vis),
  StudyPart('rightAorticArch', _vis),
  StudyPart('venaCava', _vis),
  StudyPart('pulmonaryArtery', _vis),
];

const _circulatory = <StudyAnimal, List<StudyPart>>{
  StudyAnimal.horse: _mammalHeart,
  StudyAnimal.dog: _mammalHeart,
  StudyAnimal.cat: _mammalHeart,
  StudyAnimal.rabbit: _mammalHeart,
  StudyAnimal.turtle: [
    StudyPart('rightAtrium', _vis),
    StudyPart('leftAtrium', _vis),
    StudyPart('ventricle', _vis),
    StudyPart('aorticArches', _vis),
    StudyPart('pulmonaryArtery', _vis),
  ],
  StudyAnimal.caiman: [
    StudyPart('rightAtrium', _vis),
    StudyPart('leftAtrium', _vis),
    StudyPart('rightVentricle', _vis),
    StudyPart('leftVentricle', _vis),
    StudyPart('rightAorta', _vis),
    StudyPart('leftAorta', _vis),
    StudyPart('panizza', _vis),
    StudyPart('pulmonaryArtery', _vis),
  ],
  StudyAnimal.parrot: _birdHeart,
  StudyAnimal.duck: _birdHeart,
  StudyAnimal.tiger: _mammalHeart,
  StudyAnimal.cow: _mammalHeart,
  StudyAnimal.bull: _mammalHeart,
  StudyAnimal.sheep: _mammalHeart,
  StudyAnimal.goat: _mammalHeart,
  StudyAnimal.hen: _birdHeart,
  StudyAnimal.guineaPig: _mammalHeart,
  StudyAnimal.llama: _mammalHeart,
  StudyAnimal.iguana: [
    StudyPart('rightAtrium', _vis),
    StudyPart('leftAtrium', _vis),
    StudyPart('ventricle', _vis),
    StudyPart('aorticArches', _vis),
    StudyPart('pulmonaryArtery', _vis),
  ],
  StudyAnimal.hamster: _mammalHeart,
  StudyAnimal.pig: _mammalHeart,
  StudyAnimal.monkey: _mammalHeart,
};

const _mammalUrine = <StudyPart>[
  StudyPart('kidney', _vis),
  StudyPart('ureter', _vis),
  StudyPart('bladder', _vis),
  StudyPart('urethra', _vis),
];

const _birdUrine = <StudyPart>[
  StudyPart('kidney', _vis),
  StudyPart('ureter', _vis),
  StudyPart('cloaca', _vis),
  StudyPart('noBladder', _vis, absence: true),
];

const _urinary = <StudyAnimal, List<StudyPart>>{
  StudyAnimal.horse: [
    StudyPart('rightKidneyHeart', _vis),
    StudyPart('leftKidney', _vis),
    StudyPart('ureter', _vis),
    StudyPart('bladder', _vis),
    StudyPart('urethra', _vis),
  ],
  StudyAnimal.dog: _mammalUrine,
  StudyAnimal.cat: _mammalUrine,
  StudyAnimal.rabbit: _mammalUrine,
  StudyAnimal.turtle: [
    StudyPart('kidney', _vis),
    StudyPart('ureter', _vis),
    StudyPart('bladder', _vis),
    StudyPart('cloaca', _vis),
  ],
  StudyAnimal.caiman: [
    StudyPart('kidney', _vis),
    StudyPart('ureter', _vis),
    StudyPart('cloaca', _vis),
    StudyPart('noBladder', _vis, absence: true),
  ],
  StudyAnimal.parrot: _birdUrine,
  StudyAnimal.duck: _birdUrine,
  StudyAnimal.tiger: _mammalUrine,
  StudyAnimal.cow: _mammalUrine,
  StudyAnimal.bull: _mammalUrine,
  StudyAnimal.sheep: _mammalUrine,
  StudyAnimal.goat: _mammalUrine,
  StudyAnimal.hen: _birdUrine,
  StudyAnimal.guineaPig: _mammalUrine,
  StudyAnimal.llama: _mammalUrine,
  StudyAnimal.iguana: [
    StudyPart('kidney', _vis),
    StudyPart('ureter', _vis),
    StudyPart('bladder', _vis),
    StudyPart('cloaca', _vis),
  ],
  StudyAnimal.hamster: _mammalUrine,
  StudyAnimal.pig: _mammalUrine,
  StudyAnimal.monkey: _mammalUrine,
};

const _brain = <StudyPart>[
  StudyPart('olfactoryBulb', _head),
  StudyPart('cerebrum', _head),
  StudyPart('cerebellum', _head),
  StudyPart('brainstem', _head),
  StudyPart('spinalCord', _ax),
];

const _birdBrain = <StudyPart>[
  StudyPart('olfactoryBulb', _head),
  StudyPart('cerebrum', _head),
  StudyPart('opticLobe', _head),
  StudyPart('cerebellum', _head),
  StudyPart('brainstem', _head),
  StudyPart('spinalCord', _ax),
];

const _nervous = <StudyAnimal, List<StudyPart>>{
  StudyAnimal.horse: _brain,
  StudyAnimal.dog: _brain,
  StudyAnimal.cat: _brain,
  StudyAnimal.rabbit: _brain,
  StudyAnimal.turtle: _brain,
  StudyAnimal.caiman: [
    StudyPart('olfactoryBulb', _head),
    StudyPart('cerebrum', _head),
    StudyPart('cerebellum', _head),
    StudyPart('brainstem', _head),
    StudyPart('spinalCordTail', _tail),
  ],
  StudyAnimal.parrot: _birdBrain,
  StudyAnimal.duck: _birdBrain,
  StudyAnimal.tiger: _brain,
  StudyAnimal.cow: _brain,
  StudyAnimal.bull: _brain,
  StudyAnimal.sheep: _brain,
  StudyAnimal.goat: _brain,
  StudyAnimal.hen: _birdBrain,
  StudyAnimal.guineaPig: _brain,
  StudyAnimal.llama: _brain,
  StudyAnimal.iguana: _brain,
  StudyAnimal.hamster: _brain,
  StudyAnimal.pig: _brain,
  StudyAnimal.monkey: _brain,
};

const _mammalRepro = <StudyPart>[
  StudyPart('testis', _male),
  StudyPart('epididymis', _male),
  StudyPart('deferens', _male),
  StudyPart('penis', _male),
  StudyPart('ovary', _female),
  StudyPart('uterineHorn', _female),
  StudyPart('uterineBody', _female),
  StudyPart('vagina', _female),
];

const _ruminantRepro = <StudyPart>[
  ..._mammalRepro,
  StudyPart('udder', _female),
];

const _reproductive = <StudyAnimal, List<StudyPart>>{
  StudyAnimal.horse: _mammalRepro,
  StudyAnimal.dog: _mammalRepro,
  StudyAnimal.cat: _mammalRepro,
  StudyAnimal.rabbit: [
    StudyPart('testis', _male),
    StudyPart('epididymis', _male),
    StudyPart('deferens', _male),
    StudyPart('penis', _male),
    StudyPart('ovary', _female),
    StudyPart('uterineHorn', _female),
    StudyPart('duplexCervix', _female),
    StudyPart('vagina', _female),
  ],
  StudyAnimal.turtle: [
    StudyPart('testis', _male),
    StudyPart('deferens', _male),
    StudyPart('phallus', _male),
    StudyPart('ovary', _female),
    StudyPart('oviduct', _female),
    StudyPart('cloaca', _vis),
  ],
  StudyAnimal.caiman: [
    StudyPart('testis', _male),
    StudyPart('deferens', _male),
    StudyPart('phallus', _male),
    StudyPart('ovary', _female),
    StudyPart('oviduct', _female),
    StudyPart('cloaca', _vis),
  ],
  StudyAnimal.parrot: [
    StudyPart('testis', _male),
    StudyPart('deferens', _male),
    StudyPart('leftOvary', _female),
    StudyPart('oviduct', _female),
    StudyPart('cloaca', _vis),
  ],
  StudyAnimal.duck: [
    StudyPart('testis', _male),
    StudyPart('deferens', _male),
    StudyPart('phallus', _male),
    StudyPart('leftOvary', _female),
    StudyPart('oviduct', _female),
    StudyPart('cloaca', _vis),
  ],
  StudyAnimal.tiger: _mammalRepro,
  StudyAnimal.cow: _ruminantRepro,
  StudyAnimal.bull: _mammalRepro,
  StudyAnimal.sheep: _ruminantRepro,
  StudyAnimal.monkey: _mammalRepro,
  StudyAnimal.pig: _mammalRepro,
  StudyAnimal.goat: _ruminantRepro,
  StudyAnimal.hen: [
    StudyPart('testis', _male),
    StudyPart('deferens', _male),
    StudyPart('phallus', _male),
    StudyPart('leftOvary', _female),
    StudyPart('oviduct', _female),
    StudyPart('cloaca', _vis),
  ],
  StudyAnimal.guineaPig: [
    StudyPart('testis', _male),
    StudyPart('epididymis', _male),
    StudyPart('deferens', _male),
    StudyPart('penis', _male),
    StudyPart('ovary', _female),
    StudyPart('uterineHorn', _female),
    StudyPart('duplexCervix', _female),
    StudyPart('vagina', _female),
  ],
  StudyAnimal.llama: _ruminantRepro,
  StudyAnimal.iguana: [
    StudyPart('testis', _male),
    StudyPart('deferens', _male),
    StudyPart('phallus', _male),
    StudyPart('ovary', _female),
    StudyPart('oviduct', _female),
    StudyPart('cloaca', _vis),
  ],
  StudyAnimal.hamster: _mammalRepro,
};
