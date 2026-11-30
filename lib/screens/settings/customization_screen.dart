import 'package:flutter/material.dart';
import 'package:crizavoise/common/app_config.dart';
import 'package:crizavoise/l10n/app_localizations.dart';
import 'package:crizavoise/theme/tokens.dart';
import 'package:crizavoise/utils/contact_links.dart';

/// "Custom work" at the bottom of the Add-ons screen (it was its own Settings
/// tab until 2026-11-30): small cards for work Criza Labs does on request
/// (own PDF template, custom fields, white label, industry build), each with a
/// Request button that opens an email. [highlightIndex] marks the card a
/// Settings link pointed to.
class CustomWorkSection extends StatelessWidget {
  final int? highlightIndex;
  const CustomWorkSection({super.key, this.highlightIndex});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final primary = theme.primaryColor;
    final options = [
      (Icons.picture_as_pdf_rounded, l10n.customizationPdfTemplateTitle,
          l10n.customizationPdfTemplateDescription),
      (Icons.tune_rounded, l10n.customizationCustomFieldsTitle,
          l10n.customizationCustomFieldsDescription),
      (Icons.branding_watermark_rounded, l10n.customizationWhiteLabelTitle,
          l10n.customizationWhiteLabelDescription),
      (Icons.category_rounded, l10n.customizationIndustryBuildTitle,
          l10n.customizationIndustryBuildDescription),
      // Larger setups, made to order (owner, 2026-11-30).
      (Icons.language_rounded, l10n.customWorkOnlineTitle,
          l10n.customWorkOnlineDescription),
      (Icons.cloud_sync_rounded, l10n.customWorkCloudTitle,
          l10n.customWorkCloudDescription),
      (Icons.devices_rounded, l10n.customWorkMultiPcTitle,
          l10n.customWorkMultiPcDescription),
      (Icons.move_down_rounded, l10n.customWorkMigrationTitle,
          l10n.customWorkMigrationDescription),
    ];

    Future<void> request(String topic) async {
      final opened =
          await openContact(ContactChannel.business, topic: topic);
      if (!opened && context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(
            content: Text(
                l10n.contactMailUnavailableMessage(AppConfig.businessEmail))));
      }
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(l10n.customizationHeadline, style: theme.textTheme.titleSmall),
        const SizedBox(height: 2),
        Text(l10n.customizationSubtitle,
            style: theme.textTheme.bodySmall
                ?.copyWith(color: scheme.onSurfaceVariant)),
        const SizedBox(height: CvSpace.sm),
        LayoutBuilder(builder: (context, c) {
          final cols = (c.maxWidth / 260).floor().clamp(1, 4);
          final w = (c.maxWidth - (cols - 1) * CvSpace.sm) / cols;
          return Wrap(
            spacing: CvSpace.sm,
            runSpacing: CvSpace.sm,
            children: [
              for (var i = 0; i < options.length; i++)
                SizedBox(
                  width: w,
                  child: _CustomCard(
                    icon: options[i].$1,
                    title: options[i].$2,
                    description: options[i].$3,
                    highlighted: highlightIndex == i,
                    primary: primary,
                    onRequest: () => request(options[i].$2),
                    requestLabel: l10n.customizationRequestButton,
                  ),
                ),
            ],
          );
        }),
      ],
    );
  }
}

class _CustomCard extends StatelessWidget {
  final IconData icon;
  final String title, description, requestLabel;
  final bool highlighted;
  final Color primary;
  final VoidCallback onRequest;

  const _CustomCard({
    required this.icon,
    required this.title,
    required this.description,
    required this.highlighted,
    required this.primary,
    required this.onRequest,
    required this.requestLabel,
  });

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Container(
      padding: const EdgeInsets.fromLTRB(12, 10, 6, 6),
      decoration: BoxDecoration(
        color: highlighted
            ? primary.withValues(alpha: 0.05)
            : scheme.surfaceContainer,
        borderRadius: BorderRadius.circular(CvRadius.md),
        border: Border.all(
            color: highlighted ? primary : scheme.outlineVariant,
            width: highlighted ? 1.5 : 1),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(children: [
            Icon(icon, size: 18, color: primary),
            const SizedBox(width: 8),
            Expanded(
              child: Text(title,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(fontWeight: FontWeight.w600)),
            ),
          ]),
          const SizedBox(height: 4),
          Padding(
            padding: const EdgeInsets.only(right: 6),
            child: Text(description,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                    fontSize: 12, color: scheme.onSurfaceVariant, height: 1.35)),
          ),
          Align(
            alignment: Alignment.centerRight,
            child: TextButton(
              onPressed: onRequest,
              style: TextButton.styleFrom(
                  visualDensity: VisualDensity.compact,
                  padding: const EdgeInsets.symmetric(horizontal: 8)),
              child: Text(requestLabel),
            ),
          ),
        ],
      ),
    );
  }
}
