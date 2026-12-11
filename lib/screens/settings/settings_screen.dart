import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../theme/app_colors.dart';
import '../../providers/app_state_provider.dart';
import '../../providers/deadline_provider.dart';
import '../../providers/theme_provider.dart';
import '../../providers/locale_provider.dart';
import '../../services/auth_service.dart';
import '../../widgets/app_card.dart';
import '../../l10n/l10n_extensions.dart';
import 'package:url_launcher/url_launcher.dart';

class SettingsScreen extends StatefulWidget {
  final VoidCallback onBack;
  final VoidCallback onOpenSignup;
  final VoidCallback onOpenLegal;

  const SettingsScreen({
    super.key,
    required this.onBack,
    required this.onOpenSignup,
    required this.onOpenLegal,
  });

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  bool _pushEnabled = true;
  bool _defaultReminders = true;

  @override
  Widget build(BuildContext context) {
    final appState = context.watch<AppStateProvider>();
    final themeProvider = context.watch<ThemeProvider>();
    final localeProvider = context.watch<LocaleProvider>();
    final l10n = context.l10n;

    return Scaffold(
      appBar: AppBar(
        leading: IconButton(icon: const Icon(Icons.arrow_back), onPressed: widget.onBack),
        title: Text(l10n.settingsTitle),
      ),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          // --- Darstellung ---
          _sectionHeader(context, l10n.settingsSectionAppearance),
          const SizedBox(height: 12),
          AppCard(
            onTap: () => _showThemePicker(context, themeProvider),
            child: Row(
              children: [
                Icon(Icons.palette_outlined, color: AppColors.mutedOf(context)),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(l10n.settingsAppearanceLabel, style: TextStyle(fontSize: 15, fontWeight: FontWeight.w500, color: AppColors.textOf(context))),
                      const SizedBox(height: 2),
                      Text(themeProvider.themeModeLabel(l10n), style: TextStyle(fontSize: 13, color: AppColors.mutedOf(context))),
                    ],
                  ),
                ),
                Icon(Icons.chevron_right, size: 20, color: AppColors.mutedOf(context)),
              ],
            ),
          ),

          const SizedBox(height: 24),

          // --- Sprache ---
          _sectionHeader(context, l10n.settingsSectionLanguage),
          const SizedBox(height: 12),
          AppCard(
            onTap: () => _showLanguagePicker(context, localeProvider),
            child: Row(
              children: [
                Icon(Icons.language_outlined, color: AppColors.mutedOf(context)),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(l10n.settingsLanguageLabel, style: TextStyle(fontSize: 15, fontWeight: FontWeight.w500, color: AppColors.textOf(context))),
                      const SizedBox(height: 2),
                      Text(localeProvider.languageLabel(l10n), style: TextStyle(fontSize: 13, color: AppColors.mutedOf(context))),
                    ],
                  ),
                ),
                Icon(Icons.chevron_right, size: 20, color: AppColors.mutedOf(context)),
              ],
            ),
          ),

          const SizedBox(height: 24),

          // --- Benachrichtigungen ---
          _sectionHeader(context, l10n.settingsSectionNotifications),
          const SizedBox(height: 12),
          AppCard(
            child: Row(
              children: [
                Icon(Icons.notifications_outlined, color: AppColors.mutedOf(context)),
                const SizedBox(width: 16),
                Expanded(child: Text(l10n.settingsPushNotifications, style: TextStyle(fontSize: 15, fontWeight: FontWeight.w500, color: AppColors.textOf(context)))),
                Switch.adaptive(value: _pushEnabled, onChanged: (v) => setState(() => _pushEnabled = v), activeTrackColor: AppColors.primaryOf(context)),
              ],
            ),
          ),
          const SizedBox(height: 12),
          AppCard(
            child: Row(
              children: [
                Icon(Icons.alarm_outlined, color: AppColors.mutedOf(context)),
                const SizedBox(width: 16),
                Expanded(child: Text(l10n.settingsDefaultReminders, style: TextStyle(fontSize: 15, fontWeight: FontWeight.w500, color: AppColors.textOf(context)))),
                Switch.adaptive(value: _defaultReminders, onChanged: (v) => setState(() => _defaultReminders = v), activeTrackColor: AppColors.primaryOf(context)),
              ],
            ),
          ),

          const SizedBox(height: 24),

          // --- Konto & Backup ---
          _sectionHeader(context, l10n.settingsSectionAccount),
          const SizedBox(height: 12),
          if (!appState.isLoggedIn) ...[
            _item(context, Icons.cloud_outlined, l10n.settingsBackupEnable, subtitle: l10n.settingsBackupEnableSubtitle, onTap: widget.onOpenSignup),
          ] else ...[
            _item(context, Icons.cloud_done_outlined, l10n.settingsBackupActive, subtitle: l10n.settingsBackupActiveSubtitle, onTap: () {}),
            _item(context, Icons.logout, l10n.settingsSignOut, onTap: () => _showSignOutDialog(context, appState)),
            _item(context, Icons.delete_forever_outlined, l10n.settingsDeleteAccount, onTap: () => _showDeleteAccountDialog(context), isDestructive: true),
          ],
          _trustHint(context, appState.isLoggedIn
            ? l10n.settingsTrustHintLoggedIn
            : l10n.settingsTrustHintLoggedOut,
            icon: appState.isLoggedIn ? Icons.cloud_done_outlined : Icons.info_outline,
          ),

          const SizedBox(height: 24),

          // --- Rechtliches (single entry) ---
          _sectionHeader(context, l10n.settingsSectionLegal),
          const SizedBox(height: 12),
          _item(context, Icons.shield_outlined, l10n.settingsLegal,
            subtitle: l10n.settingsLegalSubtitle,
            onTap: widget.onOpenLegal),

          const SizedBox(height: 24),

          // --- Hilfe & Kontakt ---
          _sectionHeader(context, l10n.settingsSectionHelp),
          const SizedBox(height: 12),
          _item(context, Icons.mail_outline, l10n.settingsContact, onTap: () => _openEmail(context, l10n.settingsContactEmailSubject)),
          _item(context, Icons.chat_bubble_outline, l10n.settingsFeedback, onTap: () => _openEmail(context, l10n.settingsFeedbackEmailSubject)),
          _item(context, Icons.delete_outline, l10n.settingsDeleteData, onTap: () => _showDeleteDataDialog(context), isDestructive: true),

          const SizedBox(height: 32),
          Center(child: Text(l10n.settingsVersion, style: TextStyle(fontSize: 13, color: AppColors.mutedOf(context).withValues(alpha: 0.6)))),
          const SizedBox(height: 40),
        ],
      ),
    );
  }

  // --- Helpers ---

  Widget _sectionHeader(BuildContext context, String title) =>
    Text(title, style: TextStyle(fontSize: 13, fontWeight: FontWeight.w600, color: AppColors.mutedOf(context), letterSpacing: 0.5));

  Widget _item(BuildContext context, IconData icon, String label, {String? subtitle, required VoidCallback onTap, bool isDestructive = false}) {
    final color = isDestructive ? AppColors.criticalOf(context) : AppColors.mutedOf(context);
    final textColor = isDestructive ? AppColors.criticalOf(context) : AppColors.textOf(context);
    return Padding(
      padding: const EdgeInsets.only(bottom: 4),
      child: ListTile(
        leading: Icon(icon, color: color),
        title: Text(label, style: TextStyle(fontSize: 15, fontWeight: FontWeight.w500, color: textColor)),
        subtitle: subtitle != null ? Text(subtitle, style: TextStyle(fontSize: 12, color: AppColors.mutedOf(context))) : null,
        trailing: Icon(Icons.chevron_right, size: 20, color: AppColors.mutedOf(context)),
        onTap: onTap,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
      ),
    );
  }

  Widget _trustHint(BuildContext context, String text, {required IconData icon}) {
    return Container(
      margin: const EdgeInsets.only(top: 8),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: AppColors.primaryLightOf(context),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, size: 18, color: AppColors.primaryOf(context)),
          const SizedBox(width: 10),
          Expanded(child: Text(text, style: TextStyle(fontSize: 13, color: AppColors.primaryOf(context), height: 1.4))),
        ],
      ),
    );
  }

  void _showThemePicker(BuildContext context, ThemeProvider themeProvider) {
    final l10n = context.l10n;
    showModalBottomSheet(
      context: context,
      backgroundColor: AppColors.cardOf(context),
      shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(20))),
      builder: (ctx) => SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(l10n.settingsAppearanceLabel, style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700, color: AppColors.textOf(context))),
              const SizedBox(height: 20),
              _themeOption(ctx, themeProvider, ThemeMode.system, l10n.settingsThemeSystem, Icons.settings_suggest_outlined),
              _themeOption(ctx, themeProvider, ThemeMode.light, l10n.settingsThemeLight, Icons.light_mode_outlined),
              _themeOption(ctx, themeProvider, ThemeMode.dark, l10n.settingsThemeDark, Icons.dark_mode_outlined),
              const SizedBox(height: 8),
            ],
          ),
        ),
      ),
    );
  }

  Widget _themeOption(BuildContext context, ThemeProvider tp, ThemeMode mode, String label, IconData icon) {
    final isSelected = tp.themeMode == mode;
    return ListTile(
      leading: Icon(icon, color: isSelected ? AppColors.primaryOf(context) : AppColors.mutedOf(context)),
      title: Text(label, style: TextStyle(
        fontSize: 15, fontWeight: isSelected ? FontWeight.w600 : FontWeight.w400,
        color: isSelected ? AppColors.primaryOf(context) : AppColors.textOf(context),
      )),
      trailing: isSelected ? Icon(Icons.check, color: AppColors.primaryOf(context)) : null,
      onTap: () { tp.setThemeMode(mode); Navigator.of(context).pop(); },
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
    );
  }

  void _showLanguagePicker(BuildContext context, LocaleProvider localeProvider) {
    final l10n = context.l10n;
    showModalBottomSheet(
      context: context,
      backgroundColor: AppColors.cardOf(context),
      shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(20))),
      builder: (ctx) => SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(l10n.settingsLanguageLabel, style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700, color: AppColors.textOf(context))),
              const SizedBox(height: 20),
              _languageOption(ctx, localeProvider, null, l10n.settingsLanguageSystem, Icons.settings_suggest_outlined),
              _languageOption(ctx, localeProvider, const Locale('de'), l10n.settingsLanguageDe, Icons.language_outlined),
              _languageOption(ctx, localeProvider, const Locale('en'), l10n.settingsLanguageEn, Icons.language_outlined),
              _languageOption(ctx, localeProvider, const Locale('es'), l10n.settingsLanguageEs, Icons.language_outlined),
              const SizedBox(height: 8),
            ],
          ),
        ),
      ),
    );
  }

  Widget _languageOption(BuildContext context, LocaleProvider lp, Locale? locale, String label, IconData icon) {
    final isSelected = lp.locale?.languageCode == locale?.languageCode;
    return ListTile(
      leading: Icon(icon, color: isSelected ? AppColors.primaryOf(context) : AppColors.mutedOf(context)),
      title: Text(label, style: TextStyle(
        fontSize: 15, fontWeight: isSelected ? FontWeight.w600 : FontWeight.w400,
        color: isSelected ? AppColors.primaryOf(context) : AppColors.textOf(context),
      )),
      trailing: isSelected ? Icon(Icons.check, color: AppColors.primaryOf(context)) : null,
      onTap: () { lp.setLocale(locale); Navigator.of(context).pop(); },
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
    );
  }

  void _openEmail(BuildContext context, String subject) async {
    final l10n = context.l10n;
    final uri = Uri(
      scheme: 'mailto',
      path: 'appfactorymalaga@gmail.com',
      queryParameters: {'subject': subject},
    );
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri);
    } else if (context.mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(l10n.settingsEmailFallback('appfactorymalaga@gmail.com'))),
      );
    }
  }

  void _showSignOutDialog(BuildContext context, AppStateProvider appState) {
    final l10n = context.l10n;
    showDialog(context: context, builder: (ctx) => AlertDialog(
      title: Text(l10n.settingsSignOutDialogTitle),
      content: Text(l10n.settingsSignOutDialogBody),
      actions: [
        TextButton(onPressed: () => Navigator.of(ctx).pop(), child: Text(l10n.commonCancel)),
        TextButton(onPressed: () async {
          Navigator.of(ctx).pop();
          final authService = context.read<AuthService>();
          await authService.signOut();
          await appState.setLoggedIn(false);
          if (context.mounted) {
            ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(l10n.settingsSignOutSnackbar)));
          }
        }, child: Text(l10n.settingsSignOutConfirm)),
      ],
    ));
  }

  void _showDeleteAccountDialog(BuildContext context) {
    final l10n = context.l10n;
    showDialog(context: context, builder: (ctx) => AlertDialog(
      title: Text(l10n.settingsDeleteAccountDialogTitle),
      content: Text(l10n.settingsDeleteAccountDialogBody),
      actions: [
        TextButton(onPressed: () => Navigator.of(ctx).pop(), child: Text(l10n.commonCancel)),
        TextButton(onPressed: () async {
          Navigator.of(ctx).pop();
          try {
            final authService = context.read<AuthService>();
            await authService.deleteAccount();
            final appState = context.read<AppStateProvider>();
            await appState.setLoggedIn(false);
            if (context.mounted) {
              ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(l10n.settingsDeleteAccountSnackbar)));
            }
          } catch (e) {
            if (context.mounted) {
              ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(l10n.settingsDeleteAccountError)));
            }
          }
        }, child: Text(l10n.settingsDeleteAccount, style: TextStyle(color: AppColors.criticalOf(context)))),
      ],
    ));
  }

  void _showDeleteDataDialog(BuildContext context) {
    final l10n = context.l10n;
    showDialog(context: context, builder: (ctx) => AlertDialog(
      title: Text(l10n.settingsDeleteDataDialogTitle),
      content: Text(l10n.settingsDeleteDataDialogBody),
      actions: [
        TextButton(onPressed: () => Navigator.of(ctx).pop(), child: Text(l10n.commonCancel)),
        TextButton(onPressed: () {
          Navigator.of(ctx).pop();
          context.read<DeadlineProvider>().deleteAllDeadlines();
          ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(l10n.settingsDeleteDataSnackbar)));
        }, child: Text(l10n.commonDelete, style: TextStyle(color: AppColors.criticalOf(context)))),
      ],
    ));
  }
}
