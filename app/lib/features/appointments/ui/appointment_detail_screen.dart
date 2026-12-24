import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/providers.dart';
import '../../../shared/clinic_widgets.dart';
import '../../../shared/labels.dart';
import '../../auth/domain/role.dart';
import '../../clinic/domain/clinic_repository.dart';
import '../domain/appointment.dart';

class AppointmentDetailScreen extends ConsumerStatefulWidget {
  const AppointmentDetailScreen({super.key, required this.appointmentId});

  final String appointmentId;

  @override
  ConsumerState<AppointmentDetailScreen> createState() =>
      _AppointmentDetailScreenState();
}

class _AppointmentDetailScreenState
    extends ConsumerState<AppointmentDetailScreen> {
  String? _notice;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final repo = ref.watch(clinicRepositoryProvider);
    final appointment = repo.appointmentById(widget.appointmentId);
    if (appointment == null) {
      return Scaffold(
        appBar: AppBar(title: Text(l10n.appointmentTitle)),
        body: Center(child: Text(l10n.notFound)),
      );
    }
    final session = repo.session;
    final role = session?.role;
    final pet = repo.petById(appointment.petId);
    final vetName = _vetName(repo, appointment.veterinarianUserId);
    final targets = AppointmentRules.targets(appointment.status);
    final canCancel = role != null && RoleAccess.canCancelAppointment(role);
    final canSchedule = role != null && RoleAccess.canSchedule(role);
    final canReschedule =
        canSchedule &&
        AppointmentRules.rescheduleBlock(appointment.status) == null;
    return Scaffold(
      appBar: AppBar(
        title: Text(pet?.name ?? l10n.appointmentTitle),
        leading: IconButton(
          tooltip: l10n.agenda,
          onPressed: () {
            if (context.canPop()) {
              context.pop();
            } else {
              context.go('/agenda');
            }
          },
          icon: const Icon(Icons.arrow_back),
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Text(
            appointmentStatusLabel(l10n, appointment.status),
            key: const Key('appointment-status'),
            style: Theme.of(context).textTheme.titleMedium,
          ),
          const SizedBox(height: 8),
          Text(
            '${clinicDate(appointment.startsAt)} · ${clinicTime(appointment.startsAt)}',
          ),
          Text(l10n.durationValue(appointment.durationMinutes)),
          Text('${l10n.soapSubjective}: ${appointment.reason}'),
          Text('${l10n.veterinarian}: $vetName'),
          const SizedBox(height: 16),
          if (targets.contains(AppointmentStatus.confirmed))
            _action(
              key: const Key('appointment-confirm'),
              label: l10n.confirmAppointment,
              onPressed: () => _move(repo, AppointmentStatus.confirmed),
            ),
          if (targets.contains(AppointmentStatus.inProgress))
            _action(
              key: const Key('appointment-arrive'),
              label: l10n.markArrival,
              onPressed: () => _move(repo, AppointmentStatus.inProgress),
            ),
          if (targets.contains(AppointmentStatus.completed))
            _action(
              key: const Key('appointment-complete'),
              label: l10n.completeAppointment,
              onPressed: () => _move(repo, AppointmentStatus.completed),
            ),
          if (targets.contains(AppointmentStatus.noShow))
            _action(
              key: const Key('appointment-noshow'),
              label: l10n.markNoShow,
              onPressed: () => _move(repo, AppointmentStatus.noShow),
            ),
          if (canCancel && targets.contains(AppointmentStatus.cancelled))
            _action(
              key: const Key('appointment-cancel'),
              label: l10n.cancelAppointment,
              onPressed: () => _move(repo, AppointmentStatus.cancelled),
            ),
          if (canReschedule)
            SecondaryAction(
              key: const Key('appointment-reschedule'),
              label: l10n.rescheduleAppointment,
              onPressed: () =>
                  context.push('/appointments/${appointment.id}/edit'),
            ),
          NoticeText(
            text: _notice,
            isError: _notice != null && _notice != l10n.appointmentUpdated,
          ),
        ],
      ),
    );
  }

  Widget _action({
    required Key key,
    required String label,
    required VoidCallback onPressed,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: SecondaryAction(key: key, label: label, onPressed: onPressed),
    );
  }

  String _vetName(ClinicRepository repo, String userId) {
    for (final account in repo.veterinarians()) {
      if (account.id == userId) return account.displayName;
    }
    return '';
  }

  Future<void> _move(ClinicRepository repo, AppointmentStatus status) async {
    final l10n = context.l10n;
    final write = await repo.finish(
      () => repo.changeAppointmentStatus(widget.appointmentId, status),
    );
    if (!mounted) return;
    setState(() {
      _notice = write.confirmed
          ? savedText(l10n, write, l10n.appointmentUpdated)
          : failedText(l10n, write);
    });
  }
}
