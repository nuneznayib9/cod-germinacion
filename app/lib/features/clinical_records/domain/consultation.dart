import '../../auth/domain/role.dart';

enum ConsultationKind { general, dentistry }

enum ConsultationStatus { draft, closedSigned }

enum PhotoAngle { front, left, right, rear }

class ClinicalPhoto {
  const ClinicalPhoto({required this.angle, this.fileRef, this.skipReason});

  final PhotoAngle angle;
  final String? fileRef;
  final String? skipReason;
}

class VitalSigns {
  const VitalSigns({
    this.temperatureC,
    this.heartRateBpm,
    this.respiratoryRate,
  });

  final double? temperatureC;
  final int? heartRateBpm;
  final int? respiratoryRate;
}

class RangeNotice {
  const RangeNotice(this.field);

  /// Field code only. This object never carries a diagnosis.
  final String field;
}

class VitalRules {
  const VitalRules._();

  static List<RangeNotice> notices(VitalSigns signs) {
    final notices = <RangeNotice>[];
    final temperature = signs.temperatureC;
    if (temperature != null && (temperature < 37.0 || temperature > 39.5)) {
      notices.add(const RangeNotice('temperature_c'));
    }
    final heartRate = signs.heartRateBpm;
    if (heartRate != null && (heartRate < 60 || heartRate > 220)) {
      notices.add(const RangeNotice('heart_rate_bpm'));
    }
    final respiratory = signs.respiratoryRate;
    if (respiratory != null && (respiratory < 10 || respiratory > 40)) {
      notices.add(const RangeNotice('respiratory_rate'));
    }
    return notices;
  }
}

class Addendum {
  const Addendum({
    required this.id,
    required this.clinicId,
    required this.consultationId,
    required this.text,
    required this.signedByUserId,
    required this.signedAt,
    this.reason = '',
  });

  final String id;
  final String clinicId;
  final String consultationId;
  final String reason;
  final String text;
  final String signedByUserId;
  final DateTime signedAt;
}

class Consultation {
  const Consultation({
    required this.id,
    required this.clinicId,
    required this.petId,
    required this.authorUserId,
    required this.kind,
    required this.status,
    required this.subjective,
    required this.objective,
    required this.assessment,
    required this.plan,
    required this.photos,
    required this.vitals,
    required this.addenda,
    this.signedByUserId,
    this.signedAt,
    this.openedAt,
  });

  final String id;
  final String clinicId;
  final String petId;
  final String authorUserId;
  final ConsultationKind kind;
  final ConsultationStatus status;
  final String subjective;
  final String objective;
  final String assessment;
  final String plan;
  final List<ClinicalPhoto> photos;
  final VitalSigns vitals;
  final String? signedByUserId;
  final DateTime? signedAt;
  final DateTime? openedAt;
  final List<Addendum> addenda;

  Consultation copyWith({
    String? id,
    String? clinicId,
    String? petId,
    String? authorUserId,
    ConsultationKind? kind,
    ConsultationStatus? status,
    String? subjective,
    String? objective,
    String? assessment,
    String? plan,
    List<ClinicalPhoto>? photos,
    VitalSigns? vitals,
    String? signedByUserId,
    DateTime? signedAt,
    DateTime? openedAt,
    List<Addendum>? addenda,
    bool clearSignature = false,
  }) {
    return Consultation(
      id: id ?? this.id,
      clinicId: clinicId ?? this.clinicId,
      petId: petId ?? this.petId,
      authorUserId: authorUserId ?? this.authorUserId,
      kind: kind ?? this.kind,
      status: status ?? this.status,
      subjective: subjective ?? this.subjective,
      objective: objective ?? this.objective,
      assessment: assessment ?? this.assessment,
      plan: plan ?? this.plan,
      photos: photos ?? this.photos,
      vitals: vitals ?? this.vitals,
      signedByUserId: clearSignature
          ? null
          : signedByUserId ?? this.signedByUserId,
      signedAt: clearSignature ? null : signedAt ?? this.signedAt,
      openedAt: openedAt ?? this.openedAt,
      addenda: addenda ?? this.addenda,
    );
  }
}

class ConsultationRules {
  const ConsultationRules._();

  static bool photosBlockSave(List<ClinicalPhoto> photos) => false;

  static String? editBlock({
    required ConsultationStatus status,
    required Role role,
    required String previousAssessment,
    required String nextAssessment,
  }) {
    if (status == ConsultationStatus.closedSigned) return 'closed_signed';
    if (previousAssessment != nextAssessment &&
        !RoleAccess.canSetAssessment(role)) {
      return 'role_cannot_assess';
    }
    return null;
  }

  static String? signBlock({
    required ConsultationStatus status,
    required Role role,
  }) {
    if (!RoleAccess.canSign(role)) return 'role_cannot_sign';
    if (status != ConsultationStatus.draft) return 'closed_signed';
    return null;
  }

  static String? addendumBlock({
    required ConsultationStatus status,
    required Role role,
    required String text,
  }) {
    if (status != ConsultationStatus.closedSigned) {
      return 'addendum_only_after_closed';
    }
    if (!RoleAccess.canSign(role)) return 'role_cannot_sign';
    if (text.trim().isEmpty) return 'required';
    return null;
  }
}
