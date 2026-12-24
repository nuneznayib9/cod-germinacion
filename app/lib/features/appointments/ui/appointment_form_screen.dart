import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/providers.dart';
import '../../../shared/clinic_widgets.dart';
import '../../../shared/labels.dart';
import '../../clinic/domain/clinic_repository.dart';
import '../domain/appointment.dart';

class AppointmentFormScreen extends ConsumerStatefulWidget {
  const AppointmentFormScreen({super.key, this.petId, this.appointmentId});

  final String? petId;
  final String? appointmentId;

  @override
  ConsumerState<AppointmentFormScreen> createState() =>
      _AppointmentFormScreenState();
}

class _AppointmentFormScreenState extends ConsumerState<AppointmentFormScreen> {
  final _duration = TextEditingController(text: '30');
  final _reason = TextEditingController();
  DateTime? _day;
  TimeOfDay? _time;
  String? _vetId;
  String? _notice;

  @override
  void initState() {
    super.initState();
    final repo = ref.read(clinicRepositoryProvider);
    final existingId = widget.appointmentId;
    if (existingId != null) {
      final row = repo.appointmentById(existingId);
      if (row != null) {
        final local = row.startsAt.toLocal();
        _day = DateTime(local.year, local.month, local.day);
        _time = TimeOfDay(hour: local.hour, minute: local.minute);
        _duration.text = '${row.durationMinutes}';
        _reason.text = row.reason;
        _vetId = row.veterinarianUserId;
      }
    } else {
      _vetId = _defaultVet(repo);
    }
  }

  String? _defaultVet(ClinicRepository repo) {
    final session = repo.session;
    final vets = repo.veterinarians();
    if (session != null && vets.any((vet) => vet.id == session.userId)) {
      return session.userId;
    }
    if (vets.length == 1) return vets.single.id;
    return null;
  }

  @override
  void dispose() {
    _duration.dispose();
    _reason.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final repo = ref.watch(clinicRepositoryProvider);
    final existing = widget.appointmentId == null
        ? null
        : repo.appointmentById(widget.appointmentId!);
    if (widget.appointmentId != null && existing == null) {
      return Scaffold(
        appBar: AppBar(title: Text(l10n.appointmentTitle)),
        body: Center(child: Text(l10n.notFound)),
      );
    }
    final petId = widget.petId ?? existing?.petId;
    final pet = petId == null ? null : repo.petById(petId);
    final editing = existing != null;
    return Scaffold(
      appBar: AppBar(
        title: Text(editing ? l10n.rescheduleAppointment : l10n.newAppointment),
        leading: IconButton(
          tooltip: l10n.backToFile,
          onPressed: () => _close(petId),
          icon: const Icon(Icons.arrow_back),
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          if (pet != null)
            Text(pet.name, style: Theme.of(context).textTheme.titleMedium),
          const SizedBox(height: 12),
          SecondaryAction(
            key: const Key('appointment-date'),
            label: _day == null ? l10n.chooseDate : clinicDate(_day!),
            onPressed: _pickDay,
          ),
          const SizedBox(height: 8),
          SecondaryAction(
            key: const Key('appointment-time'),
            label: _time == null ? l10n.chooseTime : _time!.format(context),
            onPressed: _pickTime,
          ),
          const SizedBox(height: 12),
          TextField(
            key: const Key('appointment-duration'),
            controller: _duration,
            keyboardType: TextInputType.number,
            decoration: InputDecoration(labelText: l10n.durationMinutes),
          ),
          const SizedBox(height: 12),
          TextField(
            key: const Key('appointment-reason'),
            controller: _reason,
            textCapitalization: TextCapitalization.sentences,
            decoration: InputDecoration(labelText: l10n.soapSubjective),
          ),
          const SizedBox(height: 16),
          Text(l10n.veterinarian),
          VeterinarianPicker(
            accounts: repo.veterinarians(),
            selectedId: _vetId,
            label: l10n.chooseVeterinarian,
            onChanged: (value) => setState(() => _vetId = value),
          ),
          const SizedBox(height: 16),
          PrimaryAction(
            key: const Key('appointment-save'),
            label: l10n.save,
            onPressed: () => _save(repo, petId),
          ),
          NoticeText(text: _notice, isError: _notice != null),
        ],
      ),
    );
  }

  Future<void> _pickDay() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: _day ?? DateTime.now(),
      firstDate: DateTime(2020),
      lastDate: DateTime(2035),
    );
    if (!mounted || picked == null) return;
    setState(() {
      _day = DateTime(picked.year, picked.month, picked.day);
    });
  }

  Future<void> _pickTime() async {
    final picked = await showTimePicker(
      context: context,
      initialTime: _time ?? TimeOfDay.now(),
    );
    if (!mounted || picked == null) return;
    setState(() => _time = picked);
  }

  Future<void> _save(ClinicRepository repo, String? petId) async {
    final l10n = context.l10n;
    if (_day == null) {
      setState(() => _notice = l10n.chooseDate);
      return;
    }
    if (_time == null) {
      setState(() => _notice = l10n.chooseTime);
      return;
    }
    if (petId == null) {
      setState(() => _notice = l10n.notFound);
      return;
    }
    final minutes = int.tryParse(_duration.text.trim());
    final starts = DateTime(
      _day!.year,
      _day!.month,
      _day!.day,
      _time!.hour,
      _time!.minute,
    );
    final write = await repo.finish(
      () => repo.saveAppointment(
        Appointment(
          id: widget.appointmentId ?? '',
          clinicId: '',
          petId: petId,
          veterinarianUserId: _vetId ?? '',
          startsAt: starts,
          durationMinutes: minutes ?? 0,
          reason: _reason.text,
          status: AppointmentStatus.scheduled,
        ),
      ),
    );
    if (!mounted) return;
    if (!write.confirmed) {
      setState(() => _notice = failedText(l10n, write));
      return;
    }
    if (widget.appointmentId != null) {
      context.go('/appointments/${widget.appointmentId}');
      return;
    }
    context.go('/pets/$petId');
  }

  void _close(String? petId) {
    if (context.canPop()) {
      context.pop();
      return;
    }
    if (petId != null) {
      context.go('/pets/$petId');
      return;
    }
    context.go('/home');
  }
}
