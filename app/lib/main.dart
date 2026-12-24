import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import 'app.dart';
import 'core/providers.dart';
import 'features/clinic/data/supabase_clinic_repository.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  const url = String.fromEnvironment('SUPABASE_URL');
  const anonKey = String.fromEnvironment('SUPABASE_ANON_KEY');
  if (url.isEmpty || anonKey.isEmpty) {
    runApp(const MissingConnectionApp());
    return;
  }
  await Supabase.initialize(url: url, publishableKey: anonKey);
  final repo = SupabaseClinicRepository(
    client: Supabase.instance.client,
    supabaseUrl: url,
    anonKey: anonKey,
  );
  await repo.hydrate();
  runApp(
    ProviderScope(
      overrides: [clinicRepositoryProvider.overrideWith((ref) => repo)],
      child: const ClinicaApp(),
    ),
  );
}

class MissingConnectionApp extends StatelessWidget {
  const MissingConnectionApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      home: Scaffold(
        body: Center(child: Text('Falta la conexión con la clínica')),
      ),
    );
  }
}
