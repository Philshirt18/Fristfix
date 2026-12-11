import 'package:flutter/material.dart';
import '../../../theme/app_colors.dart';
import '../../../l10n/l10n_extensions.dart';

class LegalOverviewScreen extends StatelessWidget {
  final VoidCallback onBack;
  final VoidCallback onOpenImprint;
  final VoidCallback onOpenPrivacy;
  final VoidCallback onOpenTerms;

  const LegalOverviewScreen({
    super.key,
    required this.onBack,
    required this.onOpenImprint,
    required this.onOpenPrivacy,
    required this.onOpenTerms,
  });

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(icon: const Icon(Icons.arrow_back), onPressed: onBack),
        title: Text(l10n.legalOverviewTitle),
      ),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          Text(
            l10n.legalOverviewIntro,
            style: TextStyle(fontSize: 14, color: AppColors.mutedOf(context), height: 1.5),
          ),
          const SizedBox(height: 8),
          Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: AppColors.dividerOf(context)),
            ),
            child: Text(
              l10n.legalOverviewDisclaimer,
              style: TextStyle(fontSize: 12, color: AppColors.mutedOf(context), height: 1.5),
            ),
          ),
          const SizedBox(height: 20),
          _item(context, Icons.info_outline, l10n.legalOverviewImprint, l10n.legalOverviewImprintSubtitle, onOpenImprint),
          _item(context, Icons.lock_outlined, l10n.legalOverviewPrivacy, l10n.legalOverviewPrivacySubtitle, onOpenPrivacy),
          _item(context, Icons.article_outlined, l10n.legalOverviewTerms, l10n.legalOverviewTermsSubtitle, onOpenTerms),
          _item(context, Icons.source_outlined, l10n.legalOverviewLicenses, l10n.legalOverviewLicensesSubtitle, () {
            showLicensePage(context: context, applicationName: 'FristFix', applicationVersion: '1.0.0');
          }),
          const SizedBox(height: 40),
        ],
      ),
    );
  }

  Widget _item(BuildContext context, IconData icon, String title, String subtitle, VoidCallback onTap) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 4),
      child: ListTile(
        leading: Icon(icon, color: AppColors.mutedOf(context)),
        title: Text(title, style: TextStyle(fontSize: 15, fontWeight: FontWeight.w500, color: AppColors.textOf(context))),
        subtitle: Text(subtitle, style: TextStyle(fontSize: 12, color: AppColors.mutedOf(context))),
        trailing: Icon(Icons.chevron_right, size: 20, color: AppColors.mutedOf(context)),
        onTap: onTap,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
      ),
    );
  }
}
