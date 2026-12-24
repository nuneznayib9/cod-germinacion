import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../domain/study_catalog.dart';

/// Esquemas originales dibujados en la app. No son láminas de atlas.
enum SchemeInk { bone, accent, alert }

class SchemeShape {
  const SchemeShape({
    required this.points,
    required this.ink,
    required this.fill,
    required this.weight,
  });

  final List<Offset> points;
  final SchemeInk ink;
  final bool fill;
  final double weight;
}

class SchemeMark {
  const SchemeMark(this.id, this.anchor, this.labelY, {required this.right});

  final String id;
  final Offset anchor;
  final double labelY;
  final bool right;
}

class Scheme {
  const Scheme(this.shapes, this.marks);

  final List<SchemeShape> shapes;
  final List<SchemeMark> marks;
}

abstract final class StudySchemes {
  static Scheme of(StudyAnimal animal, StudySystem system) {
    return switch (system) {
      StudySystem.skeletal => _skeletal(animal),
      StudySystem.muscular => _muscular(animal),
      StudySystem.digestive => _digestive(animal),
      StudySystem.respiratory => _respiratory(animal),
      StudySystem.circulatory => _circulatory(animal),
      StudySystem.urinary => _urinary(animal),
      StudySystem.nervous => _nervous(animal),
      StudySystem.reproductive => _reproductive(animal),
    };
  }
}

class _B {
  final _shapes = <SchemeShape>[];
  final _raw = <({String id, Offset anchor, bool right})>[];

  void left(String id, double ax, double ay) =>
      _raw.add((id: id, anchor: Offset(ax, ay), right: false));

  void right(String id, double ax, double ay) =>
      _raw.add((id: id, anchor: Offset(ax, ay), right: true));

  void poly(
    List<double> xy, {
    SchemeInk ink = SchemeInk.bone,
    bool fill = true,
    double weight = 0.004,
  }) {
    final points = <Offset>[];
    for (var i = 0; i < xy.length; i += 2) {
      points.add(Offset(xy[i], xy[i + 1]));
    }
    _shapes.add(
      SchemeShape(points: points, ink: ink, fill: fill, weight: weight),
    );
  }

  void rod(
    double x1,
    double y1,
    double x2,
    double y2, {
    SchemeInk ink = SchemeInk.bone,
    double weight = 0.016,
  }) {
    _shapes.add(
      SchemeShape(
        points: [Offset(x1, y1), Offset(x2, y2)],
        ink: ink,
        fill: false,
        weight: weight,
      ),
    );
  }

  void chain(
    List<double> xy, {
    SchemeInk ink = SchemeInk.bone,
    double weight = 0.012,
  }) {
    poly(xy, ink: ink, fill: false, weight: weight);
  }

  void oval(
    double cx,
    double cy,
    double rx,
    double ry, {
    SchemeInk ink = SchemeInk.bone,
  }) {
    final xy = <double>[];
    for (var i = 0; i < 14; i++) {
      final t = i * math.pi * 2 / 14;
      xy.add(cx + rx * math.cos(t));
      xy.add(cy + ry * math.sin(t));
    }
    poly(xy, ink: ink);
  }

  void series(int n, double x0, double y0, double x1, double y1) {
    for (var i = 0; i < n; i++) {
      final t = n == 1 ? 0.5 : i / (n - 1);
      final x = x0 + (x1 - x0) * t;
      final y = y0 + (y1 - y0) * t;
      poly([x, y, x + 0.011, y, x + 0.011, y + 0.018, x, y + 0.018]);
    }
  }

  void cross(double x, double y) {
    rod(
      x - 0.012,
      y - 0.012,
      x + 0.012,
      y + 0.012,
      ink: SchemeInk.alert,
      weight: 0.005,
    );
    rod(
      x - 0.012,
      y + 0.012,
      x + 0.012,
      y - 0.012,
      ink: SchemeInk.alert,
      weight: 0.005,
    );
  }

  void digitsDown(double x, double y) {
    for (var i = -1; i <= 1; i++) {
      rod(x, y, x + i * 0.014, y + 0.04, weight: 0.006);
    }
  }

  void digitsSide(double x, double y, {required bool toLeft}) {
    final dir = toLeft ? -1.0 : 1.0;
    for (var i = -1; i <= 1; i++) {
      rod(x, y, x + dir * 0.034, y + i * 0.014, weight: 0.006);
    }
  }

  Scheme take() {
    final marks = <SchemeMark>[];
    for (final right in [false, true]) {
      final side = _raw.where((item) => item.right == right).toList();
      if (side.isEmpty) continue;
      final step = side.length == 1 ? 0.0 : 0.86 / (side.length - 1);
      for (var i = 0; i < side.length; i++) {
        final item = side[i];
        marks.add(
          SchemeMark(item.id, item.anchor, 0.03 + step * i, right: right),
        );
      }
    }
    return Scheme(List.unmodifiable(_shapes), List.unmodifiable(marks));
  }
}

int _cervical(StudyAnimal animal) => StudyCatalog.axialCount(animal)!.cervical;

int _lumbar(StudyAnimal animal) => StudyCatalog.axialCount(animal)!.lumbar;

Scheme _skeletal(StudyAnimal animal) {
  return switch (animal) {
    StudyAnimal.horse => _horseBone(),
    StudyAnimal.dog => _carnivoreBone(animal, longTail: false),
    StudyAnimal.cat => _carnivoreBone(animal, longTail: true),
    StudyAnimal.rabbit => _rabbitBone(),
    StudyAnimal.turtle => _turtleBone(),
    StudyAnimal.caiman => _caimanBone(),
    StudyAnimal.parrot => _birdBone(parrot: true),
    StudyAnimal.duck => _birdBone(parrot: false),
    StudyAnimal.tiger => _tigerBone(),
    StudyAnimal.cow ||
    StudyAnimal.bull ||
    StudyAnimal.sheep ||
    StudyAnimal.goat => _ruminantBone(animal),
    StudyAnimal.pig => _pigBone(),
    StudyAnimal.monkey => _monkeyBone(),
    StudyAnimal.hen => _birdBone(parrot: false, hen: true),
    StudyAnimal.guineaPig || StudyAnimal.hamster => _rabbitBone(),
    StudyAnimal.llama => _ruminantBone(animal),
    StudyAnimal.iguana => _caimanBone(),
  };
}

Scheme _horseBone() {
  final b = _B();
  b.poly([0.27, 0.16, 0.42, 0.14, 0.44, 0.22, 0.36, 0.26, 0.27, 0.23]);
  b.left('elongatedSkull', 0.34, 0.19);
  b.poly([0.29, 0.23, 0.40, 0.25, 0.39, 0.29, 0.30, 0.27]);
  b.left('mandible', 0.34, 0.26);
  b.series(_cervical(StudyAnimal.horse), 0.40, 0.24, 0.49, 0.32);
  b.left('cervical', 0.45, 0.28);
  b.rod(0.50, 0.33, 0.62, 0.35, weight: 0.02);
  b.right('thoracic', 0.56, 0.33);
  b.poly([0.49, 0.34, 0.63, 0.36, 0.61, 0.52, 0.47, 0.50]);
  b.right('ribs', 0.55, 0.44);
  b.rod(0.48, 0.50, 0.60, 0.52, weight: 0.012);
  b.right('sternum', 0.54, 0.51);
  b.series(_lumbar(StudyAnimal.horse), 0.62, 0.34, 0.70, 0.36);
  b.right('lumbar', 0.66, 0.35);
  b.poly([0.70, 0.35, 0.75, 0.36, 0.74, 0.41, 0.69, 0.40]);
  b.right('sacral', 0.72, 0.38);
  b.chain([0.74, 0.38, 0.78, 0.42, 0.77, 0.46], weight: 0.01);
  b.right('caudalVar', 0.77, 0.42);
  b.cross(0.52, 0.30);
  b.left('noClavicle', 0.52, 0.30);
  b.rod(0.52, 0.32, 0.46, 0.48, weight: 0.018);
  b.left('scapula', 0.49, 0.40);
  b.rod(0.46, 0.48, 0.44, 0.60);
  b.left('humerus', 0.45, 0.54);
  b.rod(0.44, 0.60, 0.43, 0.72, ink: SchemeInk.accent, weight: 0.022);
  b.left('radiusUlnaFused', 0.435, 0.66);
  b.poly([0.415, 0.72, 0.45, 0.72, 0.45, 0.755, 0.415, 0.755]);
  b.left('carpus', 0.43, 0.735);
  b.rod(0.43, 0.76, 0.425, 0.86, ink: SchemeInk.accent, weight: 0.02);
  b.left('cannonMc3', 0.427, 0.81);
  b.oval(0.424, 0.875, 0.012, 0.012);
  b.left('fetlock', 0.424, 0.875);
  b.rod(0.424, 0.89, 0.418, 0.93, weight: 0.012);
  b.left('pastern', 0.42, 0.91);
  b.rod(0.418, 0.93, 0.414, 0.955, weight: 0.01);
  b.left('coronet', 0.416, 0.942);
  b.poly([0.40, 0.955, 0.43, 0.955, 0.422, 0.985]);
  b.left('coffin', 0.416, 0.97);
  b.poly([0.66, 0.40, 0.76, 0.38, 0.77, 0.50, 0.67, 0.52]);
  b.right('pelvis', 0.71, 0.45);
  b.rod(0.70, 0.50, 0.64, 0.64);
  b.right('femur', 0.67, 0.57);
  b.rod(0.64, 0.64, 0.62, 0.76, weight: 0.02);
  b.right('tibia', 0.63, 0.70);
  b.rod(0.655, 0.64, 0.645, 0.70, weight: 0.006);
  b.right('fibulaReduced', 0.65, 0.67);
  b.poly([0.60, 0.76, 0.645, 0.76, 0.64, 0.81, 0.598, 0.80]);
  b.right('hock', 0.62, 0.785);
  b.rod(0.62, 0.81, 0.612, 0.90, ink: SchemeInk.accent, weight: 0.018);
  b.right('cannonMt3', 0.616, 0.855);
  b.oval(0.61, 0.91, 0.011, 0.011);
  b.right('hindFetlock', 0.61, 0.91);
  b.rod(0.61, 0.925, 0.604, 0.975, weight: 0.01);
  b.right('hindDigit', 0.607, 0.95);
  return b.take();
}

