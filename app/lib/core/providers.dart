import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../features/clinic/data/in_memory_clinic_repository.dart';
import '../features/clinic/data/snapshot_store.dart';
import '../features/clinic/domain/clinic_repository.dart';

final snapshotStoreProvider = Provider<SnapshotStore>((ref) {
  throw StateError('El almacén del dispositivo no está listo.');
});

final clinicRepositoryProvider = ChangeNotifierProvider<ClinicRepository>((
  ref,
) {
  return InMemoryClinicRepository.opened(ref.watch(snapshotStoreProvider));
});

class LocaleController extends Notifier<Locale> {
  @override
  Locale build() => const Locale('es');

  void use(Locale locale) => state = locale;
}

final localeControllerProvider = NotifierProvider<LocaleController, Locale>(
  LocaleController.new,
);
