import 'package:flutter/material.dart';

class InsightsPage extends StatelessWidget {
  const InsightsPage({super.key});

  static const _bg = Color(0xFF0E1512);
  static const _card = Color(0xFF161C19);
  static const _primary = Color(0xFF18F195);
  static const _muted = Color(0xFF8A9C95);
  static const _danger = Color(0xFFFF5C5C);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _bg,

      // ================= APP BAR =================
      appBar: AppBar(
        backgroundColor: _bg,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios),
          onPressed: () => Navigator.pop(context),
        ),
        titleSpacing: 16,
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: const [
            Text(
              'Insights',
              style: TextStyle(fontWeight: FontWeight.w800),
            ),
            Text(
              'AUTOVIBE TRACKING',
              style: TextStyle(
                fontSize: 11,
                color: _muted,
                letterSpacing: 1.2,
              ),
            ),
          ],
        ),
        actions: [
          Container(
            margin: const EdgeInsets.only(right: 16),
            decoration: BoxDecoration(
              color: _card,
              borderRadius: BorderRadius.circular(14),
            ),
            child: IconButton(
              icon: const Icon(Icons.tune),
              onPressed: () {},
            ),
          ),
        ],
      ),

      // ================= BODY =================
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // SEGMENTED CONTROL
            _segment(),

            const SizedBox(height: 20),

            // MONTHLY SPENDING CARD
            _cardContainer(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Monthly Spending',
                    style: TextStyle(color: _muted),
                  ),
                  const SizedBox(height: 8),
                  Row(
                    children: const [
                      Text(
                        '\$3,240.50',
                        style: TextStyle(
                          fontSize: 32,
                          fontWeight: FontWeight.w900,
                        ),
                      ),
                      SizedBox(width: 8),
                      Text(
                        '↗ 12%',
                        style: TextStyle(
                          color: _danger,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 20),

                  // Chart placeholder
                  SizedBox(
                    height: 120,
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: List.generate(
                        6,
                        (i) => Expanded(
                          child: Container(
                            margin: const EdgeInsets.symmetric(horizontal: 6),
                            height: (i + 2) * 18,
                            decoration: BoxDecoration(
                              color: i == 5
                                  ? _primary
                                  : _primary.withOpacity(0.25),
                              borderRadius: BorderRadius.circular(10),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),

                  const SizedBox(height: 12),

                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: const [
                      Text('JAN'),
                      Text('FEB'),
                      Text('MAR'),
                      Text('APR'),
                      Text('MAY'),
                      Text(
                        'JUN',
                        style: TextStyle(
                          color: _primary,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),

            const SizedBox(height: 20),

            // STATS ROW
            Row(
              children: [
                Expanded(
                  child: _statCard(
                    title: 'AVG. DAILY',
                    value: '\$108.02',
                    subtitle: '↘ 2% lower',
                    positive: true,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: _statCard(
                    title: 'PROJECTED',
                    value: '\$4,100',
                    subtitle: '↗ Overbudget',
                    positive: false,
                  ),
                ),
              ],
            ),

            const SizedBox(height: 28),

            // TOP CATEGORY
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: const [
                Text(
                  'Top Spending Category',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.w800),
                ),
                Text(
                  'VIEW ALL',
                  style: TextStyle(
                    color: _primary,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ],
            ),

            const SizedBox(height: 12),

            _cardContainer(
              gradient: true,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: const [
                      Icon(Icons.directions_car, color: _primary),
                      SizedBox(width: 12),
                      Expanded(
                        child: Text(
                          'Transportation\n18 transactions this month',
                          style: TextStyle(height: 1.4),
                        ),
                      ),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          Text(
                            '\$842.15',
                            style: TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.w800,
                            ),
                          ),
                          Text(
                            '26% of total',
                            style: TextStyle(color: _primary),
                          ),
                        ],
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  LinearProgressIndicator(
                    value: 0.8,
                    minHeight: 6,
                    backgroundColor: Colors.white12,
                    color: _primary,
                  ),
                  const SizedBox(height: 12),
                  const Text(
                    '“You spent \$120 more on ride-sharing than last month.”',
                    style: TextStyle(color: _muted, fontStyle: FontStyle.italic),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 28),

            // BREAKDOWN
            const Text(
              'Breakdown',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.w800),
            ),

            const SizedBox(height: 12),

            _breakdownTile(
              icon: Icons.restaurant,
              title: 'Food & Drink',
              amount: '\$620.40',
              value: 0.7,
              color: Colors.orange,
            ),
            _breakdownTile(
              icon: Icons.shopping_bag,
              title: 'Shopping',
              amount: '\$485.00',
              value: 0.55,
              color: Colors.purple,
            ),
            _breakdownTile(
              icon: Icons.movie,
              title: 'Entertainment',
              amount: '\$210.00',
              value: 0.3,
              color: Colors.blue,
            ),

            const SizedBox(height: 80),
          ],
        ),
      ),
    );
  }

  // ================= COMPONENTS =================

  Widget _segment() {
    return Container(
      padding: const EdgeInsets.all(4),
      decoration: BoxDecoration(
        color: _card,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        children: const [
          _SegmentItem('Week'),
          _SegmentItem('Month', active: true),
          _SegmentItem('Year'),
        ],
      ),
    );
  }

  Widget _cardContainer({required Widget child, bool gradient = false}) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: _card,
        borderRadius: BorderRadius.circular(22),
        gradient: gradient
            ? LinearGradient(
                colors: [
                  _primary.withOpacity(0.15),
                  _card,
                ],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              )
            : null,
      ),
      child: child,
    );
  }

  Widget _statCard({
    required String title,
    required String value,
    required String subtitle,
    required bool positive,
  }) {
    return _cardContainer(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title, style: const TextStyle(color: _muted)),
          const SizedBox(height: 8),
          Text(value,
              style:
                  const TextStyle(fontSize: 22, fontWeight: FontWeight.w800)),
          const SizedBox(height: 4),
          Text(
            subtitle,
            style: TextStyle(
              color: positive ? _primary : _danger,
              fontWeight: FontWeight.w700,
            ),
          ),
        ],
      ),
    );
  }

  Widget _breakdownTile({
    required IconData icon,
    required String title,
    required String amount,
    required double value,
    required Color color,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: _card,
        borderRadius: BorderRadius.circular(18),
      ),
      child: Row(
        children: [
          Icon(icon, color: color),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title,
                    style:
                        const TextStyle(fontWeight: FontWeight.w700)),
                const SizedBox(height: 6),
                LinearProgressIndicator(
                  value: value,
                  minHeight: 6,
                  backgroundColor: Colors.white12,
                  color: color,
                ),
              ],
            ),
          ),
          const SizedBox(width: 12),
          Text(
            amount,
            style: const TextStyle(fontWeight: FontWeight.w800),
          ),
        ],
      ),
    );
  }
}

class _SegmentItem extends StatelessWidget {
  final String label;
  final bool active;

  const _SegmentItem(this.label, {this.active = false});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        height: 42,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: active ? InsightsPage._primary : Colors.transparent,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Text(
          label,
          style: TextStyle(
            color: active ? Colors.black : InsightsPage._muted,
            fontWeight: FontWeight.w700,
          ),
        ),
      ),
    );
  }
}
