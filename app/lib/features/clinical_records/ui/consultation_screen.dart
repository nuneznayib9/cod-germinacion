import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/providers.dart';
import '../../../core/theme/clinical_theme.dart';
import '../../../shared/clinic_widgets.dart';
import '../../../shared/labels.dart';
import '../../../l10n/gen/app_localizations.dart';
import '../../auth/domain/role.dart';
import '../../clinic/domain/clinic_repository.dart';
import '../../inventory/domain/inventory.dart';
import '../../prescriptions/domain/prescription.dart';
import '../domain/consultation.dart';

class ConsultationScreen extends ConsumerStatefulWidget {
  const ConsultationScreen({
    super.key,
    this.consultationId,
    this.petId,
    this.kind = ConsultationKind.general,
  });

  final String? consultationId;
  final String? petId;
  final ConsultationKind kind;

  @override
  ConsumerState<ConsultationScreen> createState() => _ConsultationScreenState();
}

class _ConsultationScreenState extends ConsumerState<ConsultationScreen> {
  final _subjective = TextEditingController();
  final _objective = TextEditingController();
  final _assessment = TextEditingController();
  final _plan = TextEditingController();
  final _weight = TextEditingController();
  final _temperature = TextEditingController();
  final _heart = TextEditingController();
  final _respiratory = TextEditingController();
  final _addendumReason = TextEditingController();
  final _addendum = TextEditingController();
  final _skips = {
    for (final angle in PhotoAngle.values) angle: TextEditingController(),
  };
  String? _notice;
  bool _noticeIsError = false;
  bool _loaded = false;

