import 'package:flutter/material.dart';

class HowItWorksPage extends StatelessWidget {
  const HowItWorksPage({super.key});

  static const _bgDark = Color(0xFF102219);
  static const _primary = Color(0xFF13EC80);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _bgDark,
      body: SafeArea(
        child: Column(
          children: [
            // ================= TOP APP BAR (FIXED) =================
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 12, 16, 8),
              child: Row(
                children: [
                  IconButton(
                    icon: const Icon(
                      Icons.arrow_back_ios,
                      color: Colors.white,
                      size: 20,
                    ),
                    onPressed: () => Navigator.pop(context),
                  ),
                  const Spacer(),
                  const Text(
                    'How AutoVibe Works',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 18,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const Spacer(),
                ],
              ),
            ),

            // ================= PAGE INDICATOR (FIXED) =================
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                _dot(width: 24, active: false),
                _dot(width: 32, active: true),
                _dot(width: 24, active: false),
              ],
            ),

            const SizedBox(height: 12),

            // ================= SCROLLABLE CONTENT =================
            Expanded(
              child: LayoutBuilder(
                builder: (context, constraints) {
                  return SingleChildScrollView(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    child: ConstrainedBox(
                      constraints: BoxConstraints(
                        minHeight: constraints.maxHeight,
                      ),
                      child: Column(
                        children: [
                          const SizedBox(height: 16),

                          const Text(
                            '3 Simple Steps',
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 32,
                              fontWeight: FontWeight.w800,
                            ),
                          ),
                          const SizedBox(height: 8),
                          const Text(
                            'Effortless tracking starts here.',
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              color: Colors.white60,
                              fontSize: 16,
                            ),
                          ),

                          const SizedBox(height: 32),

                          _stepCard(
                            icon: Icons.notifications_active,
                            title: 'Listening to notifications',
                            description:
                                'AutoVibe detects payment alerts from your banking apps instantly.',
                            showLine: true,
                          ),
                          _stepCard(
                            icon: Icons.ads_click,
                            title: 'Confirming categories',
                            description:
                                'Review and categorize your spending with a single tap from your tray.',
                            showLine: true,
                          ),
                          _stepCard(
                            icon: Icons.insights,
                            title: 'Auto-organized expenses',
                            description:
                                'Watch your budget update automatically as expenses are logged in real-time.',
                            showLine: false,
                          ),

                          const SizedBox(height: 40),

                          Container(
                            height: 200,
                            width: double.infinity,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(20),
                              border: Border.all(
                                color: _primary.withOpacity(0.3),
                              ),
                              gradient: LinearGradient(
                                begin: Alignment.topLeft,
                                end: Alignment.bottomRight,
                                colors: [
                                  _primary.withOpacity(0.15),
                                  Colors.transparent,
                                ],
                              ),
                            ),
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: const [
                                Icon(
                                  Icons.security_update_good,
                                  color: _primary,
                                  size: 64,
                                ),
                                SizedBox(height: 8),
                                Text(
                                  'FULLY AUTOMATED',
                                  style: TextStyle(
                                    color: _primary,
                                    fontSize: 12,
                                    fontWeight: FontWeight.w700,
                                    letterSpacing: 2,
                                  ),
                                ),
                              ],
                            ),
                          ),

                          const SizedBox(height: 24),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),

            // ================= BOTTOM BUTTON (FIXED) =================
            Padding(
              padding: const EdgeInsets.all(16),
              child: SizedBox(
                width: double.infinity,
                height: 56,
                child: ElevatedButton(
                  onPressed: () {
                    Navigator.pushNamed(context, '/permissions');
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: _primary,
                    foregroundColor: _bgDark,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                  ),
                  child: const Text(
                    'Continue',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ================= HELPERS =================

  static Widget _stepCard({
    required IconData icon,
    required String title,
    required String description,
    required bool showLine,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: _primary.withOpacity(0.05),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: _primary.withOpacity(0.15)),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Column(
            children: [
              Container(
                height: 48,
                width: 48,
                decoration: BoxDecoration(
                  color: _primary.withOpacity(0.2),
                  shape: BoxShape.circle,
                ),
                child: Icon(icon, color: _primary),
              ),
              if (showLine)
                Container(
                  width: 2,
                  height: 40,
                  margin: const EdgeInsets.only(top: 6),
                  color: _primary.withOpacity(0.3),
                ),
            ],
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
                    fontSize: 18,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  description,
                  style: const TextStyle(
                    color: Colors.white60,
                    fontSize: 15,
                    height: 1.4,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  static Widget _dot({required double width, required bool active}) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 4),
      height: 6,
      width: width,
      decoration: BoxDecoration(
        color: active ? _primary : _primary.withOpacity(0.3),
        borderRadius: BorderRadius.circular(12),
      ),
    );
  }
}
