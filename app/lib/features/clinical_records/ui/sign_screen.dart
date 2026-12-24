import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/providers.dart';
import '../../../shared/clinic_widgets.dart';
import '../../../shared/labels.dart';
import '../domain/consultation.dart';

class SignScreen extends ConsumerStatefulWidget {
  const SignScreen({super.key, required this.consultationId});

  final String consultationId;

  @override
  ConsumerState<SignScreen> createState() => _SignScreenState();
}

class _SignScreenState extends ConsumerState<SignScreen> {
  String? _notice;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final repo = ref.watch(clinicRepositoryProvider);
    final consultation = repo.consultationById(widget.consultationId);
    final pet = consultation == null ? null : repo.petById(consultation.petId);
    if (consultation == null || pet == null) {
      return Scaffold(
        appBar: AppBar(title: Text(l10n.signAction)),
        body: Center(child: Text(l10n.notFound)),
      );
    }
    final signed = consultation.status == ConsultationStatus.closedSigned;
    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.signAction),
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
          Text(l10n.signIntro),
          const SizedBox(height: 12),
          Text(l10n.soapSubjective),
          Text(consultation.subjective),
          const SizedBox(height: 8),
          Text(l10n.soapObjective),
          Text(consultation.objective),
          const SizedBox(height: 8),
          Text(l10n.soapAssessment),
          Text(consultation.assessment),
          const SizedBox(height: 8),
          Text(l10n.soapPlan),
          Text(consultation.plan),
          const SizedBox(height: 16),
          if (!signed)
            PrimaryAction(
              label: l10n.signAction,
              onPressed: () => _confirm(consultation.id),
            ),
          if (signed) Text(l10n.signedLocked),
          const SizedBox(height: 8),
          SecondaryAction(
            label: l10n.consultationTitle,
            onPressed: () => context.go('/consultations/${consultation.id}'),
          ),
          NoticeText(text: _notice, isError: _notice != null),
        ],
      ),
    );
  }

  Future<void> _confirm(String consultationId) async {
    final l10n = context.l10n;
    final accepted = await showDialog<bool>(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          title: Text(l10n.signConfirmTitle),
          content: Text(l10n.signConfirmBody),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(dialogContext).pop(false),
              child: Text(l10n.cancelAction),
            ),
            FilledButton(
              onPressed: () => Navigator.of(dialogContext).pop(true),
              child: Text(l10n.confirmAction),
            ),
          ],
        );
      },
    );
    if (!mounted || accepted != true) return;
    final repo = ref.read(clinicRepositoryProvider);
    final write = await repo.finish(
      () => repo.signConsultation(consultationId, at: DateTime.now()),
    );
    if (!mounted) return;
    if (!write.confirmed) {
      setState(() {
        _notice = '${l10n.noSuccess} ${failedText(l10n, write)}';
      });
      return;
    }
    context.go('/consultations/$consultationId');
  }
}