Scheme _carnivoreBone(StudyAnimal animal, {required bool longTail}) {
  final b = _B();
  b.poly([0.28, 0.22, 0.38, 0.18, 0.40, 0.26, 0.32, 0.30, 0.28, 0.27]);
  b.left('skull', 0.34, 0.23);
  b.poly([0.30, 0.28, 0.39, 0.30, 0.38, 0.35, 0.31, 0.33]);
  b.left('mandible', 0.34, 0.32);
  b.series(_cervical(animal), 0.38, 0.28, 0.46, 0.34);
  b.left('cervical', 0.42, 0.31);
  if (longTail) {
    b.rod(0.50, 0.30, 0.53, 0.34, ink: SchemeInk.accent, weight: 0.007);
    b.left('vestigialClavicle', 0.515, 0.32);
  }
  b.rod(0.48, 0.32, 0.44, 0.46, weight: 0.016);
  b.left('scapula', 0.46, 0.39);
  b.rod(0.44, 0.46, 0.42, 0.58);
  b.left('humerus', 0.43, 0.52);
  b.rod(0.42, 0.58, 0.40, 0.70);
  b.left('radius', 0.41, 0.64);
  b.rod(0.445, 0.56, 0.43, 0.70, weight: 0.008);
  b.left('ulna', 0.44, 0.63);
  b.poly([0.39, 0.70, 0.44, 0.70, 0.44, 0.735, 0.39, 0.735]);
  b.left('carpus', 0.415, 0.717);
  b.rod(0.415, 0.74, 0.41, 0.80, weight: 0.012);
  b.left('metacarpus', 0.412, 0.77);
  b.digitsDown(0.41, 0.81);
  b.left('phalanges', 0.41, 0.84);
  b.rod(0.47, 0.34, 0.60, 0.33, weight: 0.016);
  b.right('thoracic', 0.54, 0.33);
  b.series(_lumbar(animal), 0.60, 0.32, 0.70, longTail ? 0.30 : 0.34);
  b.right('lumbar', 0.65, longTail ? 0.30 : 0.33);
  b.poly([0.69, 0.32, 0.73, 0.33, 0.72, 0.38, 0.68, 0.37]);
  b.right('sacral', 0.71, 0.35);
  if (longTail) {
    b.chain([0.72, 0.35, 0.78, 0.28, 0.80, 0.18, 0.77, 0.14], weight: 0.01);
    b.right('caudalLong', 0.78, 0.22);
  } else {
    b.chain([0.72, 0.36, 0.78, 0.40], weight: 0.01);
    b.right('caudalVar', 0.75, 0.38);
  }
  b.poly([0.47, 0.34, 0.60, 0.35, 0.58, 0.50, 0.46, 0.48]);
  b.right('ribs', 0.53, 0.42);
  b.rod(0.47, 0.48, 0.57, 0.50, weight: 0.01);
  b.right('sternum', 0.52, 0.49);
  b.poly([0.66, 0.38, 0.74, 0.40, 0.73, 0.50, 0.65, 0.48]);
  b.right('coxal', 0.70, 0.44);
  b.rod(0.68, 0.49, 0.62, 0.62);
  b.right('femur', 0.65, 0.55);
  b.rod(0.62, 0.62, 0.60, 0.74);
  b.right('tibia', 0.61, 0.68);
  b.rod(0.635, 0.62, 0.62, 0.74, weight: 0.007);
  b.right('fibula', 0.63, 0.68);
  b.poly([0.585, 0.74, 0.63, 0.74, 0.625, 0.78, 0.582, 0.775]);
  b.right('tarsus', 0.605, 0.76);
  b.rod(0.60, 0.78, 0.595, 0.84, weight: 0.01);
  b.right('metatarsus', 0.597, 0.81);
  b.digitsDown(0.595, 0.85);
  b.right('hindPhalanges', 0.595, 0.88);
  return b.take();
}

Scheme _rabbitBone() {
  final b = _B();
  b.poly([0.30, 0.24, 0.38, 0.20, 0.39, 0.28, 0.32, 0.30, 0.30, 0.27]);
  b.left('lightSkull', 0.34, 0.25);
  b.poly([0.31, 0.29, 0.38, 0.31, 0.37, 0.35, 0.32, 0.33]);
  b.left('mandible', 0.34, 0.32);
  b.rod(0.30, 0.30, 0.275, 0.285, ink: SchemeInk.accent, weight: 0.006);
  b.rod(0.30, 0.32, 0.275, 0.325, ink: SchemeInk.accent, weight: 0.005);
  b.left('incisors', 0.29, 0.31);
  b.series(_cervical(StudyAnimal.rabbit), 0.38, 0.30, 0.45, 0.36);
  b.left('cervical', 0.42, 0.33);
  b.rod(0.46, 0.36, 0.43, 0.48, weight: 0.014);
  b.left('scapula', 0.445, 0.42);
  b.rod(0.43, 0.48, 0.42, 0.58, weight: 0.012);
  b.left('humerus', 0.425, 0.53);
  b.rod(0.42, 0.58, 0.41, 0.66, weight: 0.01);
  b.left('radius', 0.415, 0.62);
  b.rod(0.435, 0.57, 0.428, 0.66, weight: 0.006);
  b.left('ulna', 0.432, 0.61);
  b.poly([0.40, 0.66, 0.435, 0.66, 0.435, 0.69, 0.40, 0.69]);
  b.left('carpus', 0.417, 0.675);
  b.rod(0.417, 0.69, 0.414, 0.74, weight: 0.008);
  b.left('metacarpus', 0.415, 0.715);
  b.digitsDown(0.414, 0.75);
  b.left('phalanges', 0.414, 0.78);
  b.rod(0.46, 0.36, 0.58, 0.34, weight: 0.014);
  b.right('thoracic', 0.52, 0.35);
  b.series(_lumbar(StudyAnimal.rabbit), 0.58, 0.34, 0.68, 0.36);
  b.right('lumbar', 0.63, 0.35);
  b.poly([0.67, 0.35, 0.71, 0.36, 0.70, 0.40, 0.66, 0.39]);
  b.right('sacral', 0.69, 0.375);
  b.chain([0.70, 0.38, 0.74, 0.42], weight: 0.008);
  b.right('caudalVar', 0.72, 0.40);
  b.poly([0.46, 0.36, 0.58, 0.37, 0.56, 0.48, 0.45, 0.46]);
  b.right('ribs', 0.51, 0.42);
  b.rod(0.46, 0.46, 0.55, 0.48, weight: 0.009);
  b.right('sternum', 0.50, 0.47);
  b.poly([
    0.64,
    0.38,
    0.76,
    0.40,
    0.75,
    0.52,
    0.64,
    0.50,
  ], ink: SchemeInk.accent);
  b.right('longPelvis', 0.70, 0.45);
  b.rod(0.70, 0.50, 0.62, 0.58, weight: 0.018);
  b.right('femur', 0.66, 0.54);
  b.rod(0.62, 0.58, 0.60, 0.78, ink: SchemeInk.accent, weight: 0.026);
  b.right('largeTibia', 0.61, 0.68);
  b.rod(0.635, 0.66, 0.62, 0.78, weight: 0.007);
  b.right('fibulaPartial', 0.628, 0.72);
  b.poly([0.585, 0.78, 0.63, 0.78, 0.625, 0.82, 0.585, 0.815]);
  b.right('tarsus', 0.605, 0.80);
  b.rod(0.60, 0.82, 0.595, 0.90, weight: 0.012);
  b.right('metatarsus', 0.597, 0.86);
  return b.take();
}

Scheme _turtleBone() {
  final b = _B();
  b.poly([0.26, 0.40, 0.34, 0.36, 0.35, 0.44, 0.28, 0.46, 0.26, 0.43]);
  b.left('anapsidSkull', 0.30, 0.41);
  b.poly([0.27, 0.45, 0.34, 0.46, 0.33, 0.50, 0.28, 0.49]);
  b.left('mandible', 0.30, 0.47);
  b.rod(0.34, 0.44, 0.40, 0.46, weight: 0.012);
  b.left('cervical', 0.37, 0.45);
  b.poly([
    0.38,
    0.30,
    0.52,
    0.22,
    0.66,
    0.32,
    0.64,
    0.50,
    0.40,
    0.52,
  ], ink: SchemeInk.accent);
  b.right('carapace', 0.52, 0.32);
  b.poly([0.40, 0.52, 0.64, 0.50, 0.66, 0.58, 0.40, 0.60]);
  b.right('plastron', 0.52, 0.56);
  b.rod(0.44, 0.34, 0.46, 0.50, weight: 0.006);
  b.rod(0.50, 0.30, 0.51, 0.50, weight: 0.006);
  b.rod(0.56, 0.32, 0.56, 0.50, weight: 0.006);
  b.right('fusedRibs', 0.50, 0.40);
  b.rod(0.42, 0.42, 0.60, 0.44, weight: 0.014);
  b.right('fusedTrunkVertebrae', 0.52, 0.43);
  b.rod(0.46, 0.46, 0.42, 0.50, weight: 0.01);
  b.left('scapulaInside', 0.44, 0.48);
  b.rod(0.48, 0.48, 0.46, 0.54, weight: 0.009);
  b.left('coracoid', 0.47, 0.51);
  b.rod(0.40, 0.50, 0.34, 0.56, weight: 0.012);
  b.left('humerus', 0.37, 0.53);
  b.rod(0.34, 0.56, 0.30, 0.60, weight: 0.01);
  b.left('radius', 0.32, 0.58);
  b.rod(0.35, 0.55, 0.32, 0.60, weight: 0.007);
  b.left('ulna', 0.335, 0.575);
  b.poly([0.29, 0.60, 0.33, 0.60, 0.325, 0.63, 0.292, 0.628]);
  b.left('carpus', 0.31, 0.615);
  b.digitsSide(0.30, 0.62, toLeft: true);
  b.left('manusDigits', 0.27, 0.62);
  b.poly([0.56, 0.46, 0.62, 0.46, 0.62, 0.54, 0.55, 0.54]);
  b.right('pelvisInside', 0.59, 0.50);
  b.rod(0.62, 0.52, 0.68, 0.58, weight: 0.012);
  b.right('femur', 0.65, 0.55);
  b.rod(0.68, 0.58, 0.72, 0.64, weight: 0.01);
  b.right('tibia', 0.70, 0.61);
  b.rod(0.67, 0.59, 0.71, 0.64, weight: 0.006);
  b.right('fibula', 0.69, 0.615);
  b.poly([0.71, 0.64, 0.745, 0.64, 0.74, 0.67, 0.708, 0.668]);
  b.right('tarsus', 0.725, 0.655);
  b.digitsSide(0.74, 0.655, toLeft: false);
  b.right('pesDigits', 0.76, 0.655);
  return b.take();
}

