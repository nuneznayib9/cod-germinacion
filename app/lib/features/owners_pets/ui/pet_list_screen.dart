import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/providers.dart';
import '../../../core/theme/clinical_theme.dart';
import '../../../shared/clinic_art.dart';
import '../../../shared/clinic_widgets.dart';
import '../../../shared/labels.dart';

class PetListScreen extends ConsumerWidget {
  const PetListScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final repo = ref.watch(clinicRepositoryProvider);
    final pets = repo.listPets();
    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.patientsTitle),
        leading: IconButton(
          tooltip: l10n.appTitle,
          onPressed: () => context.go('/home'),
          icon: const Icon(Icons.arrow_back),
        ),
      ),
      body: pets.isEmpty
          ? Center(child: Text(l10n.emptyPets))
          : PageBody(
              children: [
                PageHero(
                  asset: ClinicArt.pets,
                  title: l10n.patientsTitle,
                  subtitle: l10n.pagePetsBlurb,
                ),
                const SizedBox(height: 12),
                for (final pet in pets)
                  Card(
                    child: ListTile(
                      contentPadding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 8,
                      ),
                      leading: CircleAvatar(
                        backgroundColor: ClinicalTheme.accentSoft,
                        foregroundColor: ClinicalTheme.accent,
                        child: Text(
                          pet.name.isEmpty ? '?' : pet.name.substring(0, 1),
                          style: const TextStyle(fontWeight: FontWeight.w800),
                        ),
                      ),
                      title: Text(
                        pet.name,
                        style: const TextStyle(fontWeight: FontWeight.w700),
                      ),
                      subtitle: Text(
                        '${speciesLabel(l10n, pet.species)} · ${petStatusLabel(l10n, pet.status)}\n${l10n.tutorLabel}: ${repo.ownerById(pet.ownerId)?.name ?? ''}',
                      ),
                      isThreeLine: true,
                      trailing: pet.allergies.isEmpty
                          ? const Icon(Icons.chevron_right)
                          : Text(
                              l10n.allergyFlag,
                              style: const TextStyle(
                                color: ClinicalTheme.alert,
                                fontWeight: FontWeight.w800,
                              ),
                            ),
                      onTap: () => context.push('/pets/${pet.id}'),
                    ),
                  ),
              ],
            ),
    );
  }
}
