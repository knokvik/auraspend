import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class DashboardPage extends StatelessWidget {
  const DashboardPage({super.key});

  
  static const _bgDark = Color(0xFF102219);
  static const _primary = Color(0xFF13EC80);

  @override
  Widget build(BuildContext context) {
    _markOnboardingAsSeen();

    return Scaffold(
      backgroundColor: _bgDark,

      // ================= APP BAR =================
      appBar: AppBar(
        backgroundColor: _bgDark,
        elevation: 0,
        centerTitle: true,
        leading: IconButton(
          icon: const Icon(Icons.menu, color: Colors.white),
          onPressed: () {
            // TODO: Open drawer / menu
          },
        ),
        title: const Text(
          'AutoVibe',
          style: TextStyle(
            color: Colors.white,
            fontSize: 18,
            fontWeight: FontWeight.w700,
          ),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.account_circle, color: Colors.white),
            onPressed: () {
              // TODO: Go to profile
            },
          ),
        ],
      ),

      // ================= BODY =================
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.only(bottom: 120),
          child: Column(
            children: [
              // Month Selector
              Padding(
                padding: const EdgeInsets.all(16),
                child: Container(
                  padding: const EdgeInsets.all(6),
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.08),
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Row(
                    children: [
                      _monthChip('Jan 2024', active: false),
                      _monthChip('Feb 2024', active: true),
                      _monthChip('Mar 2024', active: false),
                    ],
                  ),
                ),
              ),

              const SizedBox(height: 12),

              // Total spent
              const Text(
                'Total spent this month',
                style: TextStyle(color: Colors.white60),
              ),
              const SizedBox(height: 8),
              const Text(
                '\$2,450.00',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 42,
                  fontWeight: FontWeight.w800,
                ),
              ),

              const SizedBox(height: 32),

              // Circular chart (UI placeholder)
              Container(
                height: 260,
                width: 260,
                decoration: const BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: SweepGradient(
                    colors: [
                      _primary,
                      Colors.blue,
                      Colors.orange,
                      Colors.red,
                      _primary,
                    ],
                  ),
                ),
                child: Center(
                  child: Container(
                    height: 220,
                    width: 220,
                    decoration: const BoxDecoration(
                      shape: BoxShape.circle,
                      color: _bgDark,
                    ),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: const [
                        Icon(Icons.auto_awesome,
                            color: _primary, size: 36),
                        SizedBox(height: 8),
                        Text(
                          'Daily Avg',
                          style: TextStyle(
                            color: Colors.white38,
                            fontSize: 10,
                            letterSpacing: 2,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        SizedBox(height: 4),
                        Text(
                          '\$87.50',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 20,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 24),

              // Legend
              Wrap(
                spacing: 16,
                runSpacing: 8,
                alignment: WrapAlignment.center,
                children: const [
                  _LegendDot(color: _primary, label: 'Food'),
                  _LegendDot(color: Colors.blue, label: 'Transport'),
                  _LegendDot(color: Colors.orange, label: 'Shopping'),
                  _LegendDot(color: Colors.red, label: 'Bills'),
                ],
              ),

              const SizedBox(height: 32),

              // Recent Transactions
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: const [
                    Text(
                      'Recent Transactions',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 18,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    Text(
                      'See all',
                      style: TextStyle(
                        color: _primary,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 16),

              _transactionTile(
                icon: Icons.restaurant,
                iconColor: _primary,
                title: 'Starbucks Coffee',
                time: 'Today, 09:45 AM',
                amount: '-\$12.50',
              ),
              _transactionTile(
                icon: Icons.directions_car,
                iconColor: Colors.blue,
                title: 'Uber Technologies',
                time: 'Yesterday, 08:20 PM',
                amount: '-\$24.80',
              ),
              _transactionTile(
                icon: Icons.shopping_bag,
                iconColor: Colors.orange,
                title: 'Apple Store',
                time: 'Feb 22, 02:15 PM',
                amount: '-\$1,299.00',
              ),
            ],
          ),
        ),
      ),

      // ================= FAB =================
      floatingActionButton: FloatingActionButton(
        backgroundColor: _primary,
        onPressed: () {
          // TODO: Open quick action sheet
        },
        child: const Icon(Icons.add, color: _bgDark),
      ),

      // ================= BOTTOM NAV =================
      bottomNavigationBar: _bottomNav(),
    );
  }

  // ================= HELPERS =================

  static void _markOnboardingAsSeen() {
    SharedPreferences.getInstance().then((prefs) {
      prefs.setBool('onboardingSeen', true);
    });
  }

  static Widget _monthChip(String text, {required bool active}) {
    return Expanded(
      child: Container(
        height: 40,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: active ? _primary : Colors.transparent,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Text(
          text,
          style: TextStyle(
            color: active ? _bgDark : Colors.white54,
            fontSize: 12,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }

  static Widget _transactionTile({
    required IconData icon,
    required Color iconColor,
    required String title,
    required String time,
    required String amount,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.white.withOpacity(0.06),
          borderRadius: BorderRadius.circular(16),
        ),
        child: Row(
          children: [
            Container(
              height: 48,
              width: 48,
              decoration: BoxDecoration(
                color: iconColor.withOpacity(0.2),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(icon, color: iconColor),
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
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    time,
                    style: const TextStyle(
                      color: Colors.white54,
                      fontSize: 12,
                    ),
                  ),
                ],
              ),
            ),
            Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Text(
                  amount,
                  style: const TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 2),
                const Text(
                  'AUTO-LOGGED',
                  style: TextStyle(
                    color: _primary,
                    fontSize: 10,
                    fontWeight: FontWeight.bold,
                    letterSpacing: 1,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  static Widget _bottomNav() {
    return Container(
      height: 80,
      decoration: BoxDecoration(
        color: _bgDark.withOpacity(0.95),
        border: const Border(top: BorderSide(color: Colors.white12)),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: const [
          _NavItem(icon: Icons.home, label: 'Home', active: true,),
          _NavItem(icon: Icons.insights, label: 'Stats'),
          _NavItem(icon: Icons.notifications, label: 'Alerts'),
          _NavItem(icon: Icons.settings, label: 'Settings'),
        ],
      ),
    );
  }
}

class _LegendDot extends StatelessWidget {
  final Color color;
  final String label;

  const _LegendDot({required this.color, required this.label});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          height: 8,
          width: 8,
          decoration: BoxDecoration(color: color, shape: BoxShape.circle),
        ),
        const SizedBox(width: 6),
        Text(
          label,
          style: const TextStyle(color: Colors.white60, fontSize: 12),
        ),
      ],
    );
  }
}

class _NavItem extends StatelessWidget {
  final IconData icon;
  final String label;
  final bool active;

  const _NavItem({
    required this.icon,
    required this.label,
    this.active = false,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        GestureDetector(
          onTap: () {
            if (label == 'Stats') {
              Navigator.pushNamed(context, '/insights');
            }
            if (label == 'Alerts') {
              Navigator.pushNamed(context, '/alerts');
            }
            if (label == 'Settings') {
              Navigator.pushNamed(context, '/profile');
            }
          },
          child: Icon(
            icon,
            color: active ? DashboardPage._primary : Colors.white38,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          label,
          style: TextStyle(
            color: active ? DashboardPage._primary : Colors.white38,
            fontSize: 10,
            fontWeight: FontWeight.bold,
          ),
        ),
      ],
    );
  }
}