Scheme _caimanBone() {
  final b = _B();
  b.poly([0.24, 0.42, 0.40, 0.38, 0.42, 0.46, 0.28, 0.48, 0.24, 0.45]);
  b.left('elongatedSkull', 0.32, 0.43);
  b.poly([0.26, 0.47, 0.40, 0.48, 0.39, 0.52, 0.27, 0.51]);
  b.left('mandible', 0.33, 0.49);
  for (var i = 0; i < 6; i++) {
    final x = 0.44 + i * 0.025;
    b.poly([
      x,
      0.34,
      x + 0.018,
      0.34,
      x + 0.018,
      0.37,
      x,
      0.37,
    ], ink: SchemeInk.accent);
  }
  b.right('osteoderms', 0.52, 0.35);
  b.poly([0.43, 0.40, 0.60, 0.40, 0.58, 0.52, 0.44, 0.52]);
  b.right('ribs', 0.51, 0.46);
  b.rod(0.46, 0.50, 0.50, 0.515, weight: 0.005);
  b.rod(0.50, 0.50, 0.54, 0.52, weight: 0.005);
  b.rod(0.54, 0.505, 0.58, 0.52, weight: 0.005);
  b.right('gastralia', 0.52, 0.51);
  b.rod(0.43, 0.42, 0.60, 0.43, weight: 0.012);
  b.right('trunkVertebrae', 0.52, 0.425);
  b.chain([0.60, 0.44, 0.70, 0.46, 0.78, 0.50], weight: 0.014);
  b.right('caudalVertebrae', 0.70, 0.47);
  b.rod(0.46, 0.46, 0.44, 0.54, weight: 0.01);
  b.left('scapula', 0.45, 0.50);
  b.rod(0.47, 0.50, 0.45, 0.56, weight: 0.008);
  b.left('coracoid', 0.46, 0.53);
  b.rod(0.44, 0.55, 0.40, 0.60, weight: 0.01);
  b.left('humerus', 0.42, 0.575);
  b.rod(0.40, 0.60, 0.37, 0.64, weight: 0.008);
  b.left('radius', 0.385, 0.62);
  b.rod(0.41, 0.60, 0.385, 0.64, weight: 0.006);
  b.left('ulna', 0.40, 0.62);
  b.poly([0.355, 0.64, 0.39, 0.64, 0.385, 0.665, 0.355, 0.662]);
  b.left('carpus', 0.372, 0.65);
  b.digitsSide(0.36, 0.655, toLeft: true);
  b.left('manusDigits', 0.33, 0.655);
  b.poly([0.56, 0.46, 0.62, 0.47, 0.61, 0.54, 0.55, 0.53]);
  b.right('pelvis', 0.58, 0.50);
  b.rod(0.58, 0.53, 0.56, 0.60, weight: 0.01);
  b.right('femur', 0.57, 0.565);
  b.rod(0.56, 0.60, 0.54, 0.66, weight: 0.009);
  b.right('tibia', 0.55, 0.63);
  b.rod(0.575, 0.60, 0.56, 0.66, weight: 0.006);
  b.right('fibula', 0.568, 0.63);
  b.poly([0.53, 0.66, 0.565, 0.66, 0.56, 0.685, 0.53, 0.682]);
  b.right('tarsus', 0.547, 0.672);
  b.digitsSide(0.555, 0.675, toLeft: false);
  b.right('pesDigits', 0.58, 0.675);
  return b.take();
}

void _horseTorso(_B b) {
  b.poly([
    0.30,
    0.40,
    0.40,
    0.30,
    0.50,
    0.34,
    0.66,
    0.32,
    0.72,
    0.42,
    0.68,
    0.58,
    0.48,
    0.62,
    0.36,
    0.56,
    0.32,
    0.48,
  ], fill: false);
}

void _dogTorso(_B b) {
  b.poly([
    0.32,
    0.42,
    0.40,
    0.32,
    0.52,
    0.34,
    0.62,
    0.38,
    0.64,
    0.50,
    0.58,
    0.60,
    0.44,
    0.60,
    0.36,
    0.52,
  ], fill: false);
}

void _catTorso(_B b) {
  _dogTorso(b);
  b.chain([0.62, 0.42, 0.72, 0.34, 0.78, 0.24], weight: 0.008);
}

void _rabbitTorso(_B b) {
  b.poly([
    0.34,
    0.46,
    0.42,
    0.32,
    0.56,
    0.34,
    0.66,
    0.46,
    0.62,
    0.64,
    0.46,
    0.68,
    0.36,
    0.56,
  ], fill: false);
}

void _turtleShell(_B b) {
  b.poly(
    [0.36, 0.30, 0.52, 0.22, 0.68, 0.32, 0.66, 0.52, 0.38, 0.56],
    ink: SchemeInk.accent,
    fill: false,
  );
  b.poly([0.38, 0.54, 0.66, 0.52, 0.68, 0.62, 0.38, 0.64], fill: false);
}

void _caimanTorso(_B b) {
  b.poly([
    0.26,
    0.46,
    0.42,
    0.40,
    0.58,
    0.40,
    0.64,
    0.46,
    0.78,
    0.50,
    0.64,
    0.56,
    0.42,
    0.56,
    0.28,
    0.50,
  ], fill: false);
}

void _frame(StudyAnimal animal, _B b) {
  switch (animal) {
    case StudyAnimal.horse:
      _horseTorso(b);
    case StudyAnimal.dog:
      _dogTorso(b);
    case StudyAnimal.cat:
      _catTorso(b);
    case StudyAnimal.rabbit:
    case StudyAnimal.guineaPig:
    case StudyAnimal.hamster:
      _rabbitTorso(b);
    case StudyAnimal.turtle:
      _turtleShell(b);
    case StudyAnimal.caiman:
    case StudyAnimal.iguana:
      _caimanTorso(b);
    case StudyAnimal.parrot:
    case StudyAnimal.hen:
      _parrotFrame(b);
    case StudyAnimal.duck:
      _duckFrame(b);
    case StudyAnimal.tiger:
      _tigerTorso(b);
    case StudyAnimal.cow:
    case StudyAnimal.bull:
    case StudyAnimal.sheep:
    case StudyAnimal.pig:
    case StudyAnimal.goat:
    case StudyAnimal.llama:
      _dogTorso(b);
    case StudyAnimal.monkey:
      _catTorso(b);
  }
}

