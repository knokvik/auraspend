import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class SettingsPage extends StatelessWidget {
  const SettingsPage({super.key});

  static const _bg = Color(0xFF0E1512);
  static const _card = Color(0xFF161C19);
  static const _primary = Color(0xFF18F195);
  static const _muted = Color(0xFF8A9C95);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _bg,
      appBar: AppBar(
        backgroundColor: _bg,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          'Settings',
          style: TextStyle(
            fontWeight: FontWeight.w800,
            color: Color.fromARGB(255, 226, 223, 223)
          ),
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const Text(
            'Account',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w800,
              color: Color.fromARGB(255, 226, 223, 223)
            ),
          ),
          const SizedBox(height: 12),
          _settingsTile(
            icon: Icons.person,
            title: 'Profile',
            subtitle: 'Edit your personal information',
            onTap: () {},
          ),
          _settingsTile(
            icon: Icons.notifications,
            title: 'Notifications',
            subtitle: 'Manage notification preferences',
            onTap: () {},
          ),
          const SizedBox(height: 24),
          const Text(
            'Preferences',
            style: TextStyle(
              color: Color.fromARGB(255, 226, 223, 223),
              fontSize: 18,
              fontWeight: FontWeight.w800,
            ),
          ),
          const SizedBox(height: 12),
          _settingsTile(
            icon: Icons.category,
            title: 'Categories',
            subtitle: 'Manage expense categories',
            onTap: () {},
          ),
          _settingsTile(
            icon: Icons.account_balance_wallet,
            title: 'Budget',
            subtitle: 'Set monthly budget limits',
            onTap: () {},
          ),
          _settingsTile(
            icon: Icons.currency_rupee,
            title: 'Currency',
            subtitle: 'Change currency settings',
            onTap: () {},
          ),
          const SizedBox(height: 24),
          const Text(
            'Data & Privacy',
            style: TextStyle(
              color: Color.fromARGB(255, 226, 223, 223),
              fontSize: 18,
              fontWeight: FontWeight.w800,
            ),
          ),
          const SizedBox(height: 12),
          _settingsTile(
            icon: Icons.cloud_upload,
            title: 'Backup',
            subtitle: 'Backup and restore your data',
            onTap: () {},
          ),
          _settingsTile(
            icon: Icons.delete_forever,
            title: 'Clear Data',
            subtitle: 'Delete all local data',
            onTap: () {},
          ),
          _settingsTile(
            icon: Icons.lock,
            title: 'Privacy',
            subtitle: 'View privacy policy',
            onTap: () {},
          ),
          const SizedBox(height: 24),
          const Text(
            'About',
            style: TextStyle(
              color: Color.fromARGB(255, 226, 223, 223),
              fontSize: 18,
              fontWeight: FontWeight.w800,
            ),
          ),
          const SizedBox(height: 12),
          _settingsTile(
            icon: Icons.info,
            title: 'App Version',
            subtitle: '1.0.0',
            onTap: () {},
          ),
          _settingsTile(
            icon: Icons.restart_alt,
            title: 'Reset Onboarding',
            subtitle: 'See welcome screens again',
            onTap: () async {
              final prefs = await SharedPreferences.getInstance();
              await prefs.setBool('onboardingSeen', false);
              if (context.mounted) {
                Navigator.pushNamedAndRemoveUntil(
                  context,
                  '/welcome',
                  (route) => false,
                );
              }
            },
          ),
          const SizedBox(height: 32),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Text(
              'AutoVibe - Automated Expense Tracker\nVersion 1.0.0',
              textAlign: TextAlign.center,
              style: TextStyle(
                color: _muted,
                fontSize: 12,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _settingsTile({
    required IconData icon,
    required String title,
    required String subtitle,
    required VoidCallback onTap,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      child: Material(
        color: _card,
        borderRadius: BorderRadius.circular(16),
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(16),
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Row(
              children: [
                Container(
                  height: 48,
                  width: 48,
                  decoration: BoxDecoration(
                    color: _primary.withOpacity(0.2),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Icon(icon, color: _primary),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        title,
                        style: const TextStyle(
                          fontWeight: FontWeight.w700,
                          fontSize: 16,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        subtitle,
                        style: const TextStyle(
                          color: _muted,
                          fontSize: 14,
                        ),
                      ),
                    ],
                  ),
                ),
                const Icon(
                  Icons.chevron_right,
                  color: _muted,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
