import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'core/providers.dart';
import 'core/routing/app_router.dart';
import 'core/theme/clinical_theme.dart';
import 'l10n/gen/app_localizations.dart';

class ClinicaApp extends ConsumerWidget {
  const ClinicaApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final router = ref.watch(appRouterProvider);
    final locale = ref.watch(localeControllerProvider);
    return MaterialApp.router(
      title: 'Clínica veterinaria',
      onGenerateTitle: (context) => AppLocalizations.of(context).appTitle,
      theme: ClinicalTheme.light(),
      locale: locale,
      supportedLocales: AppLocalizations.supportedLocales,
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      routerConfig: router,
    );
  }
}