Scheme _digestive(StudyAnimal animal) {
  final b = _B();
  _frame(animal, b);
  switch (animal) {
    case StudyAnimal.horse:
      b.oval(0.32, 0.40, 0.02, 0.018);
      b.left('oral', 0.32, 0.40);
      b.rod(0.34, 0.42, 0.42, 0.46, weight: 0.008);
      b.left('esophagus', 0.38, 0.44);
      b.oval(0.46, 0.48, 0.028, 0.03, ink: SchemeInk.accent);
      b.left('smallStomach', 0.46, 0.48);
      b.chain([0.49, 0.50, 0.54, 0.46, 0.56, 0.54, 0.50, 0.56], weight: 0.008);
      b.left('smallIntestine', 0.52, 0.52);
      b.oval(0.60, 0.50, 0.07, 0.08, ink: SchemeInk.accent);
      b.right('largeCecum', 0.60, 0.50);
      b.chain([0.64, 0.42, 0.68, 0.50, 0.62, 0.58], weight: 0.012);
      b.right('largeColon', 0.66, 0.48);
      b.rod(0.62, 0.56, 0.68, 0.54, weight: 0.007);
      b.right('smallColon', 0.65, 0.55);
      b.rod(0.68, 0.52, 0.71, 0.48, weight: 0.008);
      b.right('rectum', 0.70, 0.50);
    case StudyAnimal.dog:
    case StudyAnimal.cat:
      b.oval(0.34, 0.40, 0.02, 0.018);
      b.left('oral', 0.34, 0.40);
      b.rod(0.36, 0.42, 0.44, 0.46, weight: 0.008);
      b.left('esophagus', 0.40, 0.44);
      b.oval(0.48, 0.48, 0.05, 0.045, ink: SchemeInk.accent);
      b.left('simpleStomach', 0.48, 0.48);
      b.chain([0.52, 0.50, 0.56, 0.44, 0.58, 0.54], weight: 0.008);
      b.left('smallIntestine', 0.55, 0.50);
      b.oval(0.58, 0.56, 0.012, 0.012);
      b.right('smallCecum', 0.58, 0.56);
      b.rod(0.56, 0.54, 0.62, 0.50, weight: 0.01);
      b.right('colon', 0.59, 0.52);
      b.rod(0.62, 0.48, 0.64, 0.44, weight: 0.008);
      b.right('rectum', 0.63, 0.46);
    case StudyAnimal.rabbit:
    case StudyAnimal.guineaPig:
      b.oval(0.36, 0.42, 0.018, 0.016);
      b.left('oral', 0.36, 0.42);
      b.rod(0.38, 0.44, 0.46, 0.48, weight: 0.008);
      b.left('esophagus', 0.42, 0.46);
      b.oval(0.50, 0.46, 0.04, 0.035);
      b.left('stomach', 0.50, 0.46);
      b.chain([0.52, 0.50, 0.48, 0.58], weight: 0.008);
      b.left('smallIntestine', 0.50, 0.54);
      b.oval(0.56, 0.54, 0.09, 0.1, ink: SchemeInk.accent);
      b.right('hugeCecum', 0.56, 0.54);
      b.rod(0.62, 0.48, 0.64, 0.58, weight: 0.012);
      b.right('proximalColon', 0.63, 0.53);
      b.rod(0.64, 0.46, 0.66, 0.40, weight: 0.008);
      b.right('rectum', 0.65, 0.43);
    case StudyAnimal.turtle:
    case StudyAnimal.caiman:
    case StudyAnimal.iguana:
      final nose = animal == StudyAnimal.turtle ? 0.34 : 0.30;
      b.oval(nose, 0.46, 0.016, 0.014);
      b.left('oral', nose, 0.46);
      b.rod(nose + 0.02, 0.47, 0.44, 0.48, weight: 0.007);
      b.left('esophagus', 0.40, 0.475);
      b.oval(0.48, 0.46, 0.04, 0.035);
      b.left('stomach', 0.48, 0.46);
      b.chain([0.52, 0.48, 0.58, 0.42, 0.60, 0.52], weight: 0.008);
      b.right('intestine', 0.56, 0.48);
      b.oval(0.64, 0.50, 0.02, 0.018, ink: SchemeInk.accent);
      b.right('cloaca', 0.64, 0.50);
    case StudyAnimal.parrot:
    case StudyAnimal.hen:
    case StudyAnimal.duck:
      final mouth = animal == StudyAnimal.parrot ? 0.32 : 0.28;
      b.oval(mouth, 0.40, 0.018, 0.014);
      b.left('oral', mouth, 0.40);
      b.rod(mouth + 0.02, 0.42, 0.40, 0.44, weight: 0.007);
      b.left('esophagus', 0.37, 0.43);
      b.oval(0.44, 0.38, 0.03, 0.032, ink: SchemeInk.accent);
      b.left('crop', 0.44, 0.38);
      b.oval(0.50, 0.48, 0.024, 0.03);
      b.left('proventriculus', 0.50, 0.48);
      b.oval(0.56, 0.54, 0.036, 0.028, ink: SchemeInk.accent);
      b.right('gizzard', 0.56, 0.54);
      b.chain([0.58, 0.52, 0.64, 0.44, 0.62, 0.58], weight: 0.008);
      b.right('intestine', 0.62, 0.50);
      b.oval(0.68, 0.48, 0.018, 0.016, ink: SchemeInk.accent);
      b.right('cloaca', 0.68, 0.48);
    case StudyAnimal.tiger:
      b.oval(0.32, 0.38, 0.022, 0.02);
      b.left('oral', 0.32, 0.38);
      b.rod(0.34, 0.40, 0.44, 0.46, weight: 0.008);
      b.left('esophagus', 0.39, 0.43);
      b.oval(0.50, 0.50, 0.055, 0.05, ink: SchemeInk.accent);
      b.left('simpleStomach', 0.50, 0.50);
      b.chain([0.54, 0.52, 0.60, 0.44, 0.62, 0.56], weight: 0.008);
      b.left('smallIntestine', 0.58, 0.50);
      b.oval(0.60, 0.58, 0.012, 0.012);
      b.right('smallCecum', 0.60, 0.58);
      b.rod(0.58, 0.54, 0.66, 0.48, weight: 0.01);
      b.right('colon', 0.62, 0.51);
      b.rod(0.66, 0.46, 0.70, 0.40, weight: 0.008);
      b.right('rectum', 0.68, 0.43);
    case StudyAnimal.cow:
    case StudyAnimal.bull:
    case StudyAnimal.sheep:
    case StudyAnimal.goat:
      b.oval(0.34, 0.40, 0.018, 0.016);
      b.left('oral', 0.34, 0.40);
      b.rod(0.36, 0.42, 0.42, 0.46, weight: 0.008);
      b.left('esophagus', 0.39, 0.44);
      b.oval(0.50, 0.50, 0.07, 0.06, ink: SchemeInk.accent);
      b.left('rumen', 0.50, 0.50);
      b.oval(0.44, 0.42, 0.02, 0.018, ink: SchemeInk.accent);
      b.left('reticulum', 0.44, 0.42);
      b.oval(0.56, 0.42, 0.018, 0.02);
      b.right('omasum', 0.56, 0.42);
      b.oval(0.58, 0.52, 0.022, 0.02, ink: SchemeInk.accent);
      b.right('abomasum', 0.58, 0.52);
      b.chain([0.60, 0.54, 0.64, 0.46, 0.62, 0.58], weight: 0.008);
      b.left('smallIntestine', 0.62, 0.52);
      b.rod(0.62, 0.56, 0.68, 0.50, weight: 0.01);
      b.right('colon', 0.65, 0.53);
      b.rod(0.68, 0.48, 0.70, 0.44, weight: 0.008);
      b.right('rectum', 0.69, 0.46);
    case StudyAnimal.llama:
      b.oval(0.34, 0.40, 0.018, 0.016);
      b.left('oral', 0.34, 0.40);
      b.rod(0.36, 0.42, 0.42, 0.46, weight: 0.008);
      b.left('esophagus', 0.39, 0.44);
      b.oval(0.48, 0.50, 0.06, 0.055, ink: SchemeInk.accent);
      b.left('compartment1', 0.48, 0.50);
      b.oval(0.56, 0.44, 0.02, 0.018, ink: SchemeInk.accent);
      b.right('compartment2', 0.56, 0.44);
      b.oval(0.60, 0.54, 0.024, 0.02);
      b.right('compartment3', 0.60, 0.54);
      b.chain([0.62, 0.54, 0.66, 0.46], weight: 0.008);
      b.left('smallIntestine', 0.64, 0.50);
      b.rod(0.64, 0.52, 0.68, 0.48, weight: 0.01);
      b.right('colon', 0.66, 0.50);
      b.rod(0.68, 0.46, 0.70, 0.42, weight: 0.008);
      b.right('rectum', 0.69, 0.44);
    case StudyAnimal.pig:
    case StudyAnimal.monkey:
    case StudyAnimal.hamster:
      b.oval(0.34, 0.40, 0.02, 0.018);
      b.left('oral', 0.34, 0.40);
      b.rod(0.36, 0.42, 0.44, 0.46, weight: 0.008);
      b.left('esophagus', 0.40, 0.44);
      b.oval(0.50, 0.48, 0.045, 0.04, ink: SchemeInk.accent);
      b.left('simpleStomach', 0.50, 0.48);
      b.chain([0.54, 0.50, 0.58, 0.44, 0.60, 0.54], weight: 0.008);
      b.left('smallIntestine', 0.56, 0.50);
      b.rod(0.58, 0.52, 0.64, 0.48, weight: 0.01);
      b.right('colon', 0.61, 0.50);
      b.rod(0.64, 0.46, 0.66, 0.42, weight: 0.008);
      b.right('rectum', 0.65, 0.44);
  }
  return b.take();
}

Scheme _respiratory(StudyAnimal animal) {
  final b = _B();
  _frame(animal, b);
  switch (animal) {
    case StudyAnimal.horse:
      _mammalLungs(b, nose: 0.31, larynx: 0.38, lungsX: 0.55, big: true);
    case StudyAnimal.dog:
    case StudyAnimal.cat:
      _mammalLungs(b, nose: 0.33, larynx: 0.40, lungsX: 0.52, big: false);
    case StudyAnimal.rabbit:
    case StudyAnimal.guineaPig:
    case StudyAnimal.hamster:
      _mammalLungs(b, nose: 0.36, larynx: 0.42, lungsX: 0.54, big: false);
    case StudyAnimal.turtle:
    case StudyAnimal.iguana:
      b.oval(0.32, 0.40, 0.012, 0.01);
      b.left('nares', 0.32, 0.40);
      b.rod(0.34, 0.42, 0.46, 0.40, weight: 0.008);
      b.left('trachea', 0.40, 0.41);
      b.rod(0.46, 0.40, 0.50, 0.34, weight: 0.006);
      b.rod(0.46, 0.40, 0.56, 0.34, weight: 0.006);
      b.left('bronchi', 0.50, 0.36);
      b.oval(0.52, 0.32, 0.08, 0.035, ink: SchemeInk.accent);
      b.right('dorsalLungs', 0.52, 0.32);
      b.cross(0.52, 0.48);
      b.right('noDiaphragm', 0.52, 0.48);
    case StudyAnimal.caiman:
      b.oval(0.27, 0.45, 0.012, 0.01);
      b.left('nares', 0.27, 0.45);
      b.rod(0.29, 0.45, 0.46, 0.44, weight: 0.008);
      b.left('trachea', 0.38, 0.445);
      b.rod(0.46, 0.44, 0.50, 0.40, weight: 0.006);
      b.rod(0.46, 0.44, 0.54, 0.40, weight: 0.006);
      b.left('bronchi', 0.50, 0.42);
      b.oval(0.54, 0.40, 0.06, 0.04);
      b.right('lungs', 0.54, 0.40);
      b.rod(0.58, 0.44, 0.62, 0.50, ink: SchemeInk.accent, weight: 0.016);
      b.right('diaphragmaticMuscle', 0.60, 0.47);
    case StudyAnimal.parrot:
    case StudyAnimal.hen:
    case StudyAnimal.duck:
      final nose = animal == StudyAnimal.parrot ? 0.30 : 0.26;
      b.oval(nose, 0.38, 0.012, 0.01);
      b.left('nares', nose, 0.38);
      b.rod(nose + 0.02, 0.40, 0.46, 0.44, weight: 0.008);
      b.left('trachea', 0.40, 0.42);
      b.oval(0.46, 0.46, 0.014, 0.012, ink: SchemeInk.accent);
      b.left('syrinx', 0.46, 0.46);
      b.oval(0.54, 0.40, 0.045, 0.04);
      b.right('lungs', 0.54, 0.40);
      b.oval(0.48, 0.30, 0.028, 0.02, ink: SchemeInk.accent);
      b.oval(0.62, 0.32, 0.032, 0.022, ink: SchemeInk.accent);
      b.oval(0.60, 0.52, 0.03, 0.02, ink: SchemeInk.accent);
      b.right('airSacs', 0.60, 0.34);
      b.cross(0.54, 0.56);
      b.left('noMammalDiaphragm', 0.54, 0.56);
    case StudyAnimal.tiger:
      _mammalLungs(b, nose: 0.30, larynx: 0.38, lungsX: 0.54, big: true);
    case StudyAnimal.cow:
    case StudyAnimal.bull:
      _mammalLungs(b, nose: 0.30, larynx: 0.38, lungsX: 0.54, big: true);
    case StudyAnimal.sheep:
    case StudyAnimal.goat:
    case StudyAnimal.llama:
    case StudyAnimal.pig:
    case StudyAnimal.monkey:
      _mammalLungs(b, nose: 0.34, larynx: 0.40, lungsX: 0.52, big: false);
  }
  return b.take();
}

void _mammalLungs(
  _B b, {
  required double nose,
  required double larynx,
  required double lungsX,
  required bool big,
}) {
  b.oval(nose, 0.36, 0.012, 0.01);
  b.left('nares', nose, 0.36);
  b.oval(larynx, 0.40, 0.014, 0.012);
  b.left('larynx', larynx, 0.40);
  b.rod(larynx + 0.01, 0.42, lungsX - 0.06, 0.46, weight: 0.008);
  b.left('trachea', (larynx + lungsX) / 2, 0.44);
  b.rod(lungsX - 0.04, 0.46, lungsX - 0.02, 0.40, weight: 0.006);
  b.rod(lungsX - 0.04, 0.46, lungsX + 0.04, 0.40, weight: 0.006);
  b.left('bronchi', lungsX, 0.43);
  b.oval(lungsX, 0.42, big ? 0.09 : 0.07, big ? 0.08 : 0.06);
  b.right('lungs', lungsX, 0.42);
  b.chain([
    lungsX + 0.06,
    0.34,
    lungsX + 0.1,
    0.46,
    lungsX + 0.04,
    0.56,
  ], weight: 0.008);
  b.right('diaphragm', lungsX + 0.08, 0.48);
}

