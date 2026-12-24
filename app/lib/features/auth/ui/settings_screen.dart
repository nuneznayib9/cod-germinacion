import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/providers.dart';
import '../../../shared/clinic_widgets.dart';

class SettingsScreen extends ConsumerWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final locale = ref.watch(localeControllerProvider);
    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.settings),
        leading: IconButton(
          tooltip: l10n.appTitle,
          onPressed: () => context.go('/home'),
          icon: const Icon(Icons.arrow_back),
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Text(l10n.language),
          const SizedBox(height: 12),
          SegmentedButton<Locale>(
            segments: [
              ButtonSegment(
                value: const Locale('es'),
                label: Text(l10n.spanish),
              ),
              ButtonSegment(
                value: const Locale('en'),
                label: Text(l10n.english),
              ),
            ],
            selected: {locale},
            onSelectionChanged: (value) {
              ref.read(localeControllerProvider.notifier).use(value.first);
            },
          ),
          const SizedBox(height: 24),
          OutlinedButton(
            onPressed: () => context.push('/tema'),
            child: Text(l10n.themeGalleryOpen),
          ),
        ],
      ),
    );
  }
}
