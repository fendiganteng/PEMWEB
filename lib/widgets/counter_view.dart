
import 'package:flutter/material.dart';

class CounterView extends StatelessWidget {
  final String title;
  final String description;
  final int value;
  final VoidCallback onIncrement;
  final VoidCallback onDecrement;
  final VoidCallback onReset;
  final Color color;

  const CounterView({
    super.key,
    required this.title,
    required this.description,
    required this.value,
    required this.onIncrement,
    required this.onDecrement,
    required this.onReset,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.calculate_outlined,
              size: 65,
              color: color,
            ),
            const SizedBox(height: 16),
            Text(
              title,
              style: const TextStyle(
                fontSize: 26,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              description,
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 35),
            Container(
              width: 260,
              padding: const EdgeInsets.all(32),
              decoration: BoxDecoration(
                color: color.withOpacity(0.1),
                borderRadius: BorderRadius.circular(24),
                border: Border.all(color: color),
              ),
              child: Column(
                children: [
                  const Text('NILAI COUNTER'),
                  Text(
                    '$value',
                    style: TextStyle(
                      fontSize: 72,
                      fontWeight: FontWeight.bold,
                      color: color,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 30),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                FloatingActionButton(
                  heroTag: null,
                  backgroundColor: Colors.red,
                  foregroundColor: Colors.white,
                  onPressed: onDecrement,
                  child: const Icon(Icons.remove),
                ),
                const SizedBox(width: 30),
                FloatingActionButton(
                  heroTag: null,
                  backgroundColor: color,
                  foregroundColor: Colors.white,
                  onPressed: onIncrement,
                  child: const Icon(Icons.add),
                ),
              ],
            ),
            const SizedBox(height: 24),
            OutlinedButton.icon(
              onPressed: onReset,
              icon: const Icon(Icons.refresh),
              label: const Text('Reset'),
            ),
            const SizedBox(height: 35),
            const Text(
              'Mobile Programming - Praktikum 9',
              style: TextStyle(
                fontSize: 12,
                color: Colors.grey,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