Scheme _circulatory(StudyAnimal animal) {
  final b = _B();
  if (animal == StudyAnimal.turtle || animal == StudyAnimal.iguana) {
    b.poly([
      0.40,
      0.34,
      0.50,
      0.28,
      0.60,
      0.34,
      0.62,
      0.48,
      0.50,
      0.70,
      0.38,
      0.48,
    ]);
    b.chain([0.40, 0.42, 0.60, 0.42], weight: 0.004);
    b.rod(0.50, 0.66, 0.50, 0.52, weight: 0.004);
    b.left('rightAtrium', 0.44, 0.38);
    b.right('leftAtrium', 0.56, 0.38);
    b.left('ventricle', 0.50, 0.56);
    b.rod(0.46, 0.46, 0.34, 0.24, weight: 0.01);
    b.rod(0.54, 0.46, 0.66, 0.24, weight: 0.01);
    b.right('aorticArches', 0.62, 0.30);
    b.rod(0.50, 0.40, 0.58, 0.22, weight: 0.008);
    b.left('pulmonaryArtery', 0.54, 0.30);
    return b.take();
  }
  b.poly([
    0.40,
    0.32,
    0.50,
    0.24,
    0.60,
    0.32,
    0.64,
    0.46,
    0.56,
    0.68,
    0.44,
    0.68,
    0.36,
    0.46,
  ]);
  b.chain([0.38, 0.42, 0.62, 0.42], weight: 0.004);
  b.rod(0.50, 0.32, 0.50, 0.66, weight: 0.005);
  b.left('rightAtrium', 0.44, 0.36);
  b.right('leftAtrium', 0.56, 0.36);
  b.left('rightVentricle', 0.44, 0.54);
  b.right('leftVentricle', 0.56, 0.54);
  if (animal == StudyAnimal.caiman) {
    b.rod(0.46, 0.34, 0.34, 0.16, weight: 0.01);
    b.left('rightAorta', 0.38, 0.22);
    b.rod(0.54, 0.34, 0.66, 0.16, weight: 0.01);
    b.right('leftAorta', 0.62, 0.22);
    b.rod(0.40, 0.20, 0.60, 0.20, ink: SchemeInk.accent, weight: 0.008);
    b.right('panizza', 0.50, 0.20);
  } else if (animal == StudyAnimal.parrot ||
      animal == StudyAnimal.duck ||
      animal == StudyAnimal.hen) {
    b.chain([0.56, 0.34, 0.68, 0.18], weight: 0.012);
    b.right('rightAorticArch', 0.64, 0.24);
    b.rod(0.44, 0.30, 0.36, 0.16, weight: 0.01);
    b.left('venaCava', 0.40, 0.22);
  } else {
    b.chain([0.56, 0.34, 0.64, 0.22, 0.70, 0.28], weight: 0.012);
    b.right('aorta', 0.66, 0.24);
    b.rod(0.44, 0.30, 0.40, 0.16, weight: 0.01);
    b.left('venaCava', 0.42, 0.22);
  }
  b.rod(0.52, 0.34, 0.60, 0.18, weight: 0.008);
  b.left('pulmonaryArtery', 0.56, 0.24);
  return b.take();
}

Scheme _urinary(StudyAnimal animal) {
  final b = _B();
  _frame(animal, b);
  switch (animal) {
    case StudyAnimal.horse:
      b.poly([
        0.56,
        0.40,
        0.62,
        0.38,
        0.64,
        0.46,
        0.58,
        0.48,
        0.55,
        0.44,
      ], ink: SchemeInk.accent);
      b.right('rightKidneyHeart', 0.60, 0.43);
      b.oval(0.52, 0.46, 0.03, 0.04);
      b.left('leftKidney', 0.52, 0.46);
      b.rod(0.58, 0.48, 0.56, 0.56, weight: 0.005);
      b.left('ureter', 0.57, 0.52);
      b.oval(0.56, 0.58, 0.03, 0.025);
      b.right('bladder', 0.56, 0.58);
      b.rod(0.56, 0.60, 0.56, 0.66, weight: 0.006);
      b.right('urethra', 0.56, 0.63);
    case StudyAnimal.dog:
    case StudyAnimal.cat:
    case StudyAnimal.rabbit:
    case StudyAnimal.cow:
    case StudyAnimal.bull:
    case StudyAnimal.sheep:
    case StudyAnimal.goat:
    case StudyAnimal.llama:
    case StudyAnimal.guineaPig:
    case StudyAnimal.hamster:
    case StudyAnimal.pig:
    case StudyAnimal.monkey:
      b.oval(0.50, 0.44, 0.028, 0.04);
      b.oval(0.58, 0.44, 0.028, 0.04);
      b.left('kidney', 0.54, 0.44);
      b.rod(0.54, 0.48, 0.54, 0.56, weight: 0.005);
      b.left('ureter', 0.54, 0.52);
      b.oval(0.54, 0.58, 0.03, 0.025);
      b.right('bladder', 0.54, 0.58);
      b.rod(0.54, 0.60, 0.54, 0.66, weight: 0.006);
      b.right('urethra', 0.54, 0.63);
    case StudyAnimal.turtle:
    case StudyAnimal.iguana:
      b.oval(0.48, 0.40, 0.025, 0.03);
      b.oval(0.56, 0.40, 0.025, 0.03);
      b.left('kidney', 0.52, 0.40);
      b.rod(0.52, 0.43, 0.52, 0.50, weight: 0.005);
      b.left('ureter', 0.52, 0.46);
      b.oval(0.50, 0.54, 0.03, 0.025);
      b.right('bladder', 0.50, 0.54);
      b.oval(0.60, 0.56, 0.02, 0.018, ink: SchemeInk.accent);
      b.right('cloaca', 0.60, 0.56);
    case StudyAnimal.caiman:
      b.oval(0.50, 0.44, 0.025, 0.03);
      b.oval(0.58, 0.44, 0.025, 0.03);
      b.left('kidney', 0.54, 0.44);
      b.rod(0.56, 0.47, 0.62, 0.52, weight: 0.005);
      b.left('ureter', 0.59, 0.50);
      b.oval(0.66, 0.52, 0.02, 0.018, ink: SchemeInk.accent);
      b.right('cloaca', 0.66, 0.52);
      b.cross(0.58, 0.56);
      b.right('noBladder', 0.58, 0.56);
    case StudyAnimal.parrot:
    case StudyAnimal.hen:
    case StudyAnimal.duck:
      b.oval(0.50, 0.40, 0.03, 0.035);
      b.oval(0.58, 0.40, 0.03, 0.035);
      b.left('kidney', 0.54, 0.40);
      b.rod(0.56, 0.44, 0.64, 0.50, weight: 0.005);
      b.left('ureter', 0.60, 0.47);
      b.oval(0.68, 0.50, 0.02, 0.018, ink: SchemeInk.accent);
      b.right('cloaca', 0.68, 0.50);
      b.cross(0.58, 0.54);
      b.right('noBladder', 0.58, 0.54);
    case StudyAnimal.tiger:
      b.oval(0.48, 0.42, 0.034, 0.046);
      b.oval(0.58, 0.42, 0.034, 0.046);
      b.left('kidney', 0.53, 0.42);
      b.rod(0.53, 0.47, 0.53, 0.56, weight: 0.006);
      b.left('ureter', 0.53, 0.52);
      b.oval(0.53, 0.60, 0.036, 0.03);
      b.right('bladder', 0.53, 0.60);
      b.rod(0.53, 0.63, 0.53, 0.70, weight: 0.007);
      b.right('urethra', 0.53, 0.66);
  }
  return b.take();
}

Scheme _nervous(StudyAnimal animal) {
  final b = _B();
  if (animal == StudyAnimal.parrot ||
      animal == StudyAnimal.duck ||
      animal == StudyAnimal.hen) {
    b.poly([0.30, 0.36, 0.50, 0.30, 0.52, 0.52, 0.32, 0.54], fill: false);
    b.chain([0.50, 0.44, 0.70, 0.42], weight: 0.01);
    b.oval(0.33, 0.40, 0.012, 0.01);
    b.left('olfactoryBulb', 0.33, 0.40);
    b.oval(0.39, 0.40, 0.036, 0.03);
    b.left('cerebrum', 0.39, 0.40);
    b.oval(0.44, 0.50, 0.02, 0.016, ink: SchemeInk.accent);
    b.left('opticLobe', 0.44, 0.50);
    b.oval(0.47, 0.32, 0.026, 0.024, ink: SchemeInk.accent);
    b.right('cerebellum', 0.47, 0.32);
    b.oval(0.46, 0.44, 0.014, 0.014);
    b.right('brainstem', 0.46, 0.44);
    b.rod(0.50, 0.46, 0.68, 0.44, weight: 0.01);
    b.right('spinalCord', 0.60, 0.45);
    return b.take();
  }
  final long = animal == StudyAnimal.caiman;
  b.poly([0.28, 0.40, 0.46, 0.32, 0.48, 0.48, 0.30, 0.50], fill: false);
  if (long) {
    b.chain([0.46, 0.42, 0.62, 0.44, 0.78, 0.50], weight: 0.008);
  } else if (animal == StudyAnimal.turtle) {
    b.poly([0.46, 0.34, 0.64, 0.30, 0.62, 0.52, 0.48, 0.50], fill: false);
  } else if (animal == StudyAnimal.tiger) {
    b.chain([0.46, 0.44, 0.78, 0.26], weight: 0.012);
  } else {
    b.chain([0.46, 0.44, 0.70, 0.42], weight: 0.01);
  }
  b.oval(0.32, 0.40, 0.018, 0.016, ink: SchemeInk.accent);
  b.left('olfactoryBulb', 0.32, 0.40);
  b.oval(0.38, 0.40, 0.04, 0.035);
  b.left('cerebrum', 0.38, 0.40);
  b.oval(0.44, 0.36, 0.02, 0.02);
  b.right('cerebellum', 0.44, 0.36);
  b.oval(0.42, 0.46, 0.018, 0.02);
  b.left('brainstem', 0.42, 0.46);
  if (long) {
    b.rod(0.46, 0.46, 0.76, 0.52, weight: 0.01);
    b.right('spinalCordTail', 0.64, 0.50);
  } else if (animal == StudyAnimal.tiger) {
    b.rod(0.46, 0.46, 0.76, 0.30, weight: 0.012);
    b.right('spinalCord', 0.64, 0.36);
  } else {
    b.rod(0.46, 0.46, 0.68, 0.44, weight: 0.01);
    b.right('spinalCord', 0.58, 0.45);
  }
  return b.take();
}

