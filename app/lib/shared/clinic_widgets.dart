import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../core/providers.dart';
import '../core/theme/clinical_theme.dart';
import '../features/clinic/domain/clinic.dart';
import '../features/owners_pets/domain/records.dart';
import '../l10n/gen/app_localizations.dart';

extension L10nContext on BuildContext {
  AppLocalizations get l10n => AppLocalizations.of(this);
}

class ClinicShell extends ConsumerWidget {
  const ClinicShell({super.key, required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final cloud = ref.watch(clinicRepositoryProvider).usesClinicCloud;
    return Column(
      children: [
        cloud ? const CloudBanner() : const DemoBanner(),
        Expanded(child: child),
      ],
    );
  }
}

class CloudBanner extends StatelessWidget {
  const CloudBanner({super.key});

  @override
  Widget build(BuildContext context) {
    return Material(
      color: ClinicalTheme.accentSoft,
      child: SafeArea(
        bottom: false,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
          child: SizedBox(
            width: double.infinity,
            child: Text(
              context.l10n.cloudBanner,
              key: const Key('cloud-banner'),
              style: const TextStyle(fontWeight: FontWeight.w700),
            ),
          ),
        ),
      ),
    );
  }
}

class DemoBanner extends StatelessWidget {
  const DemoBanner({super.key});

  @override
  Widget build(BuildContext context) {
    return Material(
      color: ClinicalTheme.warningSoft,
      child: SafeArea(
        bottom: false,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
          child: SizedBox(
            width: double.infinity,
            child: Text(
              context.l10n.demoBanner,
              key: const Key('demo-banner'),
              style: const TextStyle(
                color: ClinicalTheme.warning,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class AllergyPanel extends StatelessWidget {
  const AllergyPanel({super.key, required this.pet});

  final Pet pet;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final alerts = visibleAlerts(pet);
    final tone = alerts.isEmpty
        ? ClinicalTheme.accentSoft
        : ClinicalTheme.alertSoft;
    final ink = alerts.isEmpty ? ClinicalTheme.ink : ClinicalTheme.alert;
    return Material(
      color: tone,
      borderRadius: BorderRadius.circular(ClinicalTheme.radius),
      child: Padding(
        key: const Key('allergy-header'),
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              l10n.allergyHeader,
              style: TextStyle(color: ink, fontWeight: FontWeight.w800),
            ),
            const SizedBox(height: 4),
            if (alerts.isEmpty) Text(l10n.noAlerts),
            for (final alert in alerts)
              Text(
                alert.kind == AlertKind.allergy
                    ? l10n.allergyLine(alert.label)
                    : l10n.chronicLine(alert.label),
              ),
          ],
        ),
      ),
    );
  }
}

class NoticeText extends StatelessWidget {
  const NoticeText({super.key, required this.text, this.isError = false});

  final String? text;
  final bool isError;

  @override
  Widget build(BuildContext context) {
    if (text == null || text!.isEmpty) return const SizedBox.shrink();
    return Padding(
      padding: const EdgeInsets.only(top: 8),
      child: Text(
        text!,
        key: const Key('notice'),
        style: TextStyle(
          color: isError ? ClinicalTheme.alert : ClinicalTheme.ink,
          fontWeight: FontWeight.w700,
        ),
      ),
    );
  }
}

class VeterinarianPicker extends StatelessWidget {
  const VeterinarianPicker({
    super.key,
    required this.accounts,
    required this.selectedId,
    required this.label,
    required this.onChanged,
  });

  final List<StaffAccount> accounts;
  final String? selectedId;
  final String label;
  final ValueChanged<String?> onChanged;

  @override
  Widget build(BuildContext context) {
    final selected = accounts.any((account) => account.id == selectedId)
        ? selectedId
        : null;
    return DropdownButton<String>(
      isExpanded: true,
      value: selected,
      hint: Text(label),
      items: [
        for (final account in accounts)
          DropdownMenuItem(value: account.id, child: Text(account.displayName)),
      ],
      onChanged: onChanged,
    );
  }
}

class PrimaryAction extends StatelessWidget {
  const PrimaryAction({
    super.key,
    required this.label,
    required this.onPressed,
  });

  final String label;
  final VoidCallback? onPressed;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: 52,
      child: FilledButton(onPressed: onPressed, child: Text(label)),
    );
  }
}

class SecondaryAction extends StatelessWidget {
  const SecondaryAction({
    super.key,
    required this.label,
    required this.onPressed,
  });

