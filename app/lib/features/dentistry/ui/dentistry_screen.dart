import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/providers.dart';
import '../../../core/theme/clinical_theme.dart';
import '../../../l10n/gen/app_localizations.dart';
import '../../../shared/clinic_widgets.dart';
import '../../../shared/labels.dart';
import '../../auth/domain/role.dart';
import '../../clinical_records/domain/consultation.dart';
import '../../clinic/domain/clinic_repository.dart';
import '../domain/dental_chart.dart';

class DentistryScreen extends ConsumerStatefulWidget {
  const DentistryScreen({super.key, this.consultationId, this.petId});

  final String? consultationId;
  final String? petId;

  @override
  ConsumerState<DentistryScreen> createState() => _DentistryScreenState();
}

class _DentistryScreenState extends ConsumerState<DentistryScreen> {
  final _manualTooth = TextEditingController();
  int? _tooth;
  ToothFindingKind _finding = ToothFindingKind.tartar;
  DentalProcedureKind _procedure = DentalProcedureKind.cleaning;
  String? _notice;

  @override
  void dispose() {
    _manualTooth.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final repo = ref.watch(clinicRepositoryProvider);
    final linked = widget.consultationId == null
        ? null
        : repo.consultationById(widget.consultationId!);
    final petId = linked?.petId ?? widget.petId;
    final pet = petId == null ? null : repo.petById(petId);
    if (pet == null) {
      return Scaffold(
        appBar: AppBar(title: Text(l10n.dentistry)),
        body: Center(child: Text(l10n.notFound)),
      );
    }
    final teeth = DentalFormula.teethFor(pet.species).toList()..sort();
    Consultation? shown = linked;
    if (shown == null) {
      for (final row in repo.consultationsForPet(pet.id)) {
        if (row.kind == ConsultationKind.dentistry) shown = row;
      }
    }
    final chart = shown == null ? null : repo.dentalChartFor(shown.id);
    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.dentistry),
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
          PageSection(
            title: pet.name,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(speciesLabel(l10n, pet.species)),
                Text(l10n.formulaCount(teeth.length)),
                const SizedBox(height: 8),
                Text(l10n.toothHelp),
              ],
            ),
          ),
          const SizedBox(height: 12),
          for (final quadrant in _quadrants(l10n, teeth)) ...[
            Text(quadrant.label, style: Theme.of(context).textTheme.titleSmall),
            const SizedBox(height: 6),
            Wrap(
              spacing: 6,
              runSpacing: 6,
              children: [
                for (final tooth in quadrant.teeth)
                  ChoiceChip(
                    label: Text('$tooth'),
                    selected:
                        _tooth == tooth && _manualTooth.text.trim().isEmpty,
                    selectedColor: ClinicalTheme.accentSoft,
                    onSelected: (_) {
                      _manualTooth.clear();
                      setState(() => _tooth = tooth);
                    },
                  ),
              ],
            ),
            const SizedBox(height: 10),
          ],
          TextField(
            controller: _manualTooth,
            keyboardType: TextInputType.number,
            decoration: InputDecoration(labelText: l10n.toothNumber),
            onChanged: (_) => setState(() {}),
          ),
          const SizedBox(height: 12),
          Text(l10n.finding),
          const SizedBox(height: 8),
          Wrap(
            spacing: 6,
            runSpacing: 6,
            children: [
              for (final kind in ToothFindingKind.values)
                ChoiceChip(
                  label: Text(findingLabel(l10n, kind)),
                  selected: _finding == kind,
                  selectedColor: ClinicalTheme.accentSoft,
                  onSelected: (_) => setState(() => _finding = kind),
                ),
            ],
          ),
          const SizedBox(height: 12),
          Text(l10n.procedure),
          const SizedBox(height: 8),
          Wrap(
            spacing: 6,
            runSpacing: 6,
            children: [
              for (final kind in DentalProcedureKind.values)
                ChoiceChip(
                  label: Text(procedureLabel(l10n, kind)),
                  selected: _procedure == kind,
                  selectedColor: ClinicalTheme.accentSoft,
                  onSelected: (_) => setState(() => _procedure = kind),
                ),
            ],
          ),
          const SizedBox(height: 16),
          PrimaryAction(
            label: l10n.saveChart,
            onPressed: () => _save(repo, pet.id, linked),
          ),
          const SizedBox(height: 16),
          PageSection(
            title: l10n.findingsTitle,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                if (chart == null || chart.findings.isEmpty)
                  Text(l10n.noFindings),
                for (final finding in chart?.findings ?? const [])
                  Text(
                    '${l10n.toothLabel(finding.triadan)} · ${findingLabel(l10n, finding.kind)}',
                  ),
              ],
            ),
          ),
          const SizedBox(height: 12),
          PageSection(
            title: l10n.proceduresTitle,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                for (final procedure in chart?.procedures ?? const [])
                  Text(
                    procedure.toothTriadan == null
                        ? procedureLabel(l10n, procedure.kind)
                        : '${procedureLabel(l10n, procedure.kind)} · ${l10n.toothLabel(procedure.toothTriadan!)}',
                  ),
              ],
            ),
          ),
          const SizedBox(height: 8),
          SecondaryAction(
            label: l10n.backToFile,
            onPressed: () => context.go('/pets/${pet.id}'),
          ),
          NoticeText(text: _notice, isError: _notice != null),
        ],
      ),
    );
  }

  void _save(ClinicRepository repo, String petId, Consultation? linked) async {
    final l10n = context.l10n;
    final tooth = _resolveTooth();
    if (tooth == null) {
      setState(() => _notice = l10n.selectTooth);
      return;
    }
    final session = repo.session;
    if (session != null && !RoleAccess.canSetAssessment(session.role)) {
      final blocked = await repo.finish(
        () => repo.saveToothFinding(
          consultationId: linked?.id ?? 'none',
          triadan: tooth,
          kind: _finding,
        ),
      );
      if (!mounted) return;
      setState(() {
        _notice = '${l10n.noSuccess} ${failedText(l10n, blocked)}';
      });
      return;
    }
    var target = linked;
    if (target == null) {
      for (final row in repo.consultationsForPet(petId)) {
        if (row.kind == ConsultationKind.dentistry &&
            row.status == ConsultationStatus.draft) {
          target = row;
        }
      }
    }
    if (target == null) {
      final created = await repo.finish(
        () => repo.saveDraft(
          Consultation(
            id: '',
            clinicId: '',
            petId: petId,
            authorUserId: '',
            kind: ConsultationKind.dentistry,
            status: ConsultationStatus.draft,
            subjective: '',
            objective: '',
            assessment: '',
            plan: '',
            photos: const [],
            vitals: const VitalSigns(),
            addenda: const [],
          ),
        ),
      );
      if (!mounted) return;
      if (!created.confirmed || created.value == null) {
        setState(() {
          _notice = '${l10n.noSuccess} ${failedText(l10n, created)}';
        });
        return;
      }
      target = created.value;
    }
    final consultation = target;
    if (consultation == null) return;
    final finding = await repo.finish(
      () => repo.saveToothFinding(
        consultationId: consultation.id,
        triadan: tooth,
        kind: _finding,
      ),
    );
    if (!mounted) return;
    if (!finding.confirmed) {
      setState(() {
        _notice = '${l10n.noSuccess} ${failedText(l10n, finding)}';
      });
      return;
    }
    final procedure = await repo.finish(
      () => repo.saveDentalProcedure(
        consultationId: consultation.id,
        kind: _procedure,
        toothTriadan: _procedure == DentalProcedureKind.extraction
            ? tooth
            : null,
      ),
    );
    if (!mounted) return;
    if (!procedure.confirmed) {
      setState(() {
        _notice = '${l10n.noSuccess} ${failedText(l10n, procedure)}';
      });
      return;
    }
    context.go('/pets/$petId');
  }

  int? _resolveTooth() {
    final manual = _manualTooth.text.trim();
    if (manual.isNotEmpty) return int.tryParse(manual);
    return _tooth;
  }

  List<({String label, List<int> teeth})> _quadrants(
    AppLocalizations l10n,
    List<int> teeth,
  ) {
    List<int> group(int hundred) =>
        teeth.where((tooth) => tooth ~/ 100 == hundred).toList();
    return [
      (label: l10n.quadrantUpperRight, teeth: group(1)),
      (label: l10n.quadrantUpperLeft, teeth: group(2)),
      (label: l10n.quadrantLowerLeft, teeth: group(3)),
      (label: l10n.quadrantLowerRight, teeth: group(4)),
    ];
  }
}
