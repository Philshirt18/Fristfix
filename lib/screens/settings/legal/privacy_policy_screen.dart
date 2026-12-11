import 'package:flutter/material.dart';
import '../../../theme/app_colors.dart';
import '../../../l10n/l10n_extensions.dart';

class PrivacyPolicyScreen extends StatelessWidget {
  final VoidCallback onBack;

  const PrivacyPolicyScreen({super.key, required this.onBack});

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(icon: const Icon(Icons.arrow_back), onPressed: onBack),
        title: Text(l10n.privacyTitle),
      ),
      body: ListView(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
        children: [
          Text(l10n.privacyHeadline,
            style: TextStyle(fontSize: 22, fontWeight: FontWeight.w800, color: AppColors.textOf(context), height: 1.3)),
          const SizedBox(height: 8),
          Text(l10n.privacyLastUpdated, style: TextStyle(fontSize: 13, color: AppColors.mutedOf(context))),
          const SizedBox(height: 16),
          _body(context, l10n.privacyIntro),
          _s(context, l10n.privacyS1Title, l10n.privacyS1Body),
          _s(context, l10n.privacyS2Title, l10n.privacyS2Body),
          _s(context, l10n.privacyS3Title, ''),
          _s(context, l10n.privacyS31Title, l10n.privacyS31Body),
          _s(context, l10n.privacyS32Title, l10n.privacyS32Body),
          _s(context, l10n.privacyS33Title, l10n.privacyS33Body),
          _s(context, l10n.privacyS34Title, l10n.privacyS34Body),
          _s(context, l10n.privacyS4Title, l10n.privacyS4Body),
          _s(context, l10n.privacyS5Title, l10n.privacyS5Body),
          _s(context, l10n.privacyS51Title, l10n.privacyS51Body),
          _s(context, l10n.privacyS52Title, l10n.privacyS52Body),
          _s(context, l10n.privacyS53Title, l10n.privacyS53Body),
          _s(context, l10n.privacyS54Title, l10n.privacyS54Body),
          _s(context, l10n.privacyS6Title, ''),
          _s(context, l10n.privacyS61Title, l10n.privacyS61Body),
          _s(context, l10n.privacyS62Title, l10n.privacyS62Body),
          _s(context, l10n.privacyS7Title, l10n.privacyS7Body),
          _s(context, l10n.privacyS8Title, l10n.privacyS8Body),
          _s(context, l10n.privacyS9Title, l10n.privacyS9Body),
          _s(context, l10n.privacyS10Title, l10n.privacyS10Body),
          _s(context, l10n.privacyS11Title, l10n.privacyS11Body),
          _s(context, l10n.privacyS12Title, l10n.privacyS12Body),
          _s(context, l10n.privacyS13Title, l10n.privacyS13Body),
          _s(context, l10n.privacyS14Title, l10n.privacyS14Body),
          _s(context, l10n.privacyS15Title, l10n.privacyS15Body),
          _s(context, l10n.privacyS16Title, l10n.privacyS16Body),
          _s(context, l10n.privacyS17Title, l10n.privacyS17Body),
          _s(context, l10n.privacyS18Title, l10n.privacyS18Body),
          _s(context, l10n.privacyS19Title, l10n.privacyS19Body),
          _s(context, l10n.privacyS20Title, l10n.privacyS20Body),
          _s(context, l10n.privacyS21Title, l10n.privacyS21Body),
          const SizedBox(height: 40),
        ],
      ),
    );
  }

  Widget _body(BuildContext context, String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 20),
      child: Text(text, style: TextStyle(fontSize: 14, color: AppColors.textOf(context), height: 1.6)),
    );
  }

  Widget _s(BuildContext context, String title, String body) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title, style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700, color: AppColors.textOf(context))),
          if (body.isNotEmpty) ...[
            const SizedBox(height: 8),
            Text(body, style: TextStyle(fontSize: 14, color: AppColors.textOf(context), height: 1.6)),
          ],
        ],
      ),
    );
  }
}
