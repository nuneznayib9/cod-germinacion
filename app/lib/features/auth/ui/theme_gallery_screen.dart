import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../core/theme/clinical_theme.dart';
import '../../../shared/clinic_widgets.dart';

/// Galería del tema. Sirve para ver la identidad antes de aprobarla.
class ThemeGalleryScreen extends StatelessWidget {
  const ThemeGalleryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final text = Theme.of(context).textTheme;
    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.themeGallery),
        leading: IconButton(
          tooltip: l10n.settings,
          onPressed: () => context.go('/settings'),
          icon: const Icon(Icons.arrow_back),
        ),
      ),
      body: PageBody(
        children: [
          Text(l10n.appTitle, style: text.headlineSmall),
          const SizedBox(height: ClinicalTheme.space2),
          Text(l10n.homeDesk, style: text.titleMedium),
          const SizedBox(height: ClinicalTheme.space2),
          Text(l10n.themeGalleryBody, style: text.bodyLarge),
          const SizedBox(height: ClinicalTheme.space4),
          PrimaryAction(label: l10n.signIn, onPressed: () {}),
          const SizedBox(height: ClinicalTheme.space2),
          SecondaryAction(label: l10n.settings, onPressed: () {}),
          const SizedBox(height: ClinicalTheme.space2),
          PrimaryAction(label: l10n.signIn, onPressed: null),
          const SizedBox(height: ClinicalTheme.space4),
          TextField(decoration: InputDecoration(labelText: l10n.searchHint)),
          const SizedBox(height: ClinicalTheme.space3),
          TextField(
            decoration: InputDecoration(
              labelText: l10n.emailLabel,
              errorText: l10n.themeFieldError,
            ),
          ),
          const SizedBox(height: ClinicalTheme.space4),
          Wrap(
            spacing: ClinicalTheme.space2,
            runSpacing: ClinicalTheme.space2,
            children: [
              Chip(label: Text(l10n.careOverdue)),
              Chip(label: Text(l10n.careSoon)),
              Chip(label: Text(l10n.petStatusActive)),
            ],
          ),
          const SizedBox(height: ClinicalTheme.space4),
          Card(
            child: ListTile(
              title: Text(l10n.pets),
              subtitle: Text(l10n.pagePetsBlurb),
            ),
          ),
          const SizedBox(height: ClinicalTheme.space3),
          PageSection(
            title: l10n.agendaToday,
            child: Text(l10n.agendaEmpty, key: const Key('gallery-empty')),
          ),
          const SizedBox(height: ClinicalTheme.space3),
          NoticeText(text: l10n.themeLoadError, isError: true),
        ],
      ),
    );
  }
}
