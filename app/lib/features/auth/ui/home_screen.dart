import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/providers.dart';
import '../../../core/theme/clinical_theme.dart';
import '../../../l10n/gen/app_localizations.dart';
import '../../../shared/clinic_art.dart';
import '../../../shared/clinic_widgets.dart';
import '../../../shared/labels.dart';
import '../../appointments/ui/agenda_screen.dart';
import '../../auth/domain/role.dart';
import '../../clinical_records/domain/consultation.dart';
import '../../inventory/domain/inventory.dart';
import '../../owners_pets/domain/records.dart';
import '../../prevention/domain/care_control.dart';

class HomeScreen extends ConsumerStatefulWidget {
  const HomeScreen({super.key});

  @override
  ConsumerState<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends ConsumerState<HomeScreen> {
  final _query = TextEditingController();

  @override
  void dispose() {
    _query.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final repo = ref.watch(clinicRepositoryProvider);
    final session = repo.session;
    if (session == null) return const SizedBox.shrink();
    final clinic = repo.clinicById(session.activeClinicId);
    final pets = repo.listPets();
    final matches = _matches(pets, _query.text, repo.ownerById);
    final drafts = <({Pet pet, Consultation consultation})>[];
    for (final pet in pets) {
      for (final consultation in repo.consultationsForPet(pet.id)) {
        if (consultation.status == ConsultationStatus.draft) {
          drafts.add((pet: pet, consultation: consultation));
        }
      }
    }
    drafts.sort((a, b) {
      final left =
          a.consultation.openedAt ?? DateTime.fromMillisecondsSinceEpoch(0);
      final right =
          b.consultation.openedAt ?? DateTime.fromMillisecondsSinceEpoch(0);
      return right.compareTo(left);
    });
    final careRows = RoleAccess.canRecordPrevention(session.role)
        ? CareControl.board(
            pets: pets,
            vaccinations: [
              for (final pet in pets) ...repo.vaccinationsForPet(pet.id),
            ],
            dewormings: [
              for (final pet in pets) ...repo.dewormingsForPet(pet.id),
            ],
            today: DateTime.now(),
          )
        : const <CareDue>[];

    return Scaffold(
      appBar: AppBar(title: Text(l10n.appTitle)),
      body: PageBody(
        children: [
          _DeskHeader(
            greeting: l10n.homeGreeting(session.displayName),
            detail: '${roleLabel(l10n, session.role)} · ${clinic?.name ?? ''}',
          ),
          const SizedBox(height: ClinicalTheme.space3),
          TextField(
            controller: _query,
            textInputAction: TextInputAction.search,
            decoration: InputDecoration(
              labelText: l10n.searchHint,
              prefixIcon: const Icon(Icons.search),
            ),
            onChanged: (_) => setState(() {}),
          ),
          if (_query.text.trim().isNotEmpty) ...[
            const SizedBox(height: ClinicalTheme.space3),
            if (matches.isEmpty)
              Text(l10n.searchEmpty)
            else
              for (final pet in matches)
                _PetMatch(pet: pet, owner: repo.ownerById(pet.ownerId)),
          ],
          const SizedBox(height: ClinicalTheme.space4),
          Text(l10n.homeDesk, style: Theme.of(context).textTheme.titleMedium),
          const SizedBox(height: ClinicalTheme.space2),
          PageSection(
            title: l10n.agendaToday,
            trailing: TextButton(
              key: const Key('open-agenda'),
              onPressed: () => context.push('/agenda'),
              child: Text(l10n.agenda),
            ),
            child: const TodayAgenda(),
          ),
          if (RoleAccess.canRecordPrevention(session.role)) ...[
            const SizedBox(height: ClinicalTheme.space3),
            PageSection(
              title: l10n.openCareBoard,
              trailing: TextButton(
                key: const Key('open-care-board'),
                onPressed: () => context.push('/control'),
                child: Text(l10n.careBoardTitle),
              ),
              child: _CareToday(rows: careRows, petName: repo.petById),
            ),
          ],
          const SizedBox(height: ClinicalTheme.space3),
          PageSection(
            title: l10n.draftsTitle,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                if (drafts.isEmpty) Text(l10n.noDrafts),
                for (final row in drafts)
                  ListTile(
                    contentPadding: EdgeInsets.zero,
                    title: Text(row.pet.name),
                    subtitle: Text(_draftLine(l10n, row.consultation)),
                    onTap: () =>
                        context.push('/consultations/${row.consultation.id}'),
                  ),
              ],
            ),
          ),
          const SizedBox(height: ClinicalTheme.space4),
          Text(l10n.homePages, style: Theme.of(context).textTheme.titleMedium),
          const SizedBox(height: ClinicalTheme.space2),
          _DeskLink(
            asset: ClinicArt.pets,
            title: l10n.pets,
            onPressed: () => context.push('/pets'),
          ),
          _DeskLink(
            asset: ClinicArt.pets,
            title: l10n.newPatient,
            onPressed: () => context.push('/patients/new'),
          ),
          _DeskLink(
            key: const Key('open-study'),
            asset: ClinicArt.study,
            title: l10n.studyTitle,
            onPressed: () => context.push('/study'),
          ),
          if (InventoryRules.canView(session.role))
            _DeskLink(
              key: const Key('open-inventory'),
              asset: ClinicArt.inventory,
              title: l10n.inventory,
              onPressed: () => context.push('/inventory'),
            ),
          if (RoleAccess.canManageClinic(session.role))
            _DeskLink(
              key: const Key('open-clinic'),
              asset: ClinicArt.clinic,
              title: l10n.clinicEntry,
              onPressed: () => context.push('/clinic'),
            ),
          const SizedBox(height: ClinicalTheme.space3),
          SecondaryAction(
            label: l10n.settings,
            onPressed: () => context.push('/settings'),
          ),
          const SizedBox(height: ClinicalTheme.space2),
          TextButton(onPressed: repo.signOut, child: Text(l10n.signOut)),
        ],
      ),
    );
  }

  List<Pet> _matches(
    List<Pet> pets,
    String raw,
    Owner? Function(String id) ownerById,
  ) {
    final query = raw.trim().toLowerCase();
    if (query.isEmpty) return const [];
    final digits = query.replaceAll(RegExp(r'\D'), '');
    return [
      for (final pet in pets)
        if (_hit(pet, ownerById(pet.ownerId), query, digits)) pet,
    ];
  }

  bool _hit(Pet pet, Owner? owner, String query, String digits) {
    final phone = owner?.phone ?? '';
    final phoneDigits = phone.replaceAll(RegExp(r'\D'), '');
    if (pet.name.toLowerCase().contains(query)) return true;
    if ((owner?.name ?? '').toLowerCase().contains(query)) return true;
    if (phone.toLowerCase().contains(query)) return true;
    return digits.isNotEmpty && phoneDigits.contains(digits);
  }

  String _draftLine(AppLocalizations l10n, Consultation consultation) {
    final when = consultation.openedAt == null
        ? ''
        : '${clinicDate(consultation.openedAt!)} · ';
    final reason = consultation.subjective.trim().isEmpty
        ? l10n.noReason
        : consultation.subjective.trim();
    return '$when${consultationStatusLabel(l10n, consultation.status)} · $reason';
  }
}

