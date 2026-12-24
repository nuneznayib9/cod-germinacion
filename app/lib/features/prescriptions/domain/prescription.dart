import '../../auth/domain/role.dart';

class PrescriptionItem {
  const PrescriptionItem({
    required this.id,
    required this.clinicId,
    required this.consultationId,
    required this.drugName,
    required this.mgPerKg,
    required this.weightKg,
    required this.veterinarianConfirmed,
    required this.issued,
    this.prescriberLicense,
    this.administrationRoute = '',
    this.frequency = '',
  });

  final String id;
  final String clinicId;
  final String consultationId;
  final String drugName;
  final double mgPerKg;
  final double weightKg;
  final bool veterinarianConfirmed;
  final String? prescriberLicense;
  final bool issued;
  final String administrationRoute;
  final String frequency;

  PrescriptionItem copyWith({
    String? id,
    String? clinicId,
    bool? veterinarianConfirmed,
    bool? issued,
    String? prescriberLicense,
  }) {
    return PrescriptionItem(
      id: id ?? this.id,
      clinicId: clinicId ?? this.clinicId,
      consultationId: consultationId,
      drugName: drugName,
      mgPerKg: mgPerKg,
      weightKg: weightKg,
      veterinarianConfirmed:
          veterinarianConfirmed ?? this.veterinarianConfirmed,
      prescriberLicense: prescriberLicense ?? this.prescriberLicense,
      issued: issued ?? this.issued,
      administrationRoute: administrationRoute,
      frequency: frequency,
    );
  }
}

class DoseCalculator {
  const DoseCalculator._();

  static double? totalMg({required double mgPerKg, required double weightKg}) {
    if (mgPerKg <= 0 || weightKg <= 0) return null;
    return mgPerKg * weightKg;
  }
}

class IssueDecision {
  const IssueDecision({required this.issued, this.blockCode});

  final bool issued;
  final String? blockCode;
}

class PrescriptionRules {
  const PrescriptionRules._();

  static IssueDecision evaluate({
    required Role role,
    required bool veterinarianConfirmed,
    required String? license,
    required double mgPerKg,
    required double weightKg,
    required String drugName,
  }) {
    if (!RoleAccess.canPrescribe(role)) {
      return const IssueDecision(
        issued: false,
        blockCode: 'role_cannot_prescribe',
      );
    }
    if (drugName.trim().isEmpty ||
        DoseCalculator.totalMg(mgPerKg: mgPerKg, weightKg: weightKg) == null) {
      return const IssueDecision(issued: false, blockCode: 'required');
    }
    if (!veterinarianConfirmed) {
      return const IssueDecision(
        issued: false,
        blockCode: 'item_not_confirmed',
      );
    }
    if (license == null || license.trim().isEmpty) {
      return const IssueDecision(issued: false, blockCode: 'license_missing');
    }
    return const IssueDecision(issued: true);
  }
}

/// A PDF is a file of an already issued line. Confirmation and a license
/// are required; the file is not a legal certificate.
class PrescriptionPdfRules {
  const PrescriptionPdfRules._();

  static bool canEmit(PrescriptionItem? item) {
    if (item == null || !item.veterinarianConfirmed || !item.issued) {
      return false;
    }
    final license = item.prescriberLicense;
    return license != null && license.trim().isNotEmpty;
  }
}

class PrescriptionPdfContent {
  const PrescriptionPdfContent({
    required this.clinicName,
    required this.petLabel,
    required this.petName,
    required this.ownerLabel,
    required this.ownerName,
    required this.dateLabel,
    required this.veterinarianLabel,
    required this.veterinarianName,
    required this.licenseLabel,
    required this.license,
    required this.drugLabel,
    required this.drugName,
    required this.dose,
    required this.routeLabel,
    required this.route,
    required this.frequencyLabel,
    required this.frequency,
    required this.disclaimer,
  });

  final String clinicName;
  final String petLabel;
  final String petName;
  final String ownerLabel;
  final String ownerName;
  final String dateLabel;
  final String veterinarianLabel;
  final String veterinarianName;
  final String licenseLabel;
  final String license;
  final String drugLabel;
  final String drugName;
  final String dose;
  final String routeLabel;
  final String route;
  final String frequencyLabel;
  final String frequency;
  final String disclaimer;
}
