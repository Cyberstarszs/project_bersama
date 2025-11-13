import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:cafe_cintanya_disini/l10n/app_localizations.dart';

import '../providers/theme_provider.dart';
import '../providers/locale_provider.dart';
import '../widgets/custom_app_bar.dart';

import 'language_screen.dart';
import 'version_screen.dart';
import 'about_screen.dart';
import 'help_screen.dart';

class SettingsScreen extends StatelessWidget {
  static const String routeName = '/settings';

  const SettingsScreen({super.key});

  Widget _menuButton({
    required String label,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12),
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 16),
        margin: const EdgeInsets.only(bottom: 14),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: Colors.grey.shade400, width: 1.2),
          color: Colors.white,
        ),
        child: Text(
          label,
          style: const TextStyle(
            fontFamily: "Poppins",
            fontSize: 16,
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context)!;
    final themeProvider = context.watch<ThemeProvider>();

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: CustomAppBar(titleText: t.settings),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            _menuButton(
              label: "Version",
              onTap: () => Navigator.pushNamed(
                context,
                VersionScreen.routeName,
              ),
            ),
            _menuButton(
              label: "Tema",
              onTap: () {
                themeProvider.toggleTheme(!themeProvider.isDarkMode);
              },
            ),
            _menuButton(
              label: "Keterangan",
              onTap: () => Navigator.pushNamed(
                context,
                AboutScreen.routeName,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
