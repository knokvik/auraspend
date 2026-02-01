import 'package:flutter/material.dart';

class WelcomePage extends StatefulWidget {
  const WelcomePage({super.key});

  @override
  State<WelcomePage> createState() => _WelcomePageState();
}

class _WelcomePageState extends State<WelcomePage> {
  static const _bgDark = Color(0xFF102219);
  static const _primary = Color(0xFF13EC80);

  final PageController _controller = PageController();
  int _currentIndex = 0;

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    return Scaffold(
      backgroundColor: _bgDark,
      body: SafeArea(
        child: Column(
          children: [
            // ================= TOP BAR =================
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 12, 16, 8),
              child: SizedBox(
                height: 48,
                child: Stack(
                  children: [
                    const Center(
                      child: Text(
                        'AutoVibe',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 20,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                    ),
                    Align(
                      alignment: Alignment.centerLeft,
                      child: Container(
                        height: 48,
                        width: 48,
                        decoration: BoxDecoration(
                          color: _primary,
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: const Icon(
                          Icons.waves,
                          color: _bgDark,
                          size: 28,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),

            // ================= SLIDES =================
            Expanded(
              child: PageView(
                controller: _controller,
                onPageChanged: (index) {
                  setState(() => _currentIndex = index);
                },
                children: [
                  _slide(
                    size,
                    title: 'Welcome to AutoVibe',
                    subtitle:
                        'Your expenses, logged automatically\nfrom bank notifications.',
                  ),
                  _slide(
                    size,
                    title: 'Smart Detection',
                    subtitle:
                        'AutoVibe listens to payment alerts\nand prepares entries instantly.',
                  ),
                  _slide(
                    size,
                    title: 'One-Tap Logging',
                    subtitle:
                        'Confirm once.\nYour spending stays organized.',
                  ),
                ],
              ),
            ),

            // ================= DOTS =================
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: List.generate(
                3,
                (i) => _dot(active: i == _currentIndex),
              ),
            ),

            const SizedBox(height: 24),

            // ================= BUTTON =================
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: SizedBox(
                width: double.infinity,
                height: 56,
                child: ElevatedButton(
                  onPressed: () {
                    if (_currentIndex < 2) {
                      _controller.nextPage(
                        duration: const Duration(milliseconds: 300),
                        curve: Curves.easeOut,
                      );
                    } else {
                      Navigator.pushReplacementNamed(
                        context,
                        '/how-it-works',
                      );
                    }
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: _primary,
                    foregroundColor: _bgDark,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                  ),
                  child: _currentIndex < 2
                      ? const Icon(
                          Icons.arrow_forward_rounded,
                          size: 28,
                        )
                      : const Text(
                          'Get Started',
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                ),
              ),
            ),

            const SizedBox(height: 24),
          ],
        ),
      ),
    );
  }

  // ================= SLIDE UI =================
  Widget _slide(
    Size size, {
    required String title,
    required String subtitle,
  }) {
    return Padding(
      padding: const EdgeInsets.all(24),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          // Glow
          Container(
            width: 240,
            height: 240,
            decoration: BoxDecoration(
              color: _primary.withOpacity(0.12),
              shape: BoxShape.circle,
            ),
          ),
          const SizedBox(height: 32),
          Text(
            title,
            textAlign: TextAlign.center,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 30,
              fontWeight: FontWeight.w800,
            ),
          ),
          const SizedBox(height: 12),
          Text(
            subtitle,
            textAlign: TextAlign.center,
            style: const TextStyle(
              color: Colors.white60,
              fontSize: 16,
              height: 1.4,
            ),
          ),
        ],
      ),
    );
  }

  // ================= DOT =================
  Widget _dot({bool active = false}) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 250),
      margin: const EdgeInsets.symmetric(horizontal: 4),
      height: 6,
      width: active ? 24 : 6,
      decoration: BoxDecoration(
        color: active ? _primary : Colors.white24,
        borderRadius: BorderRadius.circular(12),
      ),
    );
  }
}
