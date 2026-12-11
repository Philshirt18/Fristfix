import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../../../theme/app_colors.dart';
import '../../../l10n/l10n_extensions.dart';

class ImprintScreen extends StatelessWidget {
  final VoidCallback onBack;

  const ImprintScreen({super.key, required this.onBack});

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(icon: const Icon(Icons.arrow_back), onPressed: onBack),
        title: Text(l10n.imprintTitle),
      ),
      body: ListView(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
        children: [
          Text(l10n.imprintHeadline, style: TextStyle(fontSize: 22, fontWeight: FontWeight.w800, color: AppColors.textOf(context), height: 1.3)),
          const SizedBox(height: 24),

          _section(context, l10n.imprintSection1Title, l10n.imprintAddressBody),
          const SizedBox(height: 8),
          _emailRow(context),

          const SizedBox(height: 24),
          _section(context, l10n.imprintSection2Title, l10n.imprintAddressBody),

          const SizedBox(height: 24),
          _section(context, l10n.imprintSection3Title, l10n.imprintSection3Body),

          const SizedBox(height: 40),
        ],
      ),
    );
  }

  Widget _section(BuildContext context, String title, String body) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(title, style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700, color: AppColors.textOf(context))),
        const SizedBox(height: 8),
        Text(body, style: TextStyle(fontSize: 14, color: AppColors.textOf(context), height: 1.6)),
      ],
    );
  }

  Widget _emailRow(BuildContext context) {
    const email = 'appfactorymalaga@gmail.com';
    return GestureDetector(
      onTap: () {
        Clipboard.setData(const ClipboardData(text: email));
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(context.l10n.imprintEmailCopied)),
        );
      },
      child: Row(
        children: [
          Text('E-Mail: ', style: TextStyle(fontSize: 14, color: AppColors.textOf(context))),
          Text(email, style: TextStyle(fontSize: 14, color: AppColors.primaryOf(context), fontWeight: FontWeight.w500, decoration: TextDecoration.underline)),
        ],
      ),
    );
  }
}
