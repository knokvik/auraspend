import 'package:flutter/material.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  static const _bgDark = Color(0xFF0F241B);
  static const _cardDark = Color(0xFF162F24);
  static const _primary = Color(0xFF13EC80);
  static const _muted = Color(0xFF8FAE9F);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _bgDark,

      // APP BAR
      appBar: AppBar(
        backgroundColor: _bgDark,
        elevation: 0,
        centerTitle: true,
        leading: const Icon(Icons.arrow_back_ios, size: 18),
        title: const Text(
          'Profile',
          style: TextStyle(fontWeight: FontWeight.w700),
        ),
      ),

      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          // ================= PROFILE HEADER =================
          Column(
            children: [
              Container(
                height: 110,
                width: 110,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(color: _primary, width: 3),
                ),
                child: const CircleAvatar(
                  backgroundColor: Color(0xFF5B5F63),
                  child: Icon(Icons.person, size: 64, color: Colors.white),
                ),
              ),
              const SizedBox(height: 16),
              const Text(
                'Alex Johnson',
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.w800,
                ),
              ),
              const SizedBox(height: 4),
              const Text(
                'alex.j@autovibe.app',
                style: TextStyle(color: _muted),
              ),
              const SizedBox(height: 12),
              Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
                decoration: BoxDecoration(
                  color: _primary.withOpacity(0.15),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: const Text(
                  'PREMIUM MEMBER',
                  style: TextStyle(
                    color: _primary,
                    fontWeight: FontWeight.w800,
                    fontSize: 12,
                  ),
                ),
              ),
            ],
          ),

          const SizedBox(height: 32),

          // ================= FINANCIAL HEALTH =================
          _card(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: const [
                    Text(
                      'Financial Health Score',
                      style:
                          TextStyle(fontSize: 16, fontWeight: FontWeight.w700 , color: Color.fromARGB(255, 249, 249, 249)),
                    ),
                    Text(
                      '850',
                      style: TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.w900,
                        color: _primary,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                ClipRRect(
                  borderRadius: BorderRadius.circular(8),
                  child: LinearProgressIndicator(
                    value: 0.85,
                    backgroundColor: Colors.white12,
                    color: _primary,
                    minHeight: 8,
                  ),
                ),
                const SizedBox(height: 8),
                const Text(
                  'Excellent Condition',
                  style: TextStyle(color: _muted),
                ),
              ],
            ),
          ),

          const SizedBox(height: 32),

          // ================= AUTOMATION =================
          const Text(
            'Automation',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.w800),
          ),
          const SizedBox(height: 12),

          _toggleTile(
            icon: Icons.notifications,
            title: 'Notification Listening',
            subtitle: 'Log expenses as they arrive',
          ),
          _toggleTile(
            icon: Icons.auto_awesome,
            title: 'Auto-categorization',
            subtitle: 'AI-powered transaction sorting',
          ),

          const SizedBox(height: 32),

          // ================= GENERAL =================
          const Text(
            'General',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.w800),
          ),
          const SizedBox(height: 12),

          _navTile(
            icon: Icons.account_balance,
            title: 'Connected Accounts',
            trailing: Container(
              padding:
                  const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
              decoration: BoxDecoration(
                color: _primary.withOpacity(0.15),
                borderRadius: BorderRadius.circular(12),
              ),
              child: const Text(
                '3 ACTIVE',
                style: TextStyle(
                  color: _primary,
                  fontWeight: FontWeight.w700,
                  fontSize: 12,
                ),
              ),
            ),
          ),
          _navTile(
            icon: Icons.help_outline,
            title: 'Help & Support',
          ),

          const SizedBox(height: 32),

          // ================= SIGN OUT =================
          OutlinedButton.icon(
            style: OutlinedButton.styleFrom(
              side: const BorderSide(color: Colors.red),
              padding: const EdgeInsets.symmetric(vertical: 14),
            ),
            onPressed: () {},
            icon: const Icon(Icons.logout, color: Colors.red),
            label: const Text(
              'Sign Out',
              style:
                  TextStyle(color: Colors.red, fontWeight: FontWeight.w700),
            ),
          ),

          const SizedBox(height: 24),

          const Center(
            child: Text(
              'AutoVibe Version 2.4.0 (Build 124)',
              style: TextStyle(color: Colors.white38, fontSize: 12),
            ),
          ),
        ],
      ),
    );
  }

  // ================= REUSABLE WIDGETS =================

  Widget _card({required Widget child}) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: _cardDark,
        borderRadius: BorderRadius.circular(20),
      ),
      child: child,
    );
  }

  Widget _toggleTile({
    required IconData icon,
    required String title,
    required String subtitle,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: _cardDark,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        children: [
          Container(
            height: 44,
            width: 44,
            decoration: BoxDecoration(
              color: _primary.withOpacity(0.15),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(icon, color: _primary),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title,
                    style: const TextStyle(fontWeight: FontWeight.w700)),
                const SizedBox(height: 2),
                Text(subtitle,
                    style:
                        const TextStyle(color: _muted, fontSize: 13)),
              ],
            ),
          ),
          Switch(
            value: true,
            activeColor: _primary,
            onChanged: (_) {},
          ),
        ],
      ),
    );
  }

  Widget _navTile({
    required IconData icon,
    required String title,
    Widget? trailing,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: _cardDark,
        borderRadius: BorderRadius.circular(16),
      ),
      child: ListTile(
        leading: Icon(icon, color: _primary),
        title: Text(title, style: const TextStyle(fontWeight: FontWeight.w700)),
        trailing: trailing ??
            const Icon(Icons.chevron_right, color: Colors.white54),
        onTap: () {},
      ),
    );
  }
}
