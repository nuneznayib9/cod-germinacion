import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/providers.dart';
import '../../../shared/clinic_widgets.dart';
import '../../../shared/labels.dart';
import '../../clinic/domain/clinic_repository.dart';
import '../domain/prevention.dart';

class VaccinationFormScreen extends ConsumerStatefulWidget {
  const VaccinationFormScreen({super.key, required this.petId});

  final String petId;

  @override
  ConsumerState<VaccinationFormScreen> createState() =>
      _VaccinationFormScreenState();
}

class _VaccinationFormScreenState extends ConsumerState<VaccinationFormScreen> {
  final _product = TextEditingController();
  final _manufacturer = TextEditingController();
  final _batch = TextEditingController();
  final _notes = TextEditingController();
  DateTime? _applied;
  DateTime? _nextDue;
  String? _vetId;
  String? _notice;

  @override
  void initState() {
    super.initState();
    _vetId = _defaultVet(ref.read(clinicRepositoryProvider));
  }

  @override
  void dispose() {
    _product.dispose();
    _manufacturer.dispose();
    _batch.dispose();
    _notes.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final repo = ref.watch(clinicRepositoryProvider);
    final pet = repo.petById(widget.petId);
    if (pet == null) {
      return Scaffold(
        appBar: AppBar(title: Text(l10n.newVaccination)),
        body: Center(child: Text(l10n.notFound)),
      );
    }
    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.newVaccination),
        leading: IconButton(
          tooltip: l10n.backToFile,
          onPressed: () => _close(),
          icon: const Icon(Icons.arrow_back),
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          PageSection(
            title: pet.name,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                TextField(
                  key: const Key('vaccine-product'),
                  controller: _product,
                  textCapitalization: TextCapitalization.sentences,
                  decoration: InputDecoration(labelText: l10n.productName),
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: _manufacturer,
                  decoration: InputDecoration(labelText: l10n.manufacturer),
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: _batch,
                  decoration: InputDecoration(labelText: l10n.batchNumber),
                ),
                const SizedBox(height: 12),
                SecondaryAction(
                  key: const Key('vaccine-applied'),
                  label: _applied == null
                      ? l10n.chooseAppliedDate
                      : clinicDate(_applied!),
                  onPressed: () => _pick(applied: true),
                ),
                const SizedBox(height: 8),
                Text(l10n.nextDueHint),
                const SizedBox(height: 8),
                SecondaryAction(
                  key: const Key('vaccine-next'),
                  label: _nextDue == null
                      ? l10n.chooseNextDue
                      : clinicDate(_nextDue!),
                  onPressed: () => _pick(applied: false),
                ),
                if (_nextDue != null)
                  TextButton(
                    onPressed: () => setState(() => _nextDue = null),
                    child: Text(l10n.clearNextDue),
                  ),
                const SizedBox(height: 8),
                TextField(
                  controller: _notes,
                  decoration: InputDecoration(labelText: l10n.notes),
                ),
                const SizedBox(height: 12),
                Text(l10n.veterinarian),
                VeterinarianPicker(
                  accounts: repo.veterinarians(),
                  selectedId: _vetId,
                  label: l10n.chooseVeterinarian,
                  onChanged: (value) => setState(() => _vetId = value),
                ),
                const SizedBox(height: 16),
                PrimaryAction(
                  key: const Key('vaccine-save'),
                  label: l10n.save,
                  onPressed: () => _save(repo),
                ),
                NoticeText(text: _notice, isError: _notice != null),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Future<void> _pick({required bool applied}) async {
    final current = applied ? _applied : _nextDue;
    final picked = await showDatePicker(
      context: context,
      initialDate: current ?? DateTime.now(),
      firstDate: DateTime(2020),
      lastDate: DateTime(2035),
    );
    if (!mounted || picked == null) return;
    final day = DateTime(picked.year, picked.month, picked.day);
    setState(() {
      if (applied) {
        _applied = day;
      } else {
        _nextDue = day;
      }
    });
  }

  Future<void> _save(ClinicRepository repo) async {
    final l10n = context.l10n;
    final write = await repo.finish(
      () => repo.saveVaccination(
        Vaccination(
          id: '',
          clinicId: '',
          petId: widget.petId,
          productName: _product.text,
          manufacturer: _manufacturer.text,
          batchNumber: _batch.text,
          appliedAt: _applied,
          nextDueAt: _nextDue,
          veterinarianId: _vetId ?? '',
          notes: _notes.text,
        ),
      ),
    );
    if (!mounted) return;
    if (!write.confirmed) {
      setState(() => _notice = failedText(l10n, write));
      return;
    }
    context.go('/pets/${widget.petId}');
  }

  void _close() {
    if (context.canPop()) {
      context.pop();
    } else {
      context.go('/pets/${widget.petId}');
    }
  }
}

class DewormingFormScreen extends ConsumerStatefulWidget {
  const DewormingFormScreen({super.key, required this.petId});

  final String petId;

  @override
  ConsumerState<DewormingFormScreen> createState() =>
      _DewormingFormScreenState();
}

class _DewormingFormScreenState extends ConsumerState<DewormingFormScreen> {
  final _product = TextEditingController();
  final _ingredient = TextEditingController();
  final _weight = TextEditingController();
  final _dose = TextEditingController();
  final _route = TextEditingController();
  final _notes = TextEditingController();
  DateTime? _applied;
  DateTime? _nextDue;
  String? _vetId;
  String? _notice;

  @override
  void initState() {
    super.initState();
    _vetId = _defaultVet(ref.read(clinicRepositoryProvider));
  }

  @override
  void dispose() {
    _product.dispose();
    _ingredient.dispose();
    _weight.dispose();
    _dose.dispose();
    _route.dispose();
    _notes.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final repo = ref.watch(clinicRepositoryProvider);
    final pet = repo.petById(widget.petId);
    if (pet == null) {
      return Scaffold(
        appBar: AppBar(title: Text(l10n.newDeworming)),
        body: Center(child: Text(l10n.notFound)),
      );
    }
    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.newDeworming),
        leading: IconButton(
          tooltip: l10n.backToFile,
          onPressed: () => _close(),
          icon: const Icon(Icons.arrow_back),
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          PageSection(
            title: pet.name,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                TextField(
                  key: const Key('deworm-product'),
                  controller: _product,
                  textCapitalization: TextCapitalization.sentences,
                  decoration: InputDecoration(labelText: l10n.productName),
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: _ingredient,
                  decoration: InputDecoration(labelText: l10n.activeIngredient),
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: _weight,
                  keyboardType: const TextInputType.numberWithOptions(
                    decimal: true,
                  ),
                  decoration: InputDecoration(
                    labelText: l10n.weightAtApplication,
                  ),
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: _dose,
                  decoration: InputDecoration(labelText: l10n.dose),
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: _route,
                  decoration: InputDecoration(
                    labelText: l10n.administrationRoute,
                  ),
                ),
                const SizedBox(height: 12),
                SecondaryAction(
                  key: const Key('deworm-applied'),
                  label: _applied == null
                      ? l10n.chooseAppliedDate
                      : clinicDate(_applied!),
                  onPressed: () => _pick(applied: true),
                ),
                const SizedBox(height: 8),
                Text(l10n.nextDueHint),
                const SizedBox(height: 8),
                SecondaryAction(
                  key: const Key('deworm-next'),
                  label: _nextDue == null
                      ? l10n.chooseNextDue
                      : clinicDate(_nextDue!),
                  onPressed: () => _pick(applied: false),
                ),
                if (_nextDue != null)
                  TextButton(
                    onPressed: () => setState(() => _nextDue = null),
                    child: Text(l10n.clearNextDue),
                  ),
                const SizedBox(height: 8),
                TextField(
                  controller: _notes,
                  decoration: InputDecoration(labelText: l10n.notes),
                ),
                const SizedBox(height: 12),
                Text(l10n.veterinarian),
                VeterinarianPicker(
                  accounts: repo.veterinarians(),
                  selectedId: _vetId,
                  label: l10n.chooseVeterinarian,
                  onChanged: (value) => setState(() => _vetId = value),
                ),
                const SizedBox(height: 16),
                PrimaryAction(
                  key: const Key('deworm-save'),
                  label: l10n.save,
                  onPressed: () => _save(repo),
                ),
                NoticeText(text: _notice, isError: _notice != null),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Future<void> _pick({required bool applied}) async {
    final current = applied ? _applied : _nextDue;
    final picked = await showDatePicker(
      context: context,
      initialDate: current ?? DateTime.now(),
      firstDate: DateTime(2020),
      lastDate: DateTime(2035),
    );
    if (!mounted || picked == null) return;
    final day = DateTime(picked.year, picked.month, picked.day);
    setState(() {
      if (applied) {
        _applied = day;
      } else {
        _nextDue = day;
      }
    });
  }

  Future<void> _save(ClinicRepository repo) async {
    final l10n = context.l10n;
    final weightText = _weight.text.trim();
    double? weight;
    if (weightText.isNotEmpty) {
      weight = double.tryParse(weightText.replaceAll(',', '.'));
      if (weight == null) {
        setState(() => _notice = l10n.requiredField);
        return;
      }
    }
    final write = await repo.finish(
      () => repo.saveDeworming(
        Deworming(
          id: '',
          clinicId: '',
          petId: widget.petId,
          productName: _product.text,
          activeIngredient: _ingredient.text,
          weightAtApplication: weight,
          dose: _dose.text,
          route: _route.text,
          appliedAt: _applied,
          nextDueAt: _nextDue,
          veterinarianId: _vetId ?? '',
          notes: _notes.text,
        ),
      ),
    );
    if (!mounted) return;
    if (!write.confirmed) {
      setState(() => _notice = failedText(l10n, write));
      return;
    }
    context.go('/pets/${widget.petId}');
  }

  void _close() {
    if (context.canPop()) {
      context.pop();
    } else {
      context.go('/pets/${widget.petId}');
    }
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
