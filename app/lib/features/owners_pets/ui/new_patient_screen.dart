import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/providers.dart';
import '../../../shared/clinic_widgets.dart';
import '../../../shared/labels.dart';
import '../../clinic/domain/clinic_repository.dart';
import '../domain/records.dart';

class NewPatientScreen extends ConsumerStatefulWidget {
  const NewPatientScreen({super.key});

  @override
  ConsumerState<NewPatientScreen> createState() => _NewPatientScreenState();
}

class _NewPatientScreenState extends ConsumerState<NewPatientScreen> {
  final _owner = TextEditingController();
  final _phone = TextEditingController();
  final _pet = TextEditingController();
  Species _species = Species.dog;
  PetSex? _sex;
  String? _notice;

  @override
  void dispose() {
    _owner.dispose();
    _phone.dispose();
    _pet.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final repo = ref.watch(clinicRepositoryProvider);
    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.newPatient),
        leading: IconButton(
          tooltip: l10n.appTitle,
          onPressed: () => context.go('/home'),
          icon: const Icon(Icons.arrow_back),
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          TextField(
            controller: _owner,
            textCapitalization: TextCapitalization.words,
            decoration: InputDecoration(labelText: l10n.ownerName),
            onChanged: (_) => setState(() {}),
          ),
          const SizedBox(height: 12),
          TextField(
            controller: _phone,
            keyboardType: TextInputType.phone,
            decoration: InputDecoration(labelText: l10n.ownerPhone),
            onChanged: (_) => setState(() {}),
          ),
          const SizedBox(height: 12),
          TextField(
            controller: _pet,
            textCapitalization: TextCapitalization.words,
            decoration: InputDecoration(labelText: l10n.petName),
            onChanged: (_) => setState(() {}),
          ),
          const SizedBox(height: 16),
          Text(l10n.speciesLabel),
          const SizedBox(height: 8),
          SegmentedButton<Species>(
            segments: [
              ButtonSegment(value: Species.dog, label: Text(l10n.speciesDog)),
              ButtonSegment(value: Species.cat, label: Text(l10n.speciesCat)),
            ],
            selected: {_species},
            onSelectionChanged: (value) =>
                setState(() => _species = value.first),
          ),
          const SizedBox(height: 16),
          Text(l10n.sexLabel),
          const SizedBox(height: 8),
          SegmentedButton<PetSex>(
            emptySelectionAllowed: true,
            segments: [
              ButtonSegment(value: PetSex.male, label: Text(l10n.sexMale)),
              ButtonSegment(value: PetSex.female, label: Text(l10n.sexFemale)),
            ],
            selected: {?_sex},
            onSelectionChanged: (value) {
              setState(() => _sex = value.isEmpty ? null : value.first);
            },
          ),
          const SizedBox(height: 16),
          PrimaryAction(
            label: l10n.save,
            onPressed: () => _save(context, repo),
          ),
          NoticeText(text: _notice, isError: _notice != null),
        ],
      ),
    );
  }

  Future<void> _save(BuildContext context, ClinicRepository repo) async {
    final l10n = context.l10n;
    final ownerName = _owner.text.trim();
    final phone = _phone.text.trim();
    final petName = _pet.text.trim();
    if (ownerName.isEmpty || phone.isEmpty || petName.isEmpty || _sex == null) {
      setState(
        () => _notice = _sex == null ? l10n.chooseSex : l10n.requiredField,
      );
      return;
    }
    final ownerWrite = await repo.finish(
      () => repo.saveOwner(
        Owner(id: '', clinicId: '', name: ownerName, phone: phone),
      ),
    );
    if (!context.mounted) return;
    if (!ownerWrite.confirmed || ownerWrite.value == null) {
      setState(() => _notice = failedText(l10n, ownerWrite));
      return;
    }
    final petWrite = await repo.finish(
      () => repo.savePet(
        Pet(
          id: '',
          clinicId: '',
          ownerId: ownerWrite.value!.id,
          name: petName,
          species: _species,
          sex: _sex!,
          status: PetStatus.active,
          allergies: const [],
          chronicConditions: const [],
        ),
      ),
    );
    if (!context.mounted) return;
    if (!petWrite.confirmed || petWrite.value == null) {
      setState(() => _notice = failedText(l10n, petWrite));
      return;
    }
    context.pushReplacement('/pets/${petWrite.value!.id}');
  }
}
