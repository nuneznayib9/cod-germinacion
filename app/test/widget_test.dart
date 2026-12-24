import 'dart:io';

import 'package:clinica_veterinaria/app.dart';
import 'package:clinica_veterinaria/core/providers.dart';
import 'package:clinica_veterinaria/features/auth/ui/home_screen.dart';
import 'package:clinica_veterinaria/features/clinic/data/demo_seed.dart';
import 'package:clinica_veterinaria/features/clinic/data/snapshot_store_io.dart';
import 'package:clinica_veterinaria/features/clinic/ui/clinic_admin_screen.dart';
import 'package:clinica_veterinaria/features/clinical_records/ui/sign_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';

void main() {
  testWidgets('login shows the device banner and hides passwords', (
    tester,
  ) async {
    await _open(tester);

    expect(find.byKey(const Key('demo-banner')), findsOneWidget);
    expect(
      find.text(
        'Datos de prueba en este dispositivo. No es la nube de la clínica.',
      ),
      findsOneWidget,
    );
    expect(find.textContaining('vet@local.test'), findsOneWidget);
    expect(find.textContaining('reception@local.test'), findsOneWidget);
    expect(find.textContaining('vet-local'), findsNothing);
    expect(find.textContaining('reception-local'), findsNothing);
    expect(find.textContaining('No es la nube de la clínica'), findsWidgets);
  });

  testWidgets('receptionist cannot open sign or prescription routes', (
    tester,
  ) async {
    await _open(tester);

    final button = find.byKey(const Key('sign-in-${DemoSeed.receptionId}'));
    await tester.ensureVisible(button);
    await tester.tap(button);
    await tester.pumpAndSettle();

    expect(find.byType(HomeScreen), findsOneWidget);
    final context = tester.element(find.byType(HomeScreen));
    GoRouter.of(context).go('/consultations/missing/sign');
    await tester.pumpAndSettle();
    expect(find.byType(SignScreen), findsNothing);
    expect(find.byType(HomeScreen), findsOneWidget);

    GoRouter.of(context).go('/consultations/missing/prescription');
    await tester.pumpAndSettle();
    expect(find.byType(HomeScreen), findsOneWidget);
    expect(find.text('Alergia: carprofen'), findsNothing);

    GoRouter.of(context).go('/pets/${DemoSeed.dogId}/vaccinations/new');
    await tester.pumpAndSettle();
    expect(find.byType(HomeScreen), findsOneWidget);

    GoRouter.of(context).go('/pets/${DemoSeed.dogId}/dewormings/new');
    await tester.pumpAndSettle();
    expect(find.byType(HomeScreen), findsOneWidget);
  });

  testWidgets('the pet file keeps the allergy header visible', (tester) async {
    await _open(tester);

    final button = find.byKey(const Key('sign-in-${DemoSeed.vetId}'));
    await tester.ensureVisible(button);
    await tester.tap(button);
    await tester.pumpAndSettle();

    await tester.tap(find.text('Mascotas'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Luna'));
    await tester.pumpAndSettle();

    expect(find.byKey(const Key('allergy-header')), findsOneWidget);
    expect(find.text('Alergia: carprofen'), findsOneWidget);
    expect(find.text('Firmar'), findsNothing);
    expect(find.text('Abrir receta'), findsNothing);

    await tester.tap(find.text('Nueva consulta'));
    await tester.pumpAndSettle();
    expect(find.byKey(const Key('allergy-header')), findsOneWidget);
    expect(find.text('Abrir firma'), findsNothing);
    expect(find.text('Abrir receta'), findsNothing);
  });

  testWidgets('a saved appointment stays on the file and on today agenda', (
    tester,
  ) async {
    await _open(tester);
    await tester.tap(find.byKey(const Key('sign-in-${DemoSeed.receptionId}')));
    await tester.pumpAndSettle();
    expect(find.byKey(const Key('agenda-empty')), findsOneWidget);

    await tester.tap(find.text('Mascotas'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Luna'));
    await tester.pumpAndSettle();
    final create = find.text('Nueva cita');
    await tester.ensureVisible(create);
    await tester.tap(create);
    await tester.pumpAndSettle();

    await tester.tap(find.byKey(const Key('appointment-save')));
    await tester.pumpAndSettle();
    expect(find.text('Elige la fecha.'), findsWidgets);
    expect(find.textContaining('Programada'), findsNothing);

    await tester.tap(find.byKey(const Key('appointment-date')));
    await _acceptDialog(tester);
    await tester.tap(find.byKey(const Key('appointment-save')));
    await tester.pumpAndSettle();
    expect(find.text('Elige la hora.'), findsWidgets);

    await tester.tap(find.byKey(const Key('appointment-time')));
    await _acceptDialog(tester);
    await tester.enterText(
      find.byKey(const Key('appointment-reason')),
      'Control anual',
    );
    await tester.tap(find.byKey(const Key('appointment-save')));
    await tester.pumpAndSettle();

    expect(find.textContaining('Control anual'), findsOneWidget);
    expect(find.textContaining('Programada'), findsOneWidget);

    GoRouter.of(tester.element(find.textContaining('Control anual')))
        .go('/home');
    await tester.pumpAndSettle();
    expect(find.byKey(const Key('agenda-empty')), findsNothing);
    expect(find.textContaining('Control anual'), findsOneWidget);

    await tester.tap(find.textContaining('Control anual'));
    await tester.pumpAndSettle();
    expect(find.text('Programada'), findsOneWidget);
    await tester.tap(find.byKey(const Key('appointment-confirm')));
    await tester.pumpAndSettle();
    expect(find.text('Confirmada'), findsOneWidget);

    GoRouter.of(tester.element(find.text('Confirmada'))).go('/home');
    await tester.pumpAndSettle();
    await tester.tap(find.textContaining('Control anual'));
    await tester.pumpAndSettle();
    expect(find.text('Confirmada'), findsOneWidget);

    await tester.tap(find.byKey(const Key('appointment-cancel')));
    await tester.pumpAndSettle();
    expect(find.text('Cancelada'), findsOneWidget);
    GoRouter.of(tester.element(find.text('Cancelada'))).go('/agenda');
    await tester.pumpAndSettle();
    expect(find.textContaining('Cancelada'), findsOneWidget);
    expect(find.textContaining('Control anual'), findsOneWidget);
    expect(find.byKey(const Key('agenda-empty')), findsNothing);
  });

  testWidgets('a vaccine without a next date stays on the file', (
    tester,
  ) async {
    await _open(tester);
    await tester.tap(find.byKey(const Key('sign-in-${DemoSeed.vetId}')));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Mascotas'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Luna'));
    await tester.pumpAndSettle();

    final create = find.text('Nueva vacuna');
    await tester.ensureVisible(create);
    await tester.tap(create);
    await tester.pumpAndSettle();

    await tester.tap(find.byKey(const Key('vaccine-save')));
    await tester.pumpAndSettle();
    expect(find.text('Falta el producto. No se guardó.'), findsOneWidget);

    await tester.enterText(find.byKey(const Key('vaccine-product')), 'Rabia');
    await tester.tap(find.byKey(const Key('vaccine-save')));
    await tester.pumpAndSettle();
    expect(
      find.text('Falta la fecha de aplicación. No se guardó.'),
      findsOneWidget,
    );
    expect(find.text('Nueva vacuna'), findsOneWidget);

    await tester.tap(find.byKey(const Key('vaccine-applied')));
    await _acceptDialog(tester);
    await tester.ensureVisible(find.byKey(const Key('vaccine-save')));
    await tester.tap(find.byKey(const Key('vaccine-save')));
    await tester.pumpAndSettle();

    expect(find.text('Rabia'), findsOneWidget);
    expect(find.textContaining('Próxima:'), findsNothing);
    expect(find.text('Nueva vacuna'), findsOneWidget);
  });

  testWidgets(
    'receptionist does not see inventory and the route stays closed',
    (tester) async {
      await _open(tester);
      final button = find.byKey(const Key('sign-in-${DemoSeed.receptionId}'));
      await tester.ensureVisible(button);
      await tester.tap(button);
      await tester.pumpAndSettle();

      expect(find.byType(HomeScreen), findsOneWidget);
      expect(find.text('Inventario'), findsNothing);
      final context = tester.element(find.byType(HomeScreen));
      GoRouter.of(context).go('/inventory');
      await tester.pumpAndSettle();
      expect(find.byType(HomeScreen), findsOneWidget);
      expect(find.text('Inventario'), findsNothing);

      GoRouter.of(context).go('/inventory/new');
      await tester.pumpAndSettle();
      expect(find.byType(HomeScreen), findsOneWidget);

      GoRouter.of(context).go('/consultations/missing/use');
      await tester.pumpAndSettle();
      expect(find.byType(HomeScreen), findsOneWidget);
    },
  );

  testWidgets('only the clinic admin edits the clinic saved on disk', (
    tester,
  ) async {
    await _open(tester);
    final reception = find.byKey(const Key('sign-in-${DemoSeed.receptionId}'));
    await tester.ensureVisible(reception);
    await tester.tap(reception);
    await tester.pumpAndSettle();

    expect(find.byKey(const Key('open-clinic')), findsNothing);
    GoRouter.of(tester.element(find.byType(HomeScreen))).go('/clinic');
    await tester.pumpAndSettle();
    expect(find.byType(ClinicAdminScreen), findsNothing);
    expect(find.byType(HomeScreen), findsOneWidget);

    await tester.scrollUntilVisible(
      find.text('Salir'),
      300,
      scrollable: find.byType(Scrollable).first,
    );
    await tester.tap(find.text('Salir'));
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const Key('sign-in-${DemoSeed.adminId}')));
    await tester.pumpAndSettle();
    expect(find.byKey(const Key('open-clinic')), findsOneWidget);
    await tester.tap(find.byKey(const Key('open-clinic')));
    await tester.pumpAndSettle();
    expect(find.byType(ClinicAdminScreen), findsOneWidget);

    await tester.enterText(find.byKey(const Key('clinic-name')), '');
    await tester.tap(find.byKey(const Key('clinic-save')));
    await tester.pumpAndSettle();
    expect(
      find.text('El nombre de la clínica no puede quedar vacío.'),
      findsOneWidget,
    );

    await tester.enterText(
      find.byKey(const Key('clinic-name')),
      'Clínica del Parque',
    );
    await tester.enterText(find.byKey(const Key('clinic-phone')), '3001112233');
    await tester.enterText(find.byKey(const Key('clinic-address')), 'Calle 10');
    await tester.ensureVisible(find.byKey(const Key('clinic-save')));
    await tester.tap(find.byKey(const Key('clinic-save')));
    await tester.pumpAndSettle();
    expect(
      find.text('Datos de la clínica guardados en este dispositivo.'),
      findsOneWidget,
    );

    GoRouter.of(tester.element(find.byType(ClinicAdminScreen))).go('/home');
    await tester.pumpAndSettle();
    expect(find.textContaining('Clínica del Parque'), findsOneWidget);

    await tester.tap(find.byKey(const Key('open-clinic')));
    await tester.pumpAndSettle();
    expect(find.text('Clínica del Parque'), findsWidgets);
    expect(find.text('3001112233'), findsOneWidget);
    expect(find.text('Calle 10'), findsOneWidget);
  });

  testWidgets('care board is for the veterinarian and hidden from reception', (
    tester,
  ) async {
    await _open(tester);

    await tester.tap(find.byKey(const Key('sign-in-${DemoSeed.vetId}')));
    await tester.pumpAndSettle();
    expect(find.byKey(const Key('open-care-board')), findsOneWidget);
    await tester.tap(find.byKey(const Key('open-care-board')));
    await tester.pumpAndSettle();
    expect(find.text('Vencido'), findsOneWidget);
    expect(find.text('Próximos 30 días'), findsOneWidget);

    GoRouter.of(tester.element(find.text('Vencido'))).go('/home');
    await tester.pumpAndSettle();
    await tester.scrollUntilVisible(
      find.text('Salir'),
      300,
      scrollable: find.byType(Scrollable).first,
    );
    await tester.tap(find.text('Salir'));
    await tester.pumpAndSettle();

    await tester.tap(find.byKey(const Key('sign-in-${DemoSeed.receptionId}')));
    await tester.pumpAndSettle();
    expect(find.byKey(const Key('open-care-board')), findsNothing);
    GoRouter.of(tester.element(find.text('Mascotas'))).go('/control');
    await tester.pumpAndSettle();
    expect(find.text('Vencido'), findsNothing);
    expect(find.text('Mascotas'), findsOneWidget);
  });
}

Future<void> _acceptDialog(WidgetTester tester) async {
  await tester.pumpAndSettle();
  await tester.tap(find.widgetWithText(TextButton, 'ACEPTAR'));
  await tester.pumpAndSettle();
}

Future<void> _open(WidgetTester tester) async {
  tester.view.physicalSize = const Size(1200, 2400);
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.resetPhysicalSize);
  addTearDown(tester.view.resetDevicePixelRatio);
  final directory = Directory.systemTemp.createTempSync('clinica-widget-');
  addTearDown(() {
    if (directory.existsSync()) directory.deleteSync(recursive: true);
  });
  final store = FileSnapshotStore(File('${directory.path}/clinic.json'));
  await tester.pumpWidget(
    ProviderScope(
      overrides: [snapshotStoreProvider.overrideWithValue(store)],
      child: const ClinicaApp(),
    ),
  );
  await tester.pumpAndSettle();
  expect(store.exists, isTrue);
}
