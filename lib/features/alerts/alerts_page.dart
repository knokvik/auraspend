import 'package:flutter/material.dart';

class AlertsPage extends StatelessWidget {
  const AlertsPage({super.key});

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
          'Notifications',
          style: TextStyle(
            fontWeight: FontWeight.w800,
          ),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.more_vert),
            onPressed: () {},
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const Text(
            'Recent Alerts',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w800,
            ),
          ),
          const SizedBox(height: 16),
          _notificationTile(
            icon: Icons.check_circle,
            iconColor: _primary,
            title: 'Transaction Logged',
            subtitle: 'Starbucks Coffee - \$12.50',
            time: '2 min ago',
            isNew: true,
          ),
          _notificationTile(
            icon: Icons.warning,
            iconColor: Colors.orange,
            title: 'Budget Alert',
            subtitle: 'You\'ve spent 80% of your dining budget',
            time: '1 hour ago',
            isNew: true,
          ),
          _notificationTile(
            icon: Icons.info,
            iconColor: Colors.blue,
            title: 'Weekly Summary',
            subtitle: 'You spent \$420 this week',
            time: '1 day ago',
            isNew: false,
          ),
          _notificationTile(
            icon: Icons.check_circle,
            iconColor: _primary,
            title: 'Transaction Logged',
            subtitle: 'Uber - \$24.80',
            time: '2 days ago',
            isNew: false,
          ),
          _notificationTile(
            icon: Icons.emoji_events,
            iconColor: _primary,
            title: 'Goal Achieved',
            subtitle: 'You saved \$200 this month!',
            time: '3 days ago',
            isNew: false,
          ),
        ],
      ),
    );
  }

  Widget _notificationTile({
    required IconData icon,
    required Color iconColor,
    required String title,
    required String subtitle,
    required String time,
    required bool isNew,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: _card,
        borderRadius: BorderRadius.circular(16),
        border: isNew
            ? Border.all(color: _primary.withOpacity(0.3), width: 1)
            : null,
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
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        title,
                        style: const TextStyle(
                          fontWeight: FontWeight.w700,
                          fontSize: 16,
                        ),
                      ),
                    ),
                    if (isNew)
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 8,
                          vertical: 2,
                        ),
                        decoration: BoxDecoration(
                          color: _primary.withOpacity(0.2),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: const Text(
                          'NEW',
                          style: TextStyle(
                            color: _primary,
                            fontSize: 10,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                  ],
                ),
                const SizedBox(height: 4),
                Text(
                  subtitle,
                  style: const TextStyle(
                    color: _muted,
                    fontSize: 14,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  time,
                  style: const TextStyle(
                    color: _muted,
                    fontSize: 12,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
