import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/providers.dart';
import '../../../l10n/gen/app_localizations.dart';
import '../../../shared/clinic_widgets.dart';
import '../../../shared/labels.dart';
import '../../auth/domain/role.dart';
import '../../clinical_records/domain/consultation.dart';
import '../../clinic/domain/clinic_repository.dart';
import '../domain/records.dart';

class PetDetailScreen extends ConsumerStatefulWidget {
  const PetDetailScreen({super.key, required this.petId});

  final String petId;

  @override
  ConsumerState<PetDetailScreen> createState() => _PetDetailScreenState();
}

class _PetDetailScreenState extends ConsumerState<PetDetailScreen> {
  String? _notice;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final repo = ref.watch(clinicRepositoryProvider);
    final pet = repo.petById(widget.petId);
    if (pet == null) {
      return Scaffold(
        appBar: AppBar(title: Text(l10n.patientsTitle)),
        body: Center(child: Text(l10n.notFound)),
      );
    }
    final session = repo.session;
    final owner = repo.ownerById(pet.ownerId);
    final consultations = [...repo.consultationsForPet(pet.id)]
      ..sort((a, b) {
        final left = a.openedAt ?? DateTime.fromMillisecondsSinceEpoch(0);
        final right = b.openedAt ?? DateTime.fromMillisecondsSinceEpoch(0);
        return right.compareTo(left);
      });
    final canPrescribe =
        session != null && RoleAccess.canPrescribe(session.role);
    final latest = consultations.isEmpty ? null : consultations.first;
    return Scaffold(
      appBar: AppBar(
        title: Text(pet.name),
        leading: IconButton(
          tooltip: l10n.patientsTitle,
          onPressed: () => context.go('/pets'),
          icon: const Icon(Icons.arrow_back),
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          AllergyPanel(pet: pet),
          const SizedBox(height: 12),
          PageSection(
            title: l10n.petData,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                InfoLine(
                  label: l10n.speciesLabel,
                  value: speciesLabel(l10n, pet.species),
                ),
                InfoLine(
                  label: l10n.sexLabel,
                  value: petSexLabel(l10n, pet.sex),
                ),
                InfoLine(
                  label: l10n.statusLabel,
                  value: petStatusLabel(l10n, pet.status),
                ),
                InfoLine(label: l10n.tutorLabel, value: owner?.name ?? ''),
                if ((owner?.phone ?? '').isNotEmpty)
                  InfoLine(label: l10n.ownerPhone, value: owner!.phone),
                const SizedBox(height: 4),
                DropdownButton<PetStatus>(
                  isExpanded: true,
                  value: pet.status,
                  items: [
                    for (final status in PetStatus.values)
                      DropdownMenuItem(
                        value: status,
                        child: Text(petStatusLabel(l10n, status)),
                      ),
                  ],
                  onChanged: (status) {
                    if (status == null || status == pet.status) return;
                    _status(repo, pet.id, status);
                  },
                ),
              ],
            ),
          ),
          const SizedBox(height: 12),
          PageSection(
            title: l10n.petActions,
            child: Column(
              children: [
                PrimaryAction(
                  label: l10n.newConsultation,
                  onPressed: () =>
                      context.push('/pets/${pet.id}/consultations/new'),
                ),
                const SizedBox(height: 8),
                SecondaryAction(
                  label: l10n.dentistry,
                  onPressed: () => context.push('/pets/${pet.id}/dentistry'),
                ),
                if (session != null &&
                    RoleAccess.canRecordPrevention(session.role)) ...[
                  const SizedBox(height: 8),
                  SecondaryAction(
                    key: const Key('open-owner-sheet'),
                    label: l10n.showOwnerSheet,
                    onPressed: () => context.push('/pets/${pet.id}/care-sheet'),
                  ),
                ],
                if (latest != null && canPrescribe) ...[
                  const SizedBox(height: 8),
                  SecondaryAction(
                    label: l10n.prescription,
                    onPressed: () => context.push(
                      '/consultations/${latest.id}/prescription',
                    ),
                  ),
                ],
              ],
            ),
          ),
          const SizedBox(height: 12),
          PageSection(
            title: l10n.consultations,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                if (consultations.isEmpty) Text(l10n.noConsultations),
                for (final consultation in consultations)
                  Card(
                    child: ListTile(
                      title: Text(
                        '${consultation.openedAt == null ? '' : '${clinicDate(consultation.openedAt!)} · '}${consultationStatusLabel(l10n, consultation.status)}',
                      ),
                      subtitle: Text(
                        '${consultationKindLabel(l10n, consultation.kind)} · ${_reason(l10n, consultation)}',
                      ),
                      onTap: () =>
                          context.push('/consultations/${consultation.id}'),
                    ),
                  ),
              ],
            ),
          ),
          const SizedBox(height: 12),
          _HistoryBlock(
            title: l10n.appointments,
            empty: l10n.noAppointments,
            actionLabel: session != null && RoleAccess.canSchedule(session.role)
                ? l10n.newAppointment
                : null,
            onAction: () => context.push('/pets/${pet.id}/appointments/new'),
            rows: [
              for (final appointment in repo.appointmentsForPet(pet.id))
                Card(
                  child: ListTile(
                    title: Text(
                      '${clinicDate(appointment.startsAt)} · ${clinicTime(appointment.startsAt)}',
                    ),
                    subtitle: Text(
                      '${appointmentStatusLabel(l10n, appointment.status)} · ${appointment.reason}',
                    ),
                    onTap: () =>
                        context.push('/appointments/${appointment.id}'),
                  ),
                ),
            ],
          ),
          const SizedBox(height: 12),
          _HistoryBlock(
            title: l10n.vaccinations,
            empty: l10n.noVaccinations,
            actionLabel:
                session != null && RoleAccess.canRecordPrevention(session.role)
                ? l10n.newVaccination
                : null,
            onAction: () => context.push('/pets/${pet.id}/vaccinations/new'),
            rows: [
              for (final shot in repo.vaccinationsForPet(pet.id))
                Card(
                  child: ListTile(
                    title: Text(shot.productName),
                    subtitle: Text(
                      _preventionLine(l10n, shot.appliedAt, shot.nextDueAt),
                    ),
                  ),
                ),
            ],
          ),
          const SizedBox(height: 12),
          _HistoryBlock(
            title: l10n.dewormings,
            empty: l10n.noDewormings,
            actionLabel:
                session != null && RoleAccess.canRecordPrevention(session.role)
                ? l10n.newDeworming
                : null,
            onAction: () => context.push('/pets/${pet.id}/dewormings/new'),
            rows: [
              for (final dose in repo.dewormingsForPet(pet.id))
                Card(
                  child: ListTile(
                    title: Text(dose.productName),
                    subtitle: Text(
                      _preventionLine(l10n, dose.appliedAt, dose.nextDueAt),
                    ),
                  ),
                ),
            ],
          ),
          NoticeText(
            text: _notice,
            isError: _notice != null && _notice != l10n.statusUpdated,
          ),
        ],
      ),
    );
  }

  String _preventionLine(
    AppLocalizations l10n,
    DateTime? appliedAt,
    DateTime? nextDueAt,
  ) {
    final applied = appliedAt == null ? '' : clinicDate(appliedAt);
    if (nextDueAt == null) return applied;
    return '$applied · ${l10n.nextDueShort} ${clinicDate(nextDueAt)}';
  }

  String _reason(AppLocalizations l10n, Consultation consultation) {
    final reason = consultation.subjective.trim();
    if (reason.isEmpty) return l10n.noReason;
    return reason;
  }

  Future<void> _status(
    ClinicRepository repo,
    String petId,
    PetStatus status,
  ) async {
    final l10n = context.l10n;
    final write = await repo.finish(() => repo.changePetStatus(petId, status));
    if (!mounted) return;
    setState(() {
      _notice = write.confirmed
          ? savedText(l10n, write, l10n.statusUpdated)
          : failedText(l10n, write);
    });
  }
}

class _HistoryBlock extends StatelessWidget {
  const _HistoryBlock({
    required this.title,
    required this.empty,
    required this.rows,
    this.actionLabel,
    this.onAction,
  });

  final String title;
  final String empty;
  final List<Widget> rows;
  final String? actionLabel;
  final VoidCallback? onAction;

  @override
  Widget build(BuildContext context) {
    return PageSection(
      title: title,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (rows.isEmpty) Text(empty),
          ...rows,
          if (actionLabel != null) ...[
            const SizedBox(height: 8),
            SecondaryAction(label: actionLabel!, onPressed: onAction),
          ],
        ],
      ),
    );
  }
}
