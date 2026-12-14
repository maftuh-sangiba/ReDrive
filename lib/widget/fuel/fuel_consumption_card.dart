import 'package:flutter/material.dart';

class FuelConsumptionCard extends StatelessWidget {
  final double instantValue;
  final double averageValue;
  final String instantUnit;
  final String averageUnit;
  final VoidCallback onResetTrip;

  const FuelConsumptionCard({
    Key? key,
    required this.instantValue,
    required this.averageValue,
    this.instantUnit = 'L/100km',
    this.averageUnit = 'L/100km',
    required this.onResetTrip,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.between,
              children: [
                const Text('Fuel Consumption', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                IconButton(
                  icon: const Icon(Icons.refresh, size: 20),
                  tooltip: 'Reset Trip',
                  onPressed: onResetTrip,
                ),
              ],
            ),
            const Divider(),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                Column(
                  children: [
                    const Text('Instant', style: TextStyle(fontSize: 12, color: Colors.grey)),
                    const SizedBox(height: 4),
                    Text(
                      instantValue > 0 ? instantValue.toStringAsFixed(1) : '--.-',
                      style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                    ),
                    Text(instantUnit, style: const TextStyle(fontSize: 12, color: Colors.grey)),
                  ],
                ),
                Container(height: 40, width: 1, color: Colors.grey.shade300),
                Column(
                  children: [
                    const Text('Average', style: TextStyle(fontSize: 12, color: Colors.grey)),
                    const SizedBox(height: 4),
                    Text(
                      averageValue > 0 ? averageValue.toStringAsFixed(1) : '--.-',
                      style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                    ),
                    Text(averageUnit, style: const TextStyle(fontSize: 12, color: Colors.grey)),
                  ],
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
