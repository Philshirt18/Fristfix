import 'package:flutter/material.dart';
import '../theme/app_colors.dart';
import '../l10n/l10n_extensions.dart';
import 'app_card.dart';

class SignupPromptCard extends StatelessWidget {
  final VoidCallback onSignup;
  final VoidCallback onDismiss;

  const SignupPromptCard({
    super.key,
    required this.onSignup,
    required this.onDismiss,
  });

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return AppCard(
      borderColor: AppColors.primaryOf(context).withValues(alpha: 0.3),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                  color: AppColors.primaryLightOf(context),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Icon(Icons.cloud_outlined, size: 20, color: AppColors.primaryOf(context)),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Text(
                  l10n.signupPromptTitle,
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w700,
                    color: AppColors.textOf(context),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Text(
            l10n.signupPromptBody(3),
            style: TextStyle(fontSize: 14, color: AppColors.mutedOf(context), height: 1.5),
          ),
          const SizedBox(height: 16),
          SizedBox(
            width: double.infinity,
            height: 48,
            child: ElevatedButton(onPressed: onSignup, child: Text(l10n.signupPromptButton)),
          ),
          const SizedBox(height: 8),
          SizedBox(
            width: double.infinity,
            child: TextButton(
              onPressed: onDismiss,
              child: Text(l10n.commonLater, style: TextStyle(color: AppColors.mutedOf(context))),
            ),
          ),
          const SizedBox(height: 4),
          Text(
            l10n.signupPromptLocalHint,
            style: TextStyle(fontSize: 12, color: AppColors.mutedOf(context), height: 1.4),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}