Scheme _muscular(StudyAnimal animal) {
  final b = _B();
  _frame(animal, b);
  switch (animal) {
    case StudyAnimal.horse:
      b.rod(0.34, 0.38, 0.46, 0.42, ink: SchemeInk.accent, weight: 0.02);
      b.left('neckMuscles', 0.40, 0.40);
      b.rod(0.48, 0.34, 0.66, 0.34, ink: SchemeInk.accent, weight: 0.016);
      b.right('epaxial', 0.57, 0.34);
      b.rod(0.46, 0.48, 0.43, 0.70, weight: 0.016);
      b.left('thoracicLimbMuscles', 0.445, 0.58);
      b.rod(0.48, 0.50, 0.64, 0.54, weight: 0.02);
      b.left('abdominalWall', 0.56, 0.52);
      b.rod(0.66, 0.48, 0.62, 0.72, weight: 0.016);
      b.right('pelvicLimbMuscles', 0.64, 0.60);
      b.rod(0.43, 0.74, 0.425, 0.86, ink: SchemeInk.accent, weight: 0.01);
      b.left('stayApparatus', 0.427, 0.80);
    case StudyAnimal.dog:
    case StudyAnimal.cat:
    case StudyAnimal.cow:
    case StudyAnimal.bull:
    case StudyAnimal.sheep:
    case StudyAnimal.goat:
    case StudyAnimal.llama:
    case StudyAnimal.guineaPig:
    case StudyAnimal.hamster:
    case StudyAnimal.pig:
    case StudyAnimal.monkey:
      b.rod(0.36, 0.40, 0.46, 0.42, ink: SchemeInk.accent, weight: 0.016);
      b.left('neckMuscles', 0.41, 0.41);
      b.rod(0.48, 0.36, 0.60, 0.36, ink: SchemeInk.accent, weight: 0.014);
      b.right('epaxial', 0.54, 0.36);
      b.rod(0.44, 0.48, 0.41, 0.66, weight: 0.014);
      b.left('thoracicLimbMuscles', 0.425, 0.56);
      b.rod(0.46, 0.50, 0.58, 0.54, weight: 0.016);
      b.left('abdominalWall', 0.52, 0.52);
      b.rod(0.60, 0.48, 0.58, 0.66, weight: 0.014);
      b.right('pelvicLimbMuscles', 0.59, 0.56);
      final tailY = animal == StudyAnimal.cat || animal == StudyAnimal.monkey
          ? 0.30
          : 0.42;
      b.rod(0.62, 0.42, 0.74, tailY, ink: SchemeInk.accent, weight: 0.01);
      b.right('tailMuscles', 0.70, (0.42 + tailY) / 2);
    case StudyAnimal.rabbit:
      b.rod(0.38, 0.40, 0.46, 0.44, ink: SchemeInk.accent, weight: 0.014);
      b.left('neckMuscles', 0.42, 0.42);
      b.rod(0.48, 0.36, 0.60, 0.38, ink: SchemeInk.accent, weight: 0.014);
      b.right('epaxial', 0.54, 0.37);
      b.rod(0.44, 0.50, 0.42, 0.64, weight: 0.012);
      b.left('thoracicLimbMuscles', 0.43, 0.56);
      b.rod(0.46, 0.52, 0.58, 0.58, weight: 0.016);
      b.left('abdominalWall', 0.52, 0.55);
      b.rod(0.60, 0.50, 0.58, 0.72, ink: SchemeInk.accent, weight: 0.022);
      b.right('pelvicExtensors', 0.59, 0.62);
    case StudyAnimal.turtle:
      b.rod(0.32, 0.42, 0.40, 0.46, ink: SchemeInk.accent, weight: 0.014);
      b.left('neckRetractors', 0.36, 0.44);
      b.rod(0.46, 0.36, 0.60, 0.38, weight: 0.012);
      b.right('axialUnderShell', 0.53, 0.37);
      b.rod(0.38, 0.54, 0.30, 0.62, weight: 0.012);
      b.rod(0.62, 0.54, 0.70, 0.62, weight: 0.012);
      b.left('limbMuscles', 0.34, 0.58);
    case StudyAnimal.caiman:
    case StudyAnimal.iguana:
      b.oval(0.36, 0.46, 0.03, 0.02, ink: SchemeInk.accent);
      b.left('jawAdductors', 0.36, 0.46);
      b.rod(0.44, 0.40, 0.60, 0.41, ink: SchemeInk.accent, weight: 0.014);
      b.right('epaxial', 0.52, 0.405);
      b.rod(0.44, 0.52, 0.38, 0.62, weight: 0.012);
      b.left('limbMuscles', 0.41, 0.57);
      b.rod(0.60, 0.46, 0.76, 0.50, ink: SchemeInk.accent, weight: 0.016);
      b.right('tailMuscles', 0.68, 0.48);
    case StudyAnimal.parrot:
    case StudyAnimal.hen:
      b.rod(0.48, 0.48, 0.58, 0.58, ink: SchemeInk.accent, weight: 0.022);
      b.left('pectoralis', 0.53, 0.53);
      b.rod(0.46, 0.36, 0.34, 0.30, ink: SchemeInk.accent, weight: 0.014);
      b.right('wingMuscles', 0.40, 0.33);
      b.rod(0.36, 0.36, 0.44, 0.40, weight: 0.012);
      b.left('neckMuscles', 0.40, 0.38);
      b.rod(0.52, 0.62, 0.48, 0.72, weight: 0.012);
      b.rod(0.52, 0.62, 0.56, 0.72, weight: 0.012);
      b.right('gripFlexors', 0.52, 0.68);
    case StudyAnimal.duck:
      b.rod(0.48, 0.46, 0.60, 0.54, ink: SchemeInk.accent, weight: 0.02);
      b.left('pectoralis', 0.54, 0.50);
      b.rod(0.52, 0.36, 0.38, 0.30, ink: SchemeInk.accent, weight: 0.014);
      b.right('wingMuscles', 0.45, 0.33);
      b.rod(0.36, 0.40, 0.46, 0.42, weight: 0.012);
      b.left('neckMuscles', 0.41, 0.41);
      b.poly([
        0.48,
        0.68,
        0.56,
        0.58,
        0.64,
        0.68,
        0.56,
        0.64,
      ], ink: SchemeInk.accent);
      b.right('paddleMuscles', 0.56, 0.64);
    case StudyAnimal.tiger:
      b.oval(0.34, 0.36, 0.04, 0.028, ink: SchemeInk.accent);
      b.left('jawAdductors', 0.34, 0.36);
      b.rod(0.46, 0.32, 0.66, 0.32, ink: SchemeInk.accent, weight: 0.018);
      b.right('epaxial', 0.56, 0.32);
      b.rod(0.42, 0.48, 0.36, 0.70, weight: 0.02);
      b.left('thoracicLimbMuscles', 0.39, 0.58);
      b.rod(0.44, 0.50, 0.62, 0.56, weight: 0.018);
      b.left('abdominalWall', 0.53, 0.53);
      b.rod(0.64, 0.48, 0.56, 0.74, ink: SchemeInk.accent, weight: 0.026);
      b.right('leapExtensors', 0.60, 0.62);
      b.rod(0.68, 0.40, 0.78, 0.24, ink: SchemeInk.accent, weight: 0.012);
      b.right('tailMuscles', 0.74, 0.30);
  }
  return b.take();
}

Scheme _reproductive(StudyAnimal animal) {
  final b = _B();
  if (animal == StudyAnimal.parrot ||
      animal == StudyAnimal.duck ||
      animal == StudyAnimal.hen) {
    b.chain([0.50, 0.16, 0.50, 0.88], weight: 0.003);
    b.oval(0.36, 0.48, 0.028, 0.04);
    b.left('testis', 0.36, 0.48);
    b.rod(0.38, 0.52, 0.44, 0.68, weight: 0.006);
    b.left('deferens', 0.41, 0.60);
    if (animal == StudyAnimal.duck || animal == StudyAnimal.hen) {
      b.rod(0.44, 0.68, 0.46, 0.78, ink: SchemeInk.accent, weight: 0.012);
      b.left('phallus', 0.45, 0.73);
    }
    b.oval(0.62, 0.40, 0.02, 0.024, ink: SchemeInk.accent);
    b.right('leftOvary', 0.62, 0.40);
    b.rod(0.62, 0.43, 0.66, 0.64, weight: 0.01);
    b.right('oviduct', 0.64, 0.53);
    b.oval(0.50, 0.76, 0.024, 0.02, ink: SchemeInk.accent);
    b.right('cloaca', 0.50, 0.76);
    return b.take();
  }
  b.chain([0.50, 0.16, 0.50, 0.88], weight: 0.003);
  b.oval(0.36, 0.62, 0.03, 0.04);
  b.left('testis', 0.36, 0.62);
  final reptile =
      animal == StudyAnimal.turtle ||
      animal == StudyAnimal.caiman ||
      animal == StudyAnimal.iguana;
  if (!reptile) {
    b.oval(0.40, 0.60, 0.016, 0.02);
    b.left('epididymis', 0.40, 0.60);
  }
  b.rod(0.38, 0.58, 0.40, 0.42, weight: 0.006);
  b.left('deferens', 0.39, 0.50);
  if (reptile) {
    b.rod(0.40, 0.42, 0.44, 0.34, ink: SchemeInk.accent, weight: 0.012);
    b.left('phallus', 0.42, 0.38);
  } else {
    b.rod(0.40, 0.42, 0.44, 0.30, weight: 0.012);
    b.left('penis', 0.42, 0.36);
  }
  b.oval(0.60, 0.40, 0.02, 0.025);
  b.right('ovary', 0.60, 0.40);
  if (reptile) {
    b.rod(0.60, 0.43, 0.64, 0.62, weight: 0.01);
    b.right('oviduct', 0.62, 0.52);
    b.oval(0.50, 0.74, 0.025, 0.02, ink: SchemeInk.accent);
    b.right('cloaca', 0.50, 0.74);
  } else {
    b.rod(0.58, 0.44, 0.64, 0.52, weight: 0.012);
    b.right('uterineHorn', 0.61, 0.48);
    if (animal == StudyAnimal.rabbit || animal == StudyAnimal.guineaPig) {
      b.oval(0.62, 0.56, 0.01, 0.01, ink: SchemeInk.accent);
      b.oval(0.66, 0.56, 0.01, 0.01, ink: SchemeInk.accent);
      b.right('duplexCervix', 0.64, 0.56);
    } else {
      b.oval(0.64, 0.56, 0.02, 0.018);
      b.right('uterineBody', 0.64, 0.56);
    }
    b.rod(0.64, 0.58, 0.64, 0.70, weight: 0.012);
    b.right('vagina', 0.64, 0.64);
  }
  if (animal == StudyAnimal.cow ||
      animal == StudyAnimal.sheep ||
      animal == StudyAnimal.goat ||
      animal == StudyAnimal.llama) {
    b.oval(0.66, 0.78, 0.028, 0.02, ink: SchemeInk.accent);
    b.right('udder', 0.66, 0.78);
  }
  return b.take();
}

