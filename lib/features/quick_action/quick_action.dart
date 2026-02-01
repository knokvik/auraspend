import 'package:flutter/material.dart';

class QuickActionSheet {
  static void show(
    BuildContext context, {
    required double amount,
    required String merchant,
  }) {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      isScrollControlled: true,
      builder: (_) => _QuickActionContent(
        amount: amount,
        merchant: merchant,
      ),
    );
  }
}

class _QuickActionContent extends StatelessWidget {
  final double amount;
  final String merchant;

  const _QuickActionContent({
    required this.amount,
    required this.merchant,
  });

  static const _bgDark = Color(0xFF111814);
  static const _primary = Color(0xFF13EC80);
  static const _muted = Color(0xFF9DB9AB);

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      top: false,
      child: Container(
        padding: const EdgeInsets.only(bottom: 24),
        decoration: const BoxDecoration(
          color: _bgDark,
          borderRadius: BorderRadius.vertical(top: Radius.circular(32)),
          boxShadow: [
            BoxShadow(
              color: Colors.black54,
              blurRadius: 30,
              offset: Offset(0, -10),
            ),
          ],
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // Handle
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 12),
              child: Container(
                height: 5,
                width: 48,
                decoration: BoxDecoration(
                  color: const Color(0xFF3B5447),
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),

            // Amount
            Text(
              '₹${amount.toStringAsFixed(2)}',
              style: const TextStyle(
                color: Colors.white,
                fontSize: 42,
                fontWeight: FontWeight.w900,
              ),
            ),

            const SizedBox(height: 4),

            // Merchant
            Text(
              'at $merchant',
              style: const TextStyle(
                color: _muted,
                fontSize: 20,
                fontWeight: FontWeight.w600,
              ),
            ),

            const SizedBox(height: 20),

            // Divider + Header
            Container(
              width: double.infinity,
              decoration: const BoxDecoration(
                border: Border(top: BorderSide(color: Colors.white10)),
              ),
              padding: const EdgeInsets.symmetric(vertical: 16),
              child: const Text(
                'CATEGORIZE EXPENSE',
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: _muted,
                  fontSize: 11,
                  letterSpacing: 2,
                  fontWeight: FontWeight.w800,
                ),
              ),
            ),

            // Categories (Horizontal Scroll)
            SizedBox(
              height: 110,
              child: ListView(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(horizontal: 16),
                children: const [
                  _CategoryItem(
                    icon: Icons.restaurant,
                    label: 'Food',
                    active: true,
                  ),
                  _CategoryItem(
                    icon: Icons.directions_car,
                    label: 'Travel',
                  ),
                  _CategoryItem(
                    icon: Icons.home,
                    label: 'Home',
                  ),
                  _CategoryItem(
                    icon: Icons.celebration,
                    label: 'Fun',
                  ),
                  _CategoryItem(
                    icon: Icons.shopping_bag,
                    label: 'Shop',
                  ),
                  _CategoryItem(
                    icon: Icons.more_horiz,
                    label: 'More',
                  ),
                ],
              ),
            ),

            const SizedBox(height: 20),

            // Actions
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: Row(
                children: [
                  _ActionButton(
                    icon: Icons.edit,
                    label: 'Edit details',
                    onTap: () {},
                  ),
                  const SizedBox(width: 12),
                  _ActionButton(
                    icon: Icons.close,
                    label: 'Ignore',
                    onTap: () {
                      Navigator.pop(context);
                    },
                  ),
                ],
              ),
            ),

            const SizedBox(height: 16),

            // Bottom Indicator
            Container(
              height: 5,
              width: 120,
              decoration: BoxDecoration(
                color: Colors.white24,
                borderRadius: BorderRadius.circular(12),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ================= SUB WIDGETS =================

class _CategoryItem extends StatelessWidget {
  final IconData icon;
  final String label;
  final bool active;

  const _CategoryItem({
    required this.icon,
    required this.label,
    this.active = false,
  });

  @override
  Widget build(BuildContext context) {
    final bg = active ? _QuickActionContent._primary : const Color(0xFF283930);

    return Padding(
      padding: const EdgeInsets.only(right: 16),
      child: Column(
        children: [
          Container(
            height: 64,
            width: 64,
            decoration: BoxDecoration(
              color: bg,
              borderRadius: BorderRadius.circular(20),
              boxShadow: active
                  ? [
                      BoxShadow(
                        color:
                            _QuickActionContent._primary.withOpacity(0.4),
                        blurRadius: 20,
                      )
                    ]
                  : [],
            ),
            child: Icon(
              icon,
              color: active ? const Color(0xFF102219) : Colors.white,
              size: 32,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            label,
            style: TextStyle(
              color: active
                  ? _QuickActionContent._primary
                  : _QuickActionContent._muted,
              fontSize: 12,
              fontWeight: FontWeight.w700,
            ),
          ),
        ],
      ),
    );
  }
}

class _ActionButton extends StatelessWidget {
  final IconData icon;
  final String label;
  final VoidCallback onTap;

  const _ActionButton({
    required this.icon,
    required this.label,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: InkWell(
        borderRadius: BorderRadius.circular(16),
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 14),
          decoration: BoxDecoration(
            border: Border.all(color: const Color(0xFF3B5447)),
            borderRadius: BorderRadius.circular(16),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(icon, color: _QuickActionContent._muted),
              const SizedBox(width: 6),
              Text(
                label,
                style: const TextStyle(
                  color: _QuickActionContent._muted,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
