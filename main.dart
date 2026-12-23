import 'package:flutter/material.dart';

void main() => runApp(const FFTournamentApp());

const gold = Color(0xFFD6AA45);
const black = Color(0xFF090909);
const panel = Color(0xFF171717);

class FFTournamentApp extends StatelessWidget {
  const FFTournamentApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'FF TOURNAMENT',
      theme: ThemeData(
        brightness: Brightness.dark,
        scaffoldBackgroundColor: black,
        colorScheme: const ColorScheme.dark(
          primary: gold,
          secondary: gold,
          surface: panel,
        ),
        appBarTheme: const AppBarTheme(
          backgroundColor: black,
          foregroundColor: gold,
          centerTitle: true,
        ),
        cardTheme: CardTheme(
          color: panel,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
            side: const BorderSide(color: Color(0xFF55421D)),
          ),
        ),
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: gold,
            foregroundColor: black,
            textStyle: const TextStyle(fontWeight: FontWeight.bold),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
          ),
        ),
      ),
      home: const HomePage(),
    );
  }
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('FF TOURNAMENT',
            style: TextStyle(fontWeight: FontWeight.w900, letterSpacing: 1.4)),
        actions: [
          IconButton(
            tooltip: 'Demo profile',
            onPressed: () => _message(context, 'Demo Player Profile'),
            icon: const Icon(Icons.account_circle_outlined),
          )
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(20),
              gradient: const LinearGradient(
                colors: [Color(0xFF33260F), Color(0xFF15110A)],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              border: Border.all(color: gold),
            ),
            child: const Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('BATTLE • COMPETE • WIN',
                    style: TextStyle(color: gold, letterSpacing: 1.5)),
                SizedBox(height: 10),
                Text('PLAY TOURNAMENTS',
                    style: TextStyle(fontSize: 25, fontWeight: FontWeight.w900)),
                SizedBox(height: 6),
                Text('Join matches and track your performance.'),
              ],
            ),
          ),
          const SizedBox(height: 18),
          const Row(
            children: [
              Expanded(child: StatCard(label: 'ENTRY FEE', value: '₹10')),
              SizedBox(width: 10),
              Expanded(child: StatCard(label: 'PER KILL', value: '₹8')),
              SizedBox(width: 10),
              Expanded(child: StatCard(label: 'PLAYERS', value: '50')),
            ],
          ),
          const SizedBox(height: 22),
          const SectionTitle('UPCOMING MATCHES'),
          const MatchCard(number: 1, time: '10:00 AM', map: 'Bermuda'),
          const MatchCard(number: 2, time: '12:00 PM', map: 'Purgatory'),
          const MatchCard(number: 3, time: '02:00 PM', map: 'Kalahari'),
          const MatchCard(number: 4, time: '04:00 PM', map: 'Bermuda'),
          const MatchCard(number: 5, time: '06:00 PM', map: 'Nexterra'),
          const MatchCard(number: 6, time: '07:00 PM', map: 'Bermuda'),
          const MatchCard(number: 7, time: '08:00 PM', map: 'Purgatory'),
          const MatchCard(number: 8, time: '09:00 PM', map: 'Kalahari'),
          const MatchCard(number: 9, time: '10:00 PM', map: 'Bermuda'),
          const MatchCard(number: 10, time: '11:00 PM', map: 'Nexterra'),
          const SizedBox(height: 18),
          const SectionTitle('DEMO FEATURES'),
          FeatureTile(icon: Icons.login, title: 'Player Login',
              subtitle: 'OTP login UI placeholder',
              onTap: () => _message(context, 'OTP login will be connected in the next development phase.')),
          FeatureTile(icon: Icons.key, title: 'Room ID & Password',
              subtitle: 'Shown by admin after match confirmation',
              onTap: () => _message(context, 'Room details are not configured in this demo.')),
          FeatureTile(icon: Icons.account_balance_wallet_outlined, title: 'Demo Wallet',
              subtitle: 'Sample balance and kill reward calculator',
              onTap: () => _message(context, 'Demo only: no deposits or withdrawals are enabled.')),
          FeatureTile(icon: Icons.admin_panel_settings_outlined, title: 'Admin Panel',
              subtitle: 'Tournament management placeholder',
              onTap: () => _message(context, 'Admin authentication and backend are not connected yet.')),
          const SizedBox(height: 12),
          const Text(
            'DEMO VERSION • NO REAL MONEY • SAMPLE MATCH SCHEDULE',
            textAlign: TextAlign.center,
            style: TextStyle(color: gold, fontSize: 10, letterSpacing: 1),
          ),
          const SizedBox(height: 20),
        ],
      ),
    );
  }

  static void _message(BuildContext context, String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message), backgroundColor: panel),
    );
  }
}

class StatCard extends StatelessWidget {
  final String label;
  final String value;
  const StatCard({super.key, required this.label, required this.value});

  @override
  Widget build(BuildContext context) => Card(
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 15, horizontal: 8),
          child: Column(children: [
            Text(value, style: const TextStyle(
                color: gold, fontWeight: FontWeight.w900, fontSize: 21)),
            const SizedBox(height: 4),
            Text(label, style: const TextStyle(fontSize: 10, color: Colors.white70)),
          ]),
        ),
      );
}

class SectionTitle extends StatelessWidget {
  final String text;
  const SectionTitle(this.text, {super.key});
  @override
  Widget build(BuildContext context) => Padding(
        padding: const EdgeInsets.only(bottom: 10),
        child: Text(text, style: const TextStyle(
            color: gold, fontWeight: FontWeight.w900, letterSpacing: 1.2)),
      );
}

class MatchCard extends StatelessWidget {
  final int number;
  final String time;
  final String map;
  const MatchCard({super.key, required this.number, required this.time, required this.map});

  @override
  Widget build(BuildContext context) => Card(
        child: ListTile(
          leading: CircleAvatar(
            backgroundColor: const Color(0xFF33260F),
            child: Text('$number', style: const TextStyle(color: gold, fontWeight: FontWeight.bold)),
          ),
          title: Text('Match $number'),
          subtitle: Text('$map • $time'),
          trailing: const Text('₹10', style: TextStyle(color: gold, fontWeight: FontWeight.bold)),
        ),
      );
}

class FeatureTile extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;
  final VoidCallback onTap;
  const FeatureTile({super.key, required this.icon, required this.title,
    required this.subtitle, required this.onTap});

  @override
  Widget build(BuildContext context) => Card(
        child: ListTile(
          onTap: onTap,
          leading: Icon(icon, color: gold),
          title: Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
          subtitle: Text(subtitle),
          trailing: const Icon(Icons.chevron_right, color: gold),
        ),
      );
}
