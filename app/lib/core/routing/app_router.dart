import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../features/appointments/ui/agenda_screen.dart';
import '../../features/appointments/ui/appointment_detail_screen.dart';
import '../../features/appointments/ui/appointment_form_screen.dart';
import '../../features/auth/domain/role.dart';
import '../../features/auth/ui/home_screen.dart';
import '../../features/auth/ui/login_screen.dart';
import '../../features/auth/ui/settings_screen.dart';
import '../../features/auth/ui/theme_gallery_screen.dart';
import '../../features/clinic/ui/clinic_admin_screen.dart';
import '../../features/clinic/ui/staff_form_screen.dart';
import '../../features/clinical_records/domain/consultation.dart';
import '../../features/clinical_records/ui/consultation_screen.dart';
import '../../features/clinical_records/ui/sign_screen.dart';
import '../../features/dentistry/ui/dentistry_screen.dart';
import '../../features/inventory/domain/inventory.dart';
import '../../features/inventory/ui/inventory_item_screen.dart';
import '../../features/inventory/ui/inventory_list_screen.dart';
import '../../features/inventory/ui/inventory_movement_screen.dart';
import '../../features/owners_pets/ui/new_patient_screen.dart';
import '../../features/owners_pets/ui/pet_detail_screen.dart';
import '../../features/owners_pets/ui/pet_list_screen.dart';
import '../../features/prescriptions/ui/prescription_screen.dart';
import '../../features/prevention/ui/care_board_screen.dart';
import '../../features/prevention/ui/owner_care_sheet_screen.dart';
import '../../features/prevention/ui/prevention_forms.dart';
import '../../features/study/ui/study_animal_screen.dart';
import '../../features/study/domain/study_plates.dart';
import '../../features/study/ui/study_habitats_screen.dart';
import '../../features/study/ui/study_index_screen.dart';
import '../../features/study/ui/study_plate_screen.dart';
import '../../features/study/ui/study_system_screen.dart';
import '../../shared/clinic_widgets.dart';
import '../providers.dart';