Scheme _birdBone({required bool parrot, bool hen = false}) {
  final b = _B();
  if (parrot) {
    b.chain(
      [0.36, 0.18, 0.26, 0.22, 0.24, 0.32, 0.32, 0.28],
      ink: SchemeInk.accent,
      weight: 0.014,
    );
    b.poly([0.32, 0.20, 0.40, 0.16, 0.42, 0.26, 0.34, 0.28]);
    b.left('hookedBeak', 0.30, 0.24);
    b.cross(0.28, 0.30);
    b.left('noTeeth', 0.28, 0.30);
  } else if (hen) {
    b.poly([0.28, 0.22, 0.40, 0.20, 0.40, 0.30, 0.30, 0.30]);
    b.cross(0.34, 0.32);
    b.left('noTeeth', 0.34, 0.32);
  } else {
    b.poly([
      0.22,
      0.24,
      0.40,
      0.22,
      0.40,
      0.32,
      0.22,
      0.31,
    ], ink: SchemeInk.accent);
    b.left('broadBeak', 0.30, 0.26);
    b.rod(0.26, 0.27, 0.36, 0.27, weight: 0.003);
    b.rod(0.26, 0.285, 0.36, 0.285, weight: 0.003);
    b.left('filterLamellae', 0.31, 0.278);
    b.cross(0.34, 0.33);
    b.left('noTeeth', 0.34, 0.33);
  }
  b.chain([0.40, 0.26, 0.46, 0.32, 0.50, 0.36], weight: 0.012);
  b.left('cervical', 0.45, 0.32);
  b.chain(
    [0.50, 0.40, 0.54, 0.50, 0.60, 0.40],
    ink: SchemeInk.accent,
    weight: 0.012,
  );
  b.left('furcula', 0.54, 0.48);
  b.rod(0.52, 0.38, 0.60, 0.34, weight: 0.006);
  b.rod(0.54, 0.38, 0.62, 0.40, weight: 0.006);
  b.right('ribs', 0.58, 0.37);
  b.poly([
    0.52,
    0.46,
    0.64,
    0.44,
    0.62,
    0.66,
    0.54,
    0.68,
  ], ink: SchemeInk.accent);
  b.right('keel', 0.58, 0.56);
  b.poly([
    0.58,
    0.32,
    0.70,
    0.32,
    0.70,
    0.40,
    0.58,
    0.40,
  ], ink: SchemeInk.accent);
  b.right('synsacrum', 0.64, 0.36);
  b.poly([0.70, 0.34, 0.77, 0.32, 0.75, 0.40, 0.69, 0.40]);
  b.right('pygostyle', 0.73, 0.36);
  b.rod(0.52, 0.40, 0.44, 0.48, weight: 0.016);
  b.left('humerus', 0.48, 0.44);
  b.oval(0.48, 0.42, 0.012, 0.01, ink: SchemeInk.accent);
  b.left('pneumaticBones', 0.48, 0.40);
  b.rod(0.44, 0.48, 0.36, 0.42, weight: 0.01);
  b.left('radius', 0.40, 0.45);
  b.rod(0.44, 0.50, 0.36, 0.48, weight: 0.012);
  b.left('ulna', 0.40, 0.49);
  b.rod(0.36, 0.45, 0.30, 0.40, ink: SchemeInk.accent, weight: 0.014);
  b.left('carpometacarpus', 0.33, 0.42);
  b.rod(0.64, 0.40, 0.60, 0.52, weight: 0.014);
  b.right('femur', 0.62, 0.46);
  b.rod(0.60, 0.52, 0.58, 0.66, ink: SchemeInk.accent, weight: 0.016);
  b.right('tibiotarsus', 0.59, 0.59);
  b.rod(0.58, 0.66, 0.57, 0.76, weight: 0.012);
  b.right('tarsometatarsus', 0.575, 0.71);
  if (parrot) {
    b.rod(0.57, 0.76, 0.54, 0.84, weight: 0.006);
    b.rod(0.57, 0.76, 0.61, 0.84, weight: 0.006);
    b.rod(0.57, 0.76, 0.54, 0.70, weight: 0.006);
    b.rod(0.57, 0.76, 0.62, 0.72, weight: 0.006);
    b.right('zygodactyl', 0.58, 0.80);
  } else if (!hen) {
    b.poly([
      0.50,
      0.86,
      0.57,
      0.76,
      0.65,
      0.86,
      0.61,
      0.87,
      0.57,
      0.80,
      0.53,
      0.87,
    ], ink: SchemeInk.accent);
    b.rod(0.57, 0.76, 0.50, 0.86, weight: 0.005);
    b.rod(0.57, 0.76, 0.57, 0.88, weight: 0.005);
    b.rod(0.57, 0.76, 0.65, 0.86, weight: 0.005);
    b.right('webMembrane', 0.57, 0.84);
  }
  return b.take();
}

Scheme _tigerBone() {
  final b = _B();
  const animal = StudyAnimal.tiger;
  b.poly([
    0.22,
    0.18,
    0.42,
    0.12,
    0.44,
    0.26,
    0.30,
    0.32,
    0.22,
    0.28,
  ], ink: SchemeInk.accent);
  b.left('robustSkull', 0.32, 0.20);
  b.rod(0.26, 0.26, 0.24, 0.36, ink: SchemeInk.accent, weight: 0.009);
  b.rod(0.30, 0.28, 0.28, 0.37, ink: SchemeInk.accent, weight: 0.009);
  b.left('largeCanines', 0.27, 0.32);
  b.poly([0.28, 0.30, 0.42, 0.32, 0.41, 0.40, 0.29, 0.38]);
  b.left('mandible', 0.35, 0.35);
  b.series(_cervical(animal), 0.42, 0.28, 0.50, 0.34);
  b.left('cervical', 0.46, 0.31);
  b.rod(0.52, 0.30, 0.56, 0.34, ink: SchemeInk.accent, weight: 0.007);
  b.left('vestigialClavicle', 0.54, 0.32);
  b.rod(0.52, 0.34, 0.44, 0.50, weight: 0.02);
  b.left('scapula', 0.48, 0.42);
  b.rod(0.44, 0.50, 0.38, 0.66, ink: SchemeInk.accent, weight: 0.028);
  b.left('largeHumerus', 0.41, 0.58);
  b.rod(0.38, 0.66, 0.35, 0.76, weight: 0.016);
  b.left('radius', 0.365, 0.71);
  b.rod(0.42, 0.64, 0.40, 0.76, weight: 0.01);
  b.left('ulna', 0.41, 0.70);
  b.poly([0.34, 0.76, 0.42, 0.76, 0.42, 0.80, 0.34, 0.80]);
  b.left('carpus', 0.38, 0.78);
  b.rod(0.38, 0.80, 0.375, 0.86, weight: 0.014);
  b.left('metacarpus', 0.377, 0.83);
  b.chain([0.35, 0.86, 0.33, 0.90, 0.35, 0.92], weight: 0.006);
  b.chain([0.375, 0.86, 0.37, 0.91, 0.39, 0.93], weight: 0.006);
  b.chain([0.40, 0.86, 0.405, 0.90, 0.39, 0.92], weight: 0.006);
  b.left('retractileClaws', 0.37, 0.90);
  b.rod(0.50, 0.34, 0.64, 0.32, weight: 0.02);
  b.right('thoracic', 0.57, 0.33);
  b.series(_lumbar(animal), 0.64, 0.31, 0.74, 0.28);
  b.right('lumbar', 0.69, 0.29);
  b.poly([0.73, 0.30, 0.78, 0.31, 0.77, 0.37, 0.72, 0.36]);
  b.right('sacral', 0.75, 0.33);
  b.chain([0.77, 0.33, 0.84, 0.22, 0.82, 0.12], weight: 0.012);
  b.right('caudalLong', 0.82, 0.22);
  b.poly([0.50, 0.34, 0.64, 0.35, 0.62, 0.52, 0.48, 0.50]);
  b.right('ribs', 0.56, 0.43);
  b.rod(0.50, 0.50, 0.61, 0.52, weight: 0.012);
  b.right('sternum', 0.55, 0.51);
  b.poly([0.66, 0.38, 0.78, 0.40, 0.77, 0.54, 0.65, 0.52]);
  b.right('coxal', 0.71, 0.46);
  b.rod(0.70, 0.52, 0.60, 0.68, ink: SchemeInk.accent, weight: 0.028);
  b.right('largeFemur', 0.65, 0.60);
  b.rod(0.60, 0.68, 0.56, 0.80, weight: 0.02);
  b.right('tibia', 0.58, 0.74);
  b.rod(0.63, 0.68, 0.60, 0.80, weight: 0.008);
  b.right('fibula', 0.615, 0.74);
  b.poly([0.54, 0.80, 0.61, 0.80, 0.605, 0.84, 0.538, 0.835]);
  b.right('tarsus', 0.575, 0.82);
  b.rod(0.57, 0.84, 0.565, 0.90, weight: 0.012);
  b.right('metatarsus', 0.567, 0.87);
  b.chain([0.54, 0.90, 0.525, 0.94, 0.54, 0.96], weight: 0.006);
  b.chain([0.565, 0.90, 0.56, 0.95, 0.58, 0.97], weight: 0.006);
  b.chain([0.59, 0.90, 0.595, 0.94, 0.58, 0.96], weight: 0.006);
  b.right('hindRetractileClaws', 0.56, 0.94);
  return b.take();
}

void _parrotFrame(_B b) {
  b.chain([0.36, 0.34, 0.28, 0.38, 0.26, 0.46, 0.34, 0.42], weight: 0.01);
  b.poly([
    0.36,
    0.36,
    0.48,
    0.30,
    0.64,
    0.32,
    0.72,
    0.42,
    0.66,
    0.60,
    0.50,
    0.66,
    0.40,
    0.52,
    0.36,
    0.44,
  ], fill: false);
  b.rod(0.52, 0.66, 0.48, 0.74, weight: 0.006);
  b.rod(0.52, 0.66, 0.56, 0.74, weight: 0.006);
  b.rod(0.52, 0.66, 0.48, 0.60, weight: 0.005);
  b.rod(0.52, 0.66, 0.57, 0.62, weight: 0.005);
}

void _duckFrame(_B b) {
  b.poly([0.22, 0.40, 0.42, 0.38, 0.42, 0.46, 0.22, 0.45], fill: false);
  b.poly([
    0.40,
    0.40,
    0.58,
    0.32,
    0.72,
    0.38,
    0.74,
    0.52,
    0.60,
    0.60,
    0.44,
    0.58,
    0.40,
    0.48,
  ], fill: false);
  b.poly(
    [0.48, 0.72, 0.56, 0.60, 0.64, 0.72, 0.56, 0.66],
    ink: SchemeInk.accent,
    fill: false,
  );
}

