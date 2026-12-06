import 'package:flutter/material.dart';

import 'opening_balances_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Text('Kaizen')),
    body: Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: OutlinedButton(
          style: ButtonStyle(minimumSize: WidgetStateProperty.all(const Size.fromHeight(56))),
          onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const OpeningBalancesScreen())),
          child: const Text('Opening Balances'),
        ),
      ),
    ),
  );
}
