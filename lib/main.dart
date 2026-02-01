import 'package:auraspend/features/alerts/alerts_page.dart';
import 'package:auraspend/features/dashboard/dashboard.dart';
import 'package:auraspend/features/how_it_works/how_it_works_page.dart';
import 'package:auraspend/features/insights/insights.dart';
import 'package:auraspend/features/onboarding/onboarding.dart';
import 'package:auraspend/features/settings/settings_page.dart';
import 'package:auraspend/features/welcome/welcome.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter App',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
      home: const _StartGate(),
      routes: {
        '/welcome': (context) => const WelcomePage(),
        '/how-it-works': (context) => const HowItWorksPage(),
        '/permissions': (context) => const PermissionsPage(),
        '/dashboard': (context) => const DashboardPage(),
        '/insights': (context) => const InsightsPage(),
        '/alerts': (context) => const AlertsPage(),
        '/profile': (context) => const SettingsPage(),
      },
      debugShowCheckedModeBanner: false,
    );
  }
}

class _StartGate extends StatelessWidget {
  const _StartGate();

  Future<bool> _shouldShowOnboarding() async {
    final prefs = await SharedPreferences.getInstance();
    final hasSeen = prefs.getBool('onboardingSeen') ?? false;
    if (!hasSeen) {
      await prefs.setBool('onboardingSeen', true);
      return true;
    }
    return false;
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<bool>(
      future: _shouldShowOnboarding(),
      builder: (context, snapshot) {
        if (snapshot.connectionState != ConnectionState.done) {
          return const Scaffold(
            body: Center(child: CircularProgressIndicator()),
          );
        }

        final showOnboarding = snapshot.data ?? false;
        return showOnboarding ? const WelcomePage() : const WelcomePage();
      },
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});

  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  int _counter = 0;

  void _incrementCounter() {
    setState(() {
      _counter++;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text(widget.title),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            const Text(
              'You have pushed the button this many times:',
            ),
            Text(
              '$_counter',
              style: Theme.of(context).textTheme.headlineMedium,
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _incrementCounter,
        tooltip: 'Increment',
        child: const Icon(Icons.add),
      ),
    );
  }
}
