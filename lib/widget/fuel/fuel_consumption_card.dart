import 'package:flutter/material.dart';
import 'package:redrive/widget/home_screen/telemetry_card.dart';

class FuelConsumptionCard extends StatelessWidget {
  final double instantValue;
  final double averageValue;
  final String iconPath;

  const FuelConsumptionCard({
    Key? key,
    required this.instantValue,
    required this.averageValue,
    this.iconPath = 'assets/images/svg/dashboard/speed.svg',
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Row(
              children: [
                if (iconPath.isNotEmpty) ...[
                  Image.asset(iconPath, width: 24, height: 24, errorBuilder: (_, __, ___) => const Icon(Icons.local_gas_station, size: 24)),
                  const SizedBox(width: 8),
                ],
                const Text('Fuel Efficiency', style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold)),
              ],
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text('Inst', style: TextStyle(fontSize: 10, color: Colors.grey)),
                    Text(
                      instantValue > 0 ? instantValue.toStringAsFixed(1) : '--.-',
                      style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                    ),
                  ],
                ),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text('Avg', style: TextStyle(fontSize: 10, color: Colors.grey)),
                    Text(
                      averageValue > 0 ? averageValue.toStringAsFixed(1) : '--.-',
                      style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                    ),
                  ],
                ),
              ],
            ),
            const Text('km/L', style: TextStyle(fontSize: 11, color: Colors.grey, fontWeight: FontWeight.w500)),
          ],
        ),
      ),
    );
  }
}