final appRouterProvider = Provider<GoRouter>((ref) {
  final repo = ref.read(clinicRepositoryProvider);
  final router = GoRouter(
    initialLocation: '/login',
    refreshListenable: repo,
    redirect: (context, state) {
      final loggedIn = repo.session != null;
      final location = state.matchedLocation;
      final atLogin = location == '/login';
      if (!loggedIn) return atLogin ? null : '/login';
      if (atLogin) return '/home';
      final role = repo.session!.role;
      final managesClinic =
          location == '/clinic' || location.startsWith('/clinic/');
      if (managesClinic && !RoleAccess.canManageClinic(role)) {
        return '/home';
      }
      if (location.endsWith('/sign') && !RoleAccess.canOpenSign(role)) {
        return '/home';
      }
      if (location.endsWith('/prescription') &&
          !RoleAccess.canOpenPrescription(role)) {
        return '/home';
      }
      final booksPrevention =
          location.contains('/vaccinations/new') ||
          location.contains('/dewormings/new');
      if (booksPrevention && !RoleAccess.canRecordPrevention(role)) {
        return '/home';
      }
      final opensCareControl =
          location == '/control' || location.endsWith('/care-sheet');
      if (opensCareControl && !RoleAccess.canRecordPrevention(role)) {
        return '/home';
      }
      final booksAgenda =
          location.contains('/appointments/new') ||
          (location.contains('/appointments/') && location.endsWith('/edit'));
      if (booksAgenda && !RoleAccess.canSchedule(role)) {
        return '/home';
      }
      final opensInventory =
          location == '/inventory' || location.startsWith('/inventory/');
      if (opensInventory && !InventoryRules.canView(role)) {
        return '/home';
      }
      if (location == '/inventory/new' && !InventoryRules.canCreateItem(role)) {
        return '/home';
      }
      if (location.endsWith('/move') && !InventoryRules.canRecordAny(role)) {
        return '/home';
      }
      if (location.endsWith('/use') &&
          !InventoryRules.canRecordMovement(role, MovementKind.clinicalUse)) {
        return '/home';
      }
      return null;
    },
    routes: [
      ShellRoute(
        builder: (context, state, child) => ClinicShell(child: child),
        routes: [
          GoRoute(
            path: '/login',
            builder: (context, state) => const LoginScreen(),
          ),
          GoRoute(
            path: '/home',
            builder: (context, state) => const HomeScreen(),
          ),
          GoRoute(
            path: '/tema',
            builder: (context, state) => const ThemeGalleryScreen(),
          ),
          GoRoute(
            path: '/study',
            builder: (context, state) => const StudyIndexScreen(),
            routes: [
              GoRoute(
                path: 'habitats',
                builder: (context, state) => const StudyHabitatsScreen(),
              ),
              GoRoute(
                path: ':animalId',
                builder: (context, state) => StudyAnimalScreen(
                  animalId: state.pathParameters['animalId']!,
                ),
                routes: [
                  GoRoute(
                    path: ':pageId',
                    builder: (context, state) {
                      final animalId = state.pathParameters['animalId']!;
                      final pageId = state.pathParameters['pageId']!;
                      if (StudyPlate.tryParse(pageId) != null) {
                        return StudyPlateScreen(
                          animalId: animalId,
                          plateId: pageId,
                        );
                      }
                      return StudySystemScreen(
                        animalId: animalId,
                        systemId: pageId,
                      );
                    },
                  ),
                ],
              ),
            ],
          ),
          GoRoute(
            path: '/agenda',
            builder: (context, state) => const AgendaScreen(),
          ),
          GoRoute(
            path: '/pets/:petId/appointments/new',
            builder: (context, state) =>
                AppointmentFormScreen(petId: state.pathParameters['petId']),
          ),
          GoRoute(
            path: '/appointments/:id/edit',
            builder: (context, state) => AppointmentFormScreen(
              appointmentId: state.pathParameters['id'],
            ),
          ),
          GoRoute(
            path: '/appointments/:id',
            builder: (context, state) => AppointmentDetailScreen(
              appointmentId: state.pathParameters['id']!,
            ),
          ),
          GoRoute(
            path: '/control',
            builder: (context, state) => const CareBoardScreen(),
          ),
          GoRoute(
            path: '/pets/:petId/care-sheet',
            builder: (context, state) =>
                OwnerCareSheetScreen(petId: state.pathParameters['petId']!),
          ),
          GoRoute(
            path: '/pets/:petId/vaccinations/new',
            builder: (context, state) =>
                VaccinationFormScreen(petId: state.pathParameters['petId']!),
          ),
          GoRoute(
            path: '/pets/:petId/dewormings/new',
            builder: (context, state) =>
                DewormingFormScreen(petId: state.pathParameters['petId']!),
          ),
          GoRoute(
            path: '/inventory',
            builder: (context, state) => const InventoryListScreen(),
          ),
          GoRoute(
            path: '/inventory/new',
            builder: (context, state) => const InventoryItemFormScreen(),
          ),
          GoRoute(
            path: '/inventory/:itemId/move',
            builder: (context, state) => InventoryMovementScreen(
              itemId: state.pathParameters['itemId']!,
            ),
          ),
          GoRoute(
            path: '/inventory/:itemId',
            builder: (context, state) =>
                InventoryItemScreen(itemId: state.pathParameters['itemId']!),
          ),
          GoRoute(
            path: '/settings',
            builder: (context, state) => const SettingsScreen(),
          ),
          GoRoute(
            path: '/clinic',
            builder: (context, state) => const ClinicAdminScreen(),
          ),
          GoRoute(
            path: '/clinic/staff/new',
            builder: (context, state) => const StaffFormScreen(),
          ),
          GoRoute(
            path: '/pets',
            builder: (context, state) => const PetListScreen(),
          ),
          GoRoute(
            path: '/patients/new',
            builder: (context, state) => const NewPatientScreen(),
          ),
          GoRoute(
            path: '/pets/:petId/dentistry',
            builder: (context, state) =>
                DentistryScreen(petId: state.pathParameters['petId']),
          ),
          GoRoute(
            path: '/pets/:petId',
            builder: (context, state) =>
                PetDetailScreen(petId: state.pathParameters['petId']!),
          ),
          GoRoute(
            path: '/pets/:petId/consultations/new',
            builder: (context, state) {
              final kind = state.uri.queryParameters['kind'] == 'dentistry'
                  ? ConsultationKind.dentistry
                  : ConsultationKind.general;
              return ConsultationScreen(
                petId: state.pathParameters['petId'],
                kind: kind,
              );
            },
          ),
          GoRoute(
            path: '/consultations/:id',
            builder: (context, state) =>
                ConsultationScreen(consultationId: state.pathParameters['id']),
          ),
          GoRoute(
            path: '/consultations/:id/use',
            builder: (context, state) =>
                ClinicalUseScreen(consultationId: state.pathParameters['id']!),
          ),
          GoRoute(
            path: '/consultations/:id/sign',
            builder: (context, state) =>
                SignScreen(consultationId: state.pathParameters['id']!),
          ),
          GoRoute(
            path: '/consultations/:id/prescription',
            builder: (context, state) =>
                PrescriptionScreen(consultationId: state.pathParameters['id']!),
          ),
          GoRoute(
            path: '/consultations/:id/dentistry',
            builder: (context, state) =>
                DentistryScreen(consultationId: state.pathParameters['id']!),
          ),
        ],
      ),
    ],
  );
  ref.onDispose(router.dispose);
  return router;
});