  final String label;
  final VoidCallback? onPressed;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: 52,
      child: OutlinedButton(onPressed: onPressed, child: Text(label)),
    );
  }
}

class PageSection extends StatelessWidget {
  const PageSection({
    super.key,
    required this.title,
    required this.child,
    this.trailing,
  });

  final String title;
  final Widget child;
  final Widget? trailing;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: Text(
                    title,
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                ),
                ?trailing,
              ],
            ),
            const SizedBox(height: 12),
            child,
          ],
        ),
      ),
    );
  }
}

class InfoLine extends StatelessWidget {
  const InfoLine({super.key, required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 150,
            child: Text(label, style: Theme.of(context).textTheme.bodyMedium),
          ),
          Expanded(
            child: Text(
              value,
              style: const TextStyle(fontWeight: FontWeight.w700),
            ),
          ),
        ],
      ),
    );
  }
}

class PageBody extends StatelessWidget {
  const PageBody({super.key, required this.children});

  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.topCenter,
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 920),
        child: ListView(padding: const EdgeInsets.all(16), children: children),
      ),
    );
  }
}

class PageHero extends StatelessWidget {
  const PageHero({
    super.key,
    required this.asset,
    required this.title,
    this.subtitle,
  });

  final String asset;
  final String title;
  final String? subtitle;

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
              asset,
              width: double.infinity,
              fit: BoxFit.fitWidth,
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: Theme.of(context).textTheme.headlineSmall),
                if (subtitle != null) ...[
                  const SizedBox(height: 6),
                  Text(subtitle!),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class IllustratedPageCard extends StatelessWidget {
  const IllustratedPageCard({
    super.key,
    required this.asset,
    required this.title,
    required this.blurb,
    required this.onPressed,
  });

  final String asset;
  final String title;
  final String blurb;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: ClinicalTheme.surface,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(ClinicalTheme.radius),
        side: const BorderSide(color: ClinicalTheme.line),
      ),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onPressed,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ColoredBox(
              color: ClinicalTheme.paper,
              child: Image.asset(
                asset,
                width: double.infinity,
                fit: BoxFit.fitWidth,
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(14, 12, 14, 14),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: const TextStyle(fontWeight: FontWeight.w800),
                  ),
                  const SizedBox(height: 4),
                  Text(blurb),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class HomeTile extends StatelessWidget {
  const HomeTile({
    super.key,
    required this.icon,
    required this.label,
    required this.onPressed,
    this.emphasized = false,
  });

  final IconData icon;
  final String label;
  final VoidCallback onPressed;
  final bool emphasized;

  @override
  Widget build(BuildContext context) {
    final fill = emphasized ? ClinicalTheme.accent : ClinicalTheme.surface;
    final ink = emphasized ? ClinicalTheme.surface : ClinicalTheme.ink;
    return SizedBox(
      width: 176,
      height: 128,
      child: Material(
        color: fill,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(ClinicalTheme.radius),
          side: BorderSide(
            color: emphasized ? ClinicalTheme.accent : ClinicalTheme.line,
          ),
        ),
        child: InkWell(
          onTap: onPressed,
          borderRadius: BorderRadius.circular(ClinicalTheme.radius),
          child: Padding(
            padding: const EdgeInsets.all(14),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Icon(
                  icon,
                  color: emphasized
                      ? ClinicalTheme.surface
                      : ClinicalTheme.accent,
                ),
                const Spacer(),
                Text(
                  label,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(color: ink, fontWeight: FontWeight.w700),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