class _DeskHeader extends StatelessWidget {
  const _DeskHeader({required this.greeting, required this.detail});

  final String greeting;
  final String detail;

  @override
  Widget build(BuildContext context) {
    return Card(
      clipBehavior: Clip.antiAlias,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ColoredBox(
            color: ClinicalTheme.paper,
            child: Image.asset(
              ClinicArt.home,
              width: double.infinity,
              fit: BoxFit.fitWidth,
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(ClinicalTheme.space4),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  greeting,
                  style: Theme.of(context).textTheme.headlineSmall,
                ),
                const SizedBox(height: ClinicalTheme.space1),
                Text(detail, style: Theme.of(context).textTheme.bodyMedium),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _CareToday extends StatelessWidget {
  const _CareToday({required this.rows, required this.petName});

  final List<CareDue> rows;
  final Pet? Function(String id) petName;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    if (rows.isEmpty) return Text(l10n.careSoonEmpty);
    return Column(
      children: [
        for (final row in rows.take(4))
          ListTile(
            contentPadding: EdgeInsets.zero,
            title: Text(petName(row.petId)?.name ?? l10n.notFound),
            subtitle: Text(
              '${row.urgency == CareUrgency.overdue ? l10n.careOverdue : l10n.careSoon} · ${row.productName}',
            ),
            onTap: () => context.push('/pets/${row.petId}'),
          ),
      ],
    );
  }
}

class _DeskLink extends StatelessWidget {
  const _DeskLink({
    super.key,
    required this.asset,
    required this.title,
    required this.onPressed,
  });

  final String asset;
  final String title;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: ClinicalTheme.space2),
      child: Card(
        child: ListTile(
          leading: ClipRRect(
            borderRadius: BorderRadius.circular(ClinicalTheme.radius),
            child: ColoredBox(
              color: ClinicalTheme.paper,
              child: Image.asset(
                asset,
                width: 56,
                height: 56,
                fit: BoxFit.contain,
              ),
            ),
          ),
          title: Text(title),
          trailing: const Icon(Icons.chevron_right),
          onTap: onPressed,
        ),
      ),
    );
  }
}

class _PetMatch extends StatelessWidget {
  const _PetMatch({required this.pet, required this.owner});

  final Pet pet;
  final Owner? owner;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return Card(
      child: ListTile(
        title: Text(pet.name),
        subtitle: Text(
          '${speciesLabel(l10n, pet.species)} · ${owner?.name ?? ''} · ${owner?.phone ?? ''}',
        ),
        trailing: pet.allergies.isEmpty
            ? null
            : Text(
                l10n.allergyFlag,
                style: const TextStyle(
                  color: ClinicalTheme.alert,
                  fontWeight: FontWeight.w800,
                ),
              ),
        onTap: () => context.push('/pets/${pet.id}'),
      ),
    );
  }
}