void _tigerTorso(_B b) {
  b.poly([
    0.28,
    0.40,
    0.40,
    0.26,
    0.58,
    0.28,
    0.70,
    0.36,
    0.72,
    0.52,
    0.60,
    0.64,
    0.40,
    0.62,
    0.30,
    0.50,
  ], fill: false);
  b.chain([0.70, 0.42, 0.80, 0.28, 0.82, 0.14], weight: 0.012);
}

Scheme _ruminantBone(StudyAnimal animal) {
  final axial = StudyCatalog.axialCount(animal);
  final cervical = axial?.cervical ?? 7;
  final lumbar = axial?.lumbar ?? 6;
  final b = _B();
  b.poly([0.26, 0.20, 0.42, 0.16, 0.44, 0.24, 0.34, 0.28, 0.26, 0.25]);
  b.left('skull', 0.34, 0.21);
  b.poly([0.28, 0.26, 0.40, 0.28, 0.39, 0.33, 0.29, 0.31]);
  b.left('mandible', 0.34, 0.29);
  b.series(cervical, 0.40, 0.26, 0.48, 0.32);
  b.left('cervical', 0.44, 0.29);
  b.cross(0.50, 0.28);
  b.left('noClavicle', 0.50, 0.28);
  b.rod(0.50, 0.32, 0.44, 0.46, weight: 0.016);
  b.left('scapula', 0.47, 0.39);
  b.rod(0.44, 0.46, 0.42, 0.58);
  b.left('humerus', 0.43, 0.52);
  b.rod(0.42, 0.58, 0.40, 0.72, weight: 0.014);
  b.left('radiusUlnaFused', 0.41, 0.65);
  b.poly([0.38, 0.72, 0.44, 0.72, 0.44, 0.755, 0.38, 0.755]);
  b.left('carpus', 0.41, 0.737);
  b.rod(0.40, 0.76, 0.395, 0.86, weight: 0.012);
  b.rod(0.42, 0.76, 0.425, 0.86, weight: 0.012);
  b.left('twoDigitMetacarpus', 0.41, 0.82);
  b.rod(0.48, 0.32, 0.62, 0.34, weight: 0.018);
  b.right('thoracic', 0.55, 0.33);
  b.series(lumbar, 0.62, 0.34, 0.70, 0.36);
  b.right('lumbar', 0.66, 0.35);
  b.poly([0.70, 0.35, 0.75, 0.36, 0.74, 0.41, 0.69, 0.40]);
  b.right('sacral', 0.72, 0.38);
  b.chain([0.74, 0.38, 0.78, 0.44], weight: 0.01);
  b.right('caudalVar', 0.76, 0.41);
  b.poly([0.48, 0.34, 0.62, 0.36, 0.60, 0.52, 0.46, 0.50]);
  b.right('ribs', 0.54, 0.44);
  b.rod(0.47, 0.50, 0.59, 0.52, weight: 0.01);
  b.right('sternum', 0.53, 0.51);
  b.poly([0.66, 0.40, 0.76, 0.42, 0.75, 0.52, 0.65, 0.50]);
  b.right('pelvis', 0.70, 0.46);
  b.rod(0.68, 0.51, 0.62, 0.64);
  b.right('femur', 0.65, 0.57);
  b.rod(0.62, 0.64, 0.60, 0.78);
  b.right('tibia', 0.61, 0.71);
  b.rod(0.64, 0.66, 0.625, 0.74, weight: 0.006);
  b.right('fibulaReduced', 0.63, 0.70);
  b.poly([0.58, 0.78, 0.64, 0.78, 0.635, 0.82, 0.58, 0.815]);
  b.right('tarsus', 0.61, 0.80);
  b.rod(0.60, 0.82, 0.59, 0.92, weight: 0.01);
  b.rod(0.62, 0.82, 0.63, 0.92, weight: 0.01);
  b.right('twoDigitMetatarsus', 0.61, 0.88);
  return b.take();
}

Scheme _pigBone() {
  final b = _B();
  b.poly([0.24, 0.24, 0.40, 0.20, 0.42, 0.28, 0.32, 0.32, 0.26, 0.30]);
  b.left('skull', 0.34, 0.25);
  b.oval(0.22, 0.28, 0.018, 0.014, ink: SchemeInk.accent);
  b.left('snout', 0.22, 0.28);
  b.poly([0.28, 0.30, 0.40, 0.32, 0.39, 0.37, 0.29, 0.35]);
  b.left('mandible', 0.34, 0.33);
  b.series(7, 0.40, 0.30, 0.48, 0.36);
  b.left('cervical', 0.44, 0.33);
  b.cross(0.50, 0.32);
  b.left('noClavicle', 0.50, 0.32);
  b.rod(0.48, 0.34, 0.44, 0.46, weight: 0.016);
  b.left('scapula', 0.46, 0.40);
  b.rod(0.44, 0.46, 0.42, 0.58);
  b.left('humerus', 0.43, 0.52);
  b.rod(0.42, 0.58, 0.40, 0.70);
  b.left('radius', 0.41, 0.64);
  b.rod(0.445, 0.56, 0.43, 0.70, weight: 0.008);
  b.left('ulna', 0.44, 0.63);
  b.poly([0.39, 0.70, 0.44, 0.70, 0.44, 0.735, 0.39, 0.735]);
  b.left('carpus', 0.415, 0.717);
  b.rod(0.415, 0.74, 0.41, 0.80, weight: 0.012);
  b.left('metacarpus', 0.412, 0.77);
  b.digitsDown(0.41, 0.81);
  b.left('phalanges', 0.41, 0.84);
  b.rod(0.48, 0.36, 0.60, 0.34, weight: 0.016);
  b.right('thoracic', 0.54, 0.35);
  b.series(6, 0.60, 0.34, 0.70, 0.36);
  b.right('lumbar', 0.65, 0.35);
  b.poly([0.69, 0.35, 0.73, 0.36, 0.72, 0.41, 0.68, 0.40]);
  b.right('sacral', 0.71, 0.38);
  b.chain([0.72, 0.39, 0.78, 0.42], weight: 0.01);
  b.right('caudalVar', 0.75, 0.40);
  b.poly([0.48, 0.36, 0.60, 0.37, 0.58, 0.50, 0.46, 0.48]);
  b.right('ribs', 0.53, 0.43);
  b.rod(0.47, 0.48, 0.57, 0.50, weight: 0.01);
  b.right('sternum', 0.52, 0.49);
  b.poly([0.66, 0.40, 0.74, 0.42, 0.73, 0.52, 0.65, 0.50]);
  b.right('coxal', 0.70, 0.46);
  b.rod(0.68, 0.51, 0.62, 0.62);
  b.right('femur', 0.65, 0.56);
  b.rod(0.62, 0.62, 0.60, 0.74);
  b.right('tibia', 0.61, 0.68);
  b.rod(0.635, 0.62, 0.62, 0.74, weight: 0.007);
  b.right('fibula', 0.63, 0.68);
  b.poly([0.585, 0.74, 0.63, 0.74, 0.625, 0.78, 0.582, 0.775]);
  b.right('tarsus', 0.605, 0.76);
  b.rod(0.60, 0.78, 0.595, 0.84, weight: 0.01);
  b.right('metatarsus', 0.597, 0.81);
  b.digitsDown(0.595, 0.85);
  b.right('hindPhalanges', 0.595, 0.88);
  return b.take();
}

Scheme _monkeyBone() {
  final b = _B();
  b.poly([0.28, 0.20, 0.38, 0.16, 0.40, 0.26, 0.32, 0.30, 0.28, 0.26]);
  b.left('skull', 0.34, 0.22);
  b.poly([0.30, 0.28, 0.39, 0.30, 0.38, 0.35, 0.31, 0.33]);
  b.left('mandible', 0.34, 0.32);
  b.series(7, 0.38, 0.28, 0.46, 0.34);
  b.left('cervical', 0.42, 0.31);
  b.rod(0.48, 0.30, 0.56, 0.34, ink: SchemeInk.accent, weight: 0.01);
  b.left('clavicle', 0.52, 0.32);
  b.rod(0.48, 0.34, 0.44, 0.46, weight: 0.016);
  b.left('scapula', 0.46, 0.40);
  b.rod(0.44, 0.46, 0.42, 0.58);
  b.left('humerus', 0.43, 0.52);
  b.rod(0.42, 0.58, 0.40, 0.70);
  b.left('radius', 0.41, 0.64);
  b.rod(0.445, 0.56, 0.43, 0.70, weight: 0.008);
  b.left('ulna', 0.44, 0.63);
  b.poly([0.39, 0.70, 0.44, 0.70, 0.44, 0.735, 0.39, 0.735]);
  b.left('carpus', 0.415, 0.717);
  b.rod(0.415, 0.74, 0.41, 0.80, weight: 0.012);
  b.left('metacarpus', 0.412, 0.77);
  b.digitsDown(0.41, 0.81);
  b.left('fiveDigits', 0.41, 0.84);
  b.rod(0.47, 0.34, 0.60, 0.32, weight: 0.016);
  b.right('thoracic', 0.54, 0.33);
  b.series(6, 0.60, 0.31, 0.70, 0.28);
  b.right('lumbar', 0.65, 0.29);
  b.poly([0.69, 0.30, 0.73, 0.31, 0.72, 0.36, 0.68, 0.35]);
  b.right('sacral', 0.71, 0.33);
  b.chain([0.72, 0.33, 0.78, 0.24, 0.80, 0.16], weight: 0.01);
  b.right('caudalLong', 0.78, 0.24);
  b.poly([0.47, 0.34, 0.60, 0.35, 0.58, 0.50, 0.46, 0.48]);
  b.right('ribs', 0.53, 0.42);
  b.rod(0.47, 0.48, 0.57, 0.50, weight: 0.01);
  b.right('sternum', 0.52, 0.49);
  b.poly([0.66, 0.36, 0.74, 0.38, 0.73, 0.50, 0.65, 0.48]);
  b.right('coxal', 0.70, 0.43);
  b.rod(0.68, 0.49, 0.62, 0.62);
  b.right('femur', 0.65, 0.55);
  b.rod(0.62, 0.62, 0.60, 0.74);
  b.right('tibia', 0.61, 0.68);
  b.rod(0.635, 0.62, 0.62, 0.74, weight: 0.007);
  b.right('fibula', 0.63, 0.68);
  b.poly([0.585, 0.74, 0.63, 0.74, 0.625, 0.78, 0.582, 0.775]);
  b.right('tarsus', 0.605, 0.76);
  b.rod(0.60, 0.78, 0.595, 0.84, weight: 0.01);
  b.right('metatarsus', 0.597, 0.81);
  b.digitsDown(0.595, 0.85);
  b.right('hindFiveDigits', 0.595, 0.88);
  return b.take();
}
