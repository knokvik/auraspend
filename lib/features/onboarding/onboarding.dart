import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class PermissionsPage extends StatefulWidget {
  const PermissionsPage({super.key});

  @override
  State<PermissionsPage> createState() => _PermissionsPageState();
}

class _PermissionsPageState extends State<PermissionsPage> {
  // 🎨 Colors
  static const _bgDark = Color(0xFF102219);
  static const _card = Color(0xFF182B22);
  static const _primary = Color(0xFF13EC80);
  static const _muted = Color(0xFF8FAFA1);

  // 🔁 Toggle states
  bool _notificationEnabled = false;
  bool _smsEnabled = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _bgDark,

      // ================= APP BAR =================
      appBar: AppBar(
        backgroundColor: _bgDark,
        elevation: 0,
        centerTitle: true,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios, size: 20),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          'Onboarding',
          style: TextStyle(
            color: Colors.white,
            fontSize: 18,
            fontWeight: FontWeight.w700,
          ),
        ),
      ),

      // ================= BODY =================
      body: SafeArea(
        child: Column(
          children: [
            const SizedBox(height: 8),

            // Page Indicators
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: const [
                _Dot(),
                _Dot(),
                _Dot(active: true, wide: true),
              ],
            ),

            const SizedBox(height: 24),

            Expanded(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 24),
                child: Column(
                  children: [
                    const SizedBox(height: 12),

                    // Title
                    const Text(
                      'Enable Permissions',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 32,
                        fontWeight: FontWeight.w800,
                      ),
                    ),

                    const SizedBox(height: 12),

                    const Text(
                      'To log expenses automatically, AutoVibe needs access to your alerts.\n'
                      'Your data is encrypted and never shared.',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        color: _muted,
                        fontSize: 16,
                        height: 1.4,
                      ),
                    ),

                    const SizedBox(height: 32),

                    _permissionCard(
                      icon: Icons.notifications_active,
                      title: 'Notification Access',
                      description:
                          'Detect transaction alerts from your banking apps instantly.',
                      value: _notificationEnabled,
                      onChanged: (v) {
                        setState(() => _notificationEnabled = v);
                      },
                    ),

                    const SizedBox(height: 16),

                    _permissionCard(
                      icon: Icons.sms,
                      title: 'SMS Access',
                      description:
                          'Read bank transaction SMS for offline expense logging.',
                      value: _smsEnabled,
                      onChanged: (v) {
                        setState(() => _smsEnabled = v);
                      },
                    ),

                    const Spacer(),

                    // Privacy hint
                    Column(
                      children: const [
                        Icon(Icons.lock, size: 40, color: Colors.white38),
                        SizedBox(height: 8),
                        Text(
                          'END-TO-END ENCRYPTED',
                          style: TextStyle(
                            color: Colors.white38,
                            fontSize: 12,
                            fontWeight: FontWeight.w700,
                            letterSpacing: 2,
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 24),
                  ],
                ),
              ),
            ),

            // ================= CTA =================
            Padding(
              padding: const EdgeInsets.fromLTRB(24, 16, 24, 24),
              child: Column(
                children: [
                  SizedBox(
                    width: double.infinity,
                    height: 56,
                    child: ElevatedButton(
                      onPressed: () async {
                        final prefs =
                            await SharedPreferences.getInstance();
                        await prefs.setBool('onboardingSeen', true);

                        if (!context.mounted) return;

                        Navigator.pushNamedAndRemoveUntil(
                          context,
                          '/dashboard',
                          (_) => false,
                        );
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: _primary,
                        foregroundColor: _bgDark,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(16),
                        ),
                      ),
                      child: const Text(
                        'Enable & Continue',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                    ),
                  ),

                  const SizedBox(height: 12),

                  TextButton(
                    onPressed: () async {
                      final prefs =
                          await SharedPreferences.getInstance();
                      await prefs.setBool('onboardingSeen', true);

                      if (!context.mounted) return;

                      Navigator.pushNamedAndRemoveUntil(
                        context,
                        '/dashboard',
                        (_) => false,
                      );
                    },
                    child: const Text(
                      'Skip for now',
                      style: TextStyle(
                        color: Colors.white54,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ================= PERMISSION CARD =================
  Widget _permissionCard({
    required IconData icon,
    required String title,
    required String description,
    required bool value,
    required ValueChanged<bool> onChanged,
  }) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: _card,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: _primary.withOpacity(0.15)),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: _primary.withOpacity(0.15),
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
                    color: Colors.white,
                    fontSize: 16,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  description,
                  style: const TextStyle(
                    color: _muted,
                    fontSize: 14,
                  ),
                ),
              ],
            ),
          ),
          Switch(
            value: value,
            activeColor: _primary,
            onChanged: onChanged,
          ),
        ],
      ),
    );
  }
}

// ================= DOT =================
class _Dot extends StatelessWidget {
  final bool active;
  final bool wide;

  const _Dot({this.active = false, this.wide = false});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 4),
      height: 6,
      width: wide ? 32 : 6,
      decoration: BoxDecoration(
        color: Colors.white24,
        borderRadius: BorderRadius.circular(12),
      ),
    );
  }
}