  @override
  void dispose() {
    _subjective.dispose();
    _objective.dispose();
    _assessment.dispose();
    _plan.dispose();
    _weight.dispose();
    _temperature.dispose();
    _heart.dispose();
    _respiratory.dispose();
    _addendumReason.dispose();
    _addendum.dispose();
    for (final controller in _skips.values) {
      controller.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final repo = ref.watch(clinicRepositoryProvider);
    final session = repo.session;
    final existing = widget.consultationId == null
        ? null
        : repo.consultationById(widget.consultationId!);
    final petId = existing?.petId ?? widget.petId;
    final pet = petId == null ? null : repo.petById(petId);
    if (!_loaded && pet != null) {
      _loaded = true;
      final weights = repo.weightsFor(pet.id);
      if (weights.isNotEmpty) {
        _weight.text = weights.last.kilograms.toString();
      }
      if (existing != null) {
        _subjective.text = existing.subjective;
        _objective.text = existing.objective;
        _assessment.text = existing.assessment;
        _plan.text = existing.plan;
        _temperature.text = existing.vitals.temperatureC?.toString() ?? '';
        _heart.text = existing.vitals.heartRateBpm?.toString() ?? '';
        _respiratory.text = existing.vitals.respiratoryRate?.toString() ?? '';
        for (final photo in existing.photos) {
          _skips[photo.angle]?.text = photo.skipReason ?? '';
        }
      }
    }
    if (session == null || pet == null) {
      return Scaffold(
        appBar: AppBar(title: Text(l10n.consultationTitle)),
        body: Center(child: Text(l10n.notFound)),
      );
    }
    final signed = existing?.status == ConsultationStatus.closedSigned;
    final canAssess = RoleAccess.canSetAssessment(session.role);
    final canSign = RoleAccess.canSign(session.role);
    final canPrescribe = RoleAccess.canPrescribe(session.role);
    final kind = existing?.kind ?? widget.kind;
    final notices = VitalRules.notices(_vitals());
    final prescription = existing == null
        ? null
        : repo.prescriptionFor(existing.id);
    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.consultationTitle),
        leading: IconButton(
          tooltip: l10n.backToFile,
          onPressed: () => context.go('/pets/${pet.id}'),
          icon: const Icon(Icons.arrow_back),
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          AllergyPanel(pet: pet),
          const SizedBox(height: 12),
          Text(consultationKindLabel(l10n, kind)),
          if (existing != null)
            Text(consultationStatusLabel(l10n, existing.status)),
          if (existing?.openedAt != null) Text(clinicDate(existing!.openedAt!)),
          if (signed) Text(l10n.signedLocked),
          if (!canAssess) Text(l10n.assessmentLocked),
          const SizedBox(height: 12),
          _field(l10n.soapSubjective, _subjective, readOnly: signed),
          Text(
            l10n.objectiveTitle,
            style: Theme.of(context).textTheme.titleMedium,
          ),
          _field(l10n.weightKg, _weight, readOnly: signed, number: true),
          _field(
            l10n.temperature,
            _temperature,
            readOnly: signed,
            number: true,
          ),
          _field(l10n.soapObjective, _objective, readOnly: signed),
          _field(
            l10n.soapAssessment,
            _assessment,
            readOnly: signed || !canAssess,
          ),
          _field(l10n.soapPlan, _plan, readOnly: signed),
          for (final notice in notices)
            Text(
              l10n.outOfRangeNotice(vitalFieldLabel(l10n, notice.field)),
              style: const TextStyle(color: ClinicalTheme.warning),
            ),
          ExpansionTile(
            title: Text(l10n.moreVitals),
            children: [
              _field(l10n.heartRate, _heart, readOnly: signed, number: true),
              _field(
                l10n.respiratoryRate,
                _respiratory,
                readOnly: signed,
                number: true,
              ),
            ],
          ),
          ExpansionTile(
            title: Text(l10n.photosOptional),
            children: [
              for (final angle in PhotoAngle.values) ...[
                Text(angleLabel(l10n, angle)),
                _field(l10n.skipReason, _skips[angle]!, readOnly: signed),
              ],
            ],
          ),
          if (prescription != null) ...[
            const SizedBox(height: 8),
            Text(
              prescription.issued ? l10n.issuedSummary : l10n.notIssued,
              style: Theme.of(context).textTheme.titleMedium,
            ),
            Text(prescription.drugName),
            Text(_doseLine(l10n, prescription)),
            if (prescription.administrationRoute.isNotEmpty)
              Text(
                '${l10n.administrationRoute}: ${prescription.administrationRoute}',
              ),
            if (prescription.frequency.isNotEmpty)
              Text('${l10n.frequency}: ${prescription.frequency}'),
          ],
          if (!signed) ...[
            const SizedBox(height: 8),
            PrimaryAction(
              label: l10n.saveDraft,
              onPressed: () => _saveDraft(
                repo: repo,
                petId: pet.id,
                existing: existing,
                canAssess: canAssess,
                kind: kind,
              ),
            ),
          ],
          if (existing != null && !signed && canSign) ...[
            const SizedBox(height: 8),
            SecondaryAction(
              label: l10n.openSign,
              onPressed: () =>
                  context.push('/consultations/${existing.id}/sign'),
            ),
          ],
          if (existing != null && canPrescribe) ...[
            const SizedBox(height: 8),
            SecondaryAction(
              label: l10n.openPrescription,
              onPressed: () =>
                  context.push('/consultations/${existing.id}/prescription'),
            ),
          ],
          if (existing != null &&
              InventoryRules.canRecordMovement(
                session.role,
                MovementKind.clinicalUse,
              )) ...[
            const SizedBox(height: 8),
            SecondaryAction(
              key: const Key('register-use'),
              label: l10n.registerClinicalUse,
              onPressed: () =>
                  context.push('/consultations/${existing.id}/use'),
            ),
          ],
          if (existing != null && kind == ConsultationKind.dentistry) ...[
            const SizedBox(height: 8),
            SecondaryAction(
              label: l10n.dentistry,
              onPressed: () =>
                  context.push('/consultations/${existing.id}/dentistry'),
            ),
          ],
          if (existing != null && signed) ...[
            const SizedBox(height: 12),
            Text(l10n.addendum, style: Theme.of(context).textTheme.titleMedium),
            for (final addendum in existing.addenda) ...[
              const SizedBox(height: 8),
              Text(clinicDate(addendum.signedAt)),
              if (addendum.reason.isNotEmpty) Text(addendum.reason),
              Text(addendum.text),
            ],
            if (canSign) ...[
              _field(l10n.addendumReason, _addendumReason),
              _field(l10n.addendumHint, _addendum),
              PrimaryAction(
                label: l10n.addAddendum,
                onPressed: () => _saveAddendum(repo, existing.id),
              ),
            ],
          ],
          const SizedBox(height: 8),
          SecondaryAction(
            label: l10n.backToFile,
            onPressed: () => context.go('/pets/${pet.id}'),
          ),
          NoticeText(text: _notice, isError: _noticeIsError),
        ],
      ),
    );
  }

  void _fail(String message) {
    setState(() {
      _notice = message;
      _noticeIsError = true;
    });
  }

  Future<void> _saveDraft({
    required ClinicRepository repo,
    required String petId,
    required Consultation? existing,
    required bool canAssess,
    required ConsultationKind kind,
  }) async {
    final l10n = context.l10n;
    final rawWeight = _weight.text.trim();
    double? kilograms;
    if (rawWeight.isNotEmpty) {
      kilograms = double.tryParse(rawWeight.replaceAll(',', '.'));
      if (kilograms == null || kilograms <= 0) {
        _fail(l10n.requiredField);
        return;
      }
    }
    final write = await repo.finish(
      () => repo.saveDraft(
        Consultation(
          id: existing?.id ?? '',
          clinicId: '',
          petId: petId,
          authorUserId: '',
          kind: kind,
          status: ConsultationStatus.draft,
          subjective: _subjective.text,
          objective: _objective.text,
          assessment: canAssess
              ? _assessment.text
              : (existing?.assessment ?? ''),
          plan: _plan.text,
          photos: [
            for (final angle in PhotoAngle.values)
              ClinicalPhoto(
                angle: angle,
                skipReason: _skips[angle]!.text.trim().isEmpty
                    ? null
                    : _skips[angle]!.text.trim(),
              ),
          ],
          vitals: _vitals(),
          addenda: existing?.addenda ?? const [],
        ),
      ),
    );
    if (!mounted) return;
    if (!write.confirmed || write.value == null) {
      _fail('${l10n.noSuccess} ${failedText(l10n, write)}');
      return;
    }
    final recordedWeight = kilograms;
    if (recordedWeight != null) {
      final weights = repo.weightsFor(petId);
      final latest = weights.isEmpty ? null : weights.last.kilograms;
      if (latest != recordedWeight) {
        final weightWrite = await repo.finish(
          () => repo.addWeight(
            petId: petId,
            kilograms: recordedWeight,
            recordedAt: DateTime.now(),
          ),
        );
        if (!mounted) return;
        if (!weightWrite.confirmed) {
          _fail('${l10n.noSuccess} ${failedText(l10n, weightWrite)}');
          return;
        }
      }
    }
    context.go('/pets/$petId');
  }

  Future<void> _saveAddendum(
    ClinicRepository repo,
    String consultationId,
  ) async {
    final l10n = context.l10n;
    if (_addendumReason.text.trim().isEmpty || _addendum.text.trim().isEmpty) {
      _fail(l10n.requiredField);
      return;
    }
    final write = await repo.finish(
      () => repo.addAddendum(
        consultationId: consultationId,
        reason: _addendumReason.text,
        text: _addendum.text,
        at: DateTime.now(),
      ),
    );
    if (!mounted) return;
    if (!write.confirmed) {
      _fail('${l10n.noSuccess} ${failedText(l10n, write)}');
      return;
    }
    _addendumReason.clear();
    _addendum.clear();
    setState(() {
      _notice = savedText(l10n, write, l10n.addendumSaved);
      _noticeIsError = false;
    });
  }

  String _doseLine(AppLocalizations l10n, PrescriptionItem item) {
    final total = DoseCalculator.totalMg(
      mgPerKg: item.mgPerKg,
      weightKg: item.weightKg,
    );
    if (total == null) return l10n.doseNeedsNumbers;
    return l10n.totalMg(total.toStringAsFixed(2));
  }

  VitalSigns _vitals() {
    return VitalSigns(
      temperatureC: double.tryParse(_temperature.text.replaceAll(',', '.')),
      heartRateBpm: int.tryParse(_heart.text.trim()),
      respiratoryRate: int.tryParse(_respiratory.text.trim()),
    );
  }

  Widget _field(
    String label,
    TextEditingController controller, {
    bool readOnly = false,
    bool number = false,
    ValueChanged<String>? onChanged,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: TextField(
        controller: controller,
        readOnly: readOnly,
        keyboardType: number
            ? const TextInputType.numberWithOptions(decimal: true)
            : TextInputType.text,
        minLines: 1,
        maxLines: number ? 1 : 4,
        onChanged: onChanged,
        decoration: InputDecoration(labelText: label),
      ),
    );
  }
}
