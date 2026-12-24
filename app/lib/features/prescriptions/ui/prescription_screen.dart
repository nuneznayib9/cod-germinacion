import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:printing/printing.dart';

import '../../../core/providers.dart';
import '../../../shared/clinic_widgets.dart';
import '../../../shared/labels.dart';
import '../../clinic/domain/clinic_repository.dart';
import '../data/prescription_pdf_file.dart';
import '../domain/prescription.dart';

class PrescriptionScreen extends ConsumerStatefulWidget {
  const PrescriptionScreen({super.key, required this.consultationId});

  final String consultationId;

  @override
  ConsumerState<PrescriptionScreen> createState() => _PrescriptionScreenState();
}

class _PrescriptionScreenState extends ConsumerState<PrescriptionScreen> {
  final _drug = TextEditingController();
  final _mgPerKg = TextEditingController();
  final _weight = TextEditingController();
  final _route = TextEditingController();
  final _frequency = TextEditingController();
  final _license = TextEditingController();
  bool _confirmed = false;
  bool _ready = false;
  String? _notice;

  @override
  void dispose() {
    _drug.dispose();
    _mgPerKg.dispose();
    _weight.dispose();
    _route.dispose();
    _frequency.dispose();
    _license.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final repo = ref.watch(clinicRepositoryProvider);
    final consultation = repo.consultationById(widget.consultationId);
    final pet = consultation == null ? null : repo.petById(consultation.petId);
    if (consultation == null || pet == null || repo.session == null) {
      return Scaffold(
        appBar: AppBar(title: Text(l10n.prescription)),
        body: Center(child: Text(l10n.notFound)),
      );
    }
    if (!_ready) {
      _ready = true;
      final weights = repo.weightsFor(pet.id);
      if (weights.isNotEmpty) {
        _weight.text = weights.last.kilograms.toString();
      }
      for (final account in repo.demoAccounts()) {
        if (account.id == repo.session!.userId &&
            account.licenseNumber != null) {
          _license.text = account.licenseNumber!;
        }
      }
      final existing = repo.prescriptionFor(consultation.id);
      if (existing != null) {
        _drug.text = existing.drugName;
        _mgPerKg.text = existing.mgPerKg.toString();
        _weight.text = existing.weightKg.toString();
        _route.text = existing.administrationRoute;
        _frequency.text = existing.frequency;
        _license.text = existing.prescriberLicense ?? _license.text;
        _confirmed = existing.veterinarianConfirmed;
      }
    }
    final mg = double.tryParse(_mgPerKg.text.replaceAll(',', '.')) ?? 0;
    final kg = double.tryParse(_weight.text.replaceAll(',', '.')) ?? 0;
    final total = DoseCalculator.totalMg(mgPerKg: mg, weightKg: kg);
    final stored = repo.prescriptionFor(consultation.id);
    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.prescription),
        leading: IconButton(
          tooltip: l10n.consultationTitle,
          onPressed: () => context.go('/consultations/${consultation.id}'),
          icon: const Icon(Icons.arrow_back),
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          AllergyPanel(pet: pet),
          const SizedBox(height: 12),
          Text(l10n.prescriptionIntro),
          const SizedBox(height: 12),
          TextField(
            controller: _drug,
            textCapitalization: TextCapitalization.sentences,
            decoration: InputDecoration(labelText: l10n.drugName),
          ),
          const SizedBox(height: 12),
          TextField(
            controller: _mgPerKg,
            keyboardType: const TextInputType.numberWithOptions(decimal: true),
            decoration: InputDecoration(labelText: l10n.mgPerKg),
            onChanged: (_) => setState(() {}),
          ),
          const SizedBox(height: 12),
          TextField(
            controller: _weight,
            keyboardType: const TextInputType.numberWithOptions(decimal: true),
            decoration: InputDecoration(labelText: l10n.weightKg),
            onChanged: (_) => setState(() {}),
          ),
          const SizedBox(height: 8),
          Text(
            kg > 0 ? l10n.weightUsed(kg.toString()) : l10n.doseNeedsNumbers,
            style: Theme.of(context).textTheme.titleMedium,
          ),
          Text(
            total == null
                ? l10n.doseNeedsNumbers
                : l10n.totalMg(total.toStringAsFixed(2)),
          ),
          const SizedBox(height: 12),
          TextField(
            controller: _route,
            decoration: InputDecoration(labelText: l10n.administrationRoute),
          ),
          const SizedBox(height: 12),
          TextField(
            controller: _frequency,
            decoration: InputDecoration(labelText: l10n.frequency),
          ),
          const SizedBox(height: 12),
          TextField(
            controller: _license,
            decoration: InputDecoration(labelText: l10n.licenseNumber),
          ),
          CheckboxListTile(
            contentPadding: EdgeInsets.zero,
            value: _confirmed,
            onChanged: (value) => setState(() => _confirmed = value ?? false),
            title: Text(l10n.confirmItem),
            controlAffinity: ListTileControlAffinity.leading,
          ),
          PrimaryAction(
            label: l10n.issuePrescription,
            onPressed: () => _issue(repo, consultation.id, mg, kg),
          ),
          const SizedBox(height: 12),
          Text(l10n.pdfNotLegal),
          const SizedBox(height: 8),
          SecondaryAction(
            key: const Key('share-pdf'),
            label: l10n.sharePdf,
            onPressed: () => _sharePdf(repo),
          ),
          if (stored != null) ...[
            const SizedBox(height: 12),
            Text(stored.issued ? l10n.issuedSummary : l10n.notIssued),
            Text(stored.drugName),
            if (stored.administrationRoute.isNotEmpty)
              Text(
                '${l10n.administrationRoute}: ${stored.administrationRoute}',
              ),
            if (stored.frequency.isNotEmpty)
              Text('${l10n.frequency}: ${stored.frequency}'),
          ],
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

  Future<void> _issue(
    ClinicRepository repo,
    String consultationId,
    double mg,
    double kg,
  ) async {
    final l10n = context.l10n;
    if (_route.text.trim().isEmpty || _frequency.text.trim().isEmpty) {
      setState(() => _notice = l10n.requiredField);
      return;
    }
    final write = await repo.finish(
      () => repo.savePrescription(
        PrescriptionItem(
          id: '',
          clinicId: '',
          consultationId: consultationId,
          drugName: _drug.text,
          mgPerKg: mg,
          weightKg: kg,
          veterinarianConfirmed: _confirmed,
          prescriberLicense: _license.text,
          issued: false,
          administrationRoute: _route.text,
          frequency: _frequency.text,
        ),
      ),
    );
    if (!mounted) return;
    final issued = write.confirmed && write.value?.issued == true;
    if (!issued) {
      setState(() {
        _notice = '${l10n.notIssued} ${failedText(l10n, write)}';
      });
      return;
    }
    context.go('/consultations/$consultationId');
  }

  Future<void> _sharePdf(ClinicRepository repo) async {
    final l10n = context.l10n;
    final stored = repo.prescriptionFor(widget.consultationId);
    if (!PrescriptionPdfRules.canEmit(stored)) {
      setState(() => _notice = l10n.pdfNeedsConfirmation);
      return;
    }
    final line = stored!;
    final session = repo.session;
    final consultation = repo.consultationById(widget.consultationId);
    final pet = consultation == null ? null : repo.petById(consultation.petId);
    final owner = pet == null ? null : repo.ownerById(pet.ownerId);
    final clinic = session == null
        ? null
        : repo.clinicById(session.activeClinicId);
    final total = DoseCalculator.totalMg(
      mgPerKg: line.mgPerKg,
      weightKg: line.weightKg,
    );
    final content = PrescriptionPdfContent(
      clinicName: clinic?.name ?? '',
      petLabel: l10n.petLabel,
      petName: pet?.name ?? '',
      ownerLabel: l10n.tutorLabel,
      ownerName: owner?.name ?? '',
      dateLabel: '${l10n.pdfDate}: ${clinicDate(DateTime.now())}',
      veterinarianLabel: l10n.veterinarian,
      veterinarianName: session?.displayName ?? '',
      licenseLabel: l10n.licenseNumber,
      license: line.prescriberLicense!.trim(),
      drugLabel: l10n.drugName,
      drugName: line.drugName,
      dose: l10n.doseLine((total ?? 0).toStringAsFixed(2)),
      routeLabel: l10n.administrationRoute,
      route: line.administrationRoute,
      frequencyLabel: l10n.frequency,
      frequency: line.frequency,
      disclaimer: l10n.pdfNotLegal,
    );
    try {
      final bytes = await PrescriptionPdfFile.build(content);
      if (!mounted) return;
      await Printing.sharePdf(bytes: bytes, filename: 'receta.pdf');
    } catch (_) {
      if (!mounted) return;
      setState(() => _notice = l10n.pdfShareFailed);
    }
  }
}
