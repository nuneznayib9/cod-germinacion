import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../../../core/theme/clinical_theme.dart';
import '../domain/study_catalog.dart';
import 'study_schemes.dart';

class StudyTone {
  const StudyTone(this.accent, this.wash);

  final Color accent;
  final Color wash;
}

StudyTone studyTone(StudyAnimal animal) {
  return switch (animal) {
    StudyAnimal.horse => const StudyTone(
      ClinicalTheme.accent,
      ClinicalTheme.accentSoft,
    ),
    StudyAnimal.dog => const StudyTone(ClinicalTheme.ink, ClinicalTheme.line),
    StudyAnimal.turtle => const StudyTone(
      ClinicalTheme.warning,
      ClinicalTheme.warningSoft,
    ),
    StudyAnimal.cat => const StudyTone(
      ClinicalTheme.alert,
      ClinicalTheme.alertSoft,
    ),
    StudyAnimal.rabbit => StudyTone(
      Color.alphaBlend(
        ClinicalTheme.warning.withValues(alpha: 0.55),
        ClinicalTheme.accent,
      ),
      ClinicalTheme.warningSoft,
    ),
    StudyAnimal.caiman => StudyTone(
      Color.alphaBlend(
        ClinicalTheme.ink.withValues(alpha: 0.45),
        ClinicalTheme.accent,
      ),
      ClinicalTheme.accentSoft,
    ),
    StudyAnimal.parrot => StudyTone(
      Color.alphaBlend(
        ClinicalTheme.accent.withValues(alpha: 0.65),
        ClinicalTheme.warning,
      ),
      ClinicalTheme.accentSoft,
    ),
    StudyAnimal.duck => StudyTone(
      Color.alphaBlend(
        ClinicalTheme.ink.withValues(alpha: 0.35),
        ClinicalTheme.warning,
      ),
      ClinicalTheme.warningSoft,
    ),
    StudyAnimal.tiger => StudyTone(
      Color.alphaBlend(
        ClinicalTheme.alert.withValues(alpha: 0.45),
        ClinicalTheme.ink,
      ),
      ClinicalTheme.alertSoft,
    ),
    StudyAnimal.cow => StudyTone(
      Color.alphaBlend(
        ClinicalTheme.warning.withValues(alpha: 0.35),
        ClinicalTheme.accent,
      ),
      ClinicalTheme.warningSoft,
    ),
    StudyAnimal.bull => StudyTone(
      Color.alphaBlend(
        ClinicalTheme.ink.withValues(alpha: 0.35),
        ClinicalTheme.warning,
      ),
      ClinicalTheme.warningSoft,
    ),
    StudyAnimal.sheep => StudyTone(
      Color.alphaBlend(
        ClinicalTheme.accent.withValues(alpha: 0.4),
        ClinicalTheme.ink,
      ),
      ClinicalTheme.accentSoft,
    ),
    StudyAnimal.monkey => StudyTone(
      Color.alphaBlend(
        ClinicalTheme.accent.withValues(alpha: 0.5),
        ClinicalTheme.alert,
      ),
      ClinicalTheme.accentSoft,
    ),
    StudyAnimal.pig => StudyTone(
      Color.alphaBlend(
        ClinicalTheme.alert.withValues(alpha: 0.25),
        ClinicalTheme.warning,
      ),
      ClinicalTheme.alertSoft,
    ),
    StudyAnimal.goat => StudyTone(
      Color.alphaBlend(
        ClinicalTheme.ink.withValues(alpha: 0.25),
        ClinicalTheme.accent,
      ),
      ClinicalTheme.accentSoft,
    ),
    StudyAnimal.hen => StudyTone(
      ClinicalTheme.warning,
      ClinicalTheme.warningSoft,
    ),
    StudyAnimal.guineaPig => StudyTone(
      ClinicalTheme.accent,
      ClinicalTheme.accentSoft,
    ),
    StudyAnimal.llama => StudyTone(ClinicalTheme.ink, ClinicalTheme.accentSoft),
    StudyAnimal.iguana => StudyTone(
      ClinicalTheme.accent,
      ClinicalTheme.accentSoft,
    ),
    StudyAnimal.hamster => StudyTone(
      ClinicalTheme.alert,
      ClinicalTheme.alertSoft,
    ),
  };
}

class SchemeView extends StatelessWidget {
  const SchemeView({
    super.key,
    required this.scheme,
    required this.tone,
    required this.labelOf,
    required this.absenceIds,
    required this.height,
  });

