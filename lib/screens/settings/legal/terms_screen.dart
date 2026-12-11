import 'package:flutter/material.dart';
import '../../../theme/app_colors.dart';
import '../../../l10n/l10n_extensions.dart';

class TermsScreen extends StatelessWidget {
  final VoidCallback onBack;

  const TermsScreen({super.key, required this.onBack});

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(icon: const Icon(Icons.arrow_back), onPressed: onBack),
        title: Text(l10n.termsTitle),
      ),
      body: ListView(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
        children: [
          Text(l10n.termsHeadline,
            style: TextStyle(fontSize: 22, fontWeight: FontWeight.w800, color: AppColors.textOf(context), height: 1.3)),
          const SizedBox(height: 8),
          Text(l10n.termsLastUpdated, style: TextStyle(fontSize: 13, color: AppColors.mutedOf(context))),
          const SizedBox(height: 16),
          _section(context, l10n.termsS1Title, l10n.termsS1Body),
          _section(context, l10n.termsS2Title, l10n.termsS2Body),
          _section(context, l10n.termsS3Title, l10n.termsS3Body),
          _section(context, l10n.termsS4Title, l10n.termsS4Body),
          _section(context, l10n.termsS5Title, l10n.termsS5Body),
          _section(context, l10n.termsS6Title, l10n.termsS6Body),
          _section(context, l10n.termsS7Title, l10n.termsS7Body),
          _section(context, l10n.termsS8Title, l10n.termsS8Body),
          _section(context, l10n.termsS9Title, l10n.termsS9Body),
          _section(context, l10n.termsS10Title, l10n.termsS10Body),
          _section(context, l10n.termsS11Title, l10n.termsS11Body),
          _section(context, l10n.termsS12Title, l10n.termsS12Body),
          _section(context, l10n.termsS13Title, l10n.termsS13Body),
          _section(context, l10n.termsS14Title, l10n.termsS14Body),
          _section(context, l10n.termsS15Title, l10n.termsS15Body),
          _section(context, l10n.termsS16Title, l10n.termsS16Body),
          _section(context, l10n.termsS17Title, l10n.termsS17Body),
          _section(context, l10n.termsS18Title, l10n.termsS18Body),
          _section(context, l10n.termsS19Title, l10n.termsS19Body),
          _section(context, l10n.termsS20Title, l10n.termsS20Body),
          _section(context, l10n.termsS21Title, l10n.termsS21Body),
          const SizedBox(height: 40),
        ],
      ),
    );
  }

  Widget _section(BuildContext context, String title, String body) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title, style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700, color: AppColors.textOf(context))),
          const SizedBox(height: 8),
          Text(body, style: TextStyle(fontSize: 14, color: AppColors.textOf(context), height: 1.6)),
        ],
      ),
    );
  }
}