  final Scheme scheme;
  final StudyTone tone;
  final String Function(String id) labelOf;
  final Set<String> absenceIds;
  final double height;

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: BoxDecoration(
        color: ClinicalTheme.surface,
        borderRadius: BorderRadius.circular(ClinicalTheme.radius),
        border: Border.all(color: ClinicalTheme.line),
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(ClinicalTheme.radius),
        child: SizedBox(
          height: height,
          width: double.infinity,
          child: LayoutBuilder(
            builder: (context, constraints) {
              final size = Size(constraints.maxWidth, height);
              return Stack(
                children: [
                  CustomPaint(
                    size: size,
                    painter: _SchemePainter(scheme: scheme, tone: tone),
                  ),
                  for (final mark in scheme.marks) _label(size, mark),
                ],
              );
            },
          ),
        ),
      ),
    );
  }

  Widget _label(Size size, SchemeMark mark) {
    final absence = absenceIds.contains(mark.id);
    final width = math.min(220.0, size.width * 0.22);
    return Positioned(
      left: mark.right ? null : 6,
      right: mark.right ? 6 : null,
      top: mark.labelY * size.height,
      width: width,
      child: DecoratedBox(
        decoration: BoxDecoration(
          color: ClinicalTheme.surface.withValues(alpha: 0.92),
          borderRadius: BorderRadius.circular(6),
        ),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 2),
          child: Text(
            labelOf(mark.id),
            textAlign: mark.right ? TextAlign.right : TextAlign.left,
            style: TextStyle(
              fontSize: size.width < 760 ? 11 : 13,
              height: 1.2,
              fontWeight: FontWeight.w700,
              color: absence ? ClinicalTheme.alert : ClinicalTheme.ink,
            ),
          ),
        ),
      ),
    );
  }
}

class _SchemePainter extends CustomPainter {
  _SchemePainter({required this.scheme, required this.tone});

  final Scheme scheme;
  final StudyTone tone;

  @override
  void paint(Canvas canvas, Size size) {
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(
          size.width * 0.22,
          size.height * 0.03,
          size.width * 0.56,
          size.height * 0.94,
        ),
        const Radius.circular(18),
      ),
      Paint()..color = tone.wash,
    );
    final shortest = math.min(size.width, size.height);
    for (final shape in scheme.shapes) {
      final stroke = Paint()
        ..style = PaintingStyle.stroke
        ..strokeCap = StrokeCap.round
        ..strokeJoin = StrokeJoin.round
        ..strokeWidth = math.max(1.4, shape.weight * shortest)
        ..color = _stroke(shape.ink);
      final path = Path();
      final first = _map(shape.points.first, size);
      path.moveTo(first.dx, first.dy);
      for (final point in shape.points.skip(1)) {
        final mapped = _map(point, size);
        path.lineTo(mapped.dx, mapped.dy);
      }
      if (shape.fill) {
        path.close();
        canvas.drawPath(path, Paint()..color = _fill(shape.ink));
        canvas.drawPath(
          path,
          Paint()
            ..style = PaintingStyle.stroke
            ..strokeWidth = math.max(1.3, shortest * 0.003)
            ..color = _stroke(shape.ink),
        );
      } else if (shape.points.length == 2) {
        canvas.drawLine(
          _map(shape.points[0], size),
          _map(shape.points[1], size),
          stroke,
        );
      } else {
        canvas.drawPath(path, stroke);
      }
    }
    final leader = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.2
      ..color = tone.accent;
    final dot = Paint()..color = tone.accent;
    for (final mark in scheme.marks) {
      final anchor = _map(mark.anchor, size);
      final end = Offset(
        mark.right ? size.width * 0.78 : size.width * 0.22,
        mark.labelY * size.height + 12,
      );
      canvas.drawLine(anchor, end, leader);
      canvas.drawCircle(anchor, 3.2, dot);
    }
  }

  Offset _map(Offset point, Size size) =>
      Offset(point.dx * size.width, point.dy * size.height);

  Color _fill(SchemeInk ink) {
    return switch (ink) {
      SchemeInk.bone => ClinicalTheme.surface,
      SchemeInk.accent => Color.alphaBlend(
        tone.accent.withValues(alpha: 0.28),
        ClinicalTheme.surface,
      ),
      SchemeInk.alert => ClinicalTheme.alertSoft,
    };
  }

  Color _stroke(SchemeInk ink) {
    return switch (ink) {
      SchemeInk.bone => ClinicalTheme.ink,
      SchemeInk.accent => tone.accent,
      SchemeInk.alert => ClinicalTheme.alert,
    };
  }

  @override
  bool shouldRepaint(covariant _SchemePainter oldDelegate) => true;
}
