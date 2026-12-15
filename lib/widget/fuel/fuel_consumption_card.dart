import 'package:flutter/material.dart';
import 'package:redrive/widget/home_screen/telemetry_card.dart';

class FuelConsumptionCard extends StatelessWidget {
  final double instantValue;
  final double averageValue;
  final String iconPath;

  const FuelConsumptionCard({
    super.key,
    required this.instantValue,
    this.averageValue = 0.0,
    this.iconPath = 'assets/images/svg/dashboard/speed.svg',
  });

  @override
  Widget build(BuildContext context) {
    return TelemetryCard(
      title: 'FUEL',
      value: instantValue,
      fractionDigits: 1,
      unit: 'km/L',
      iconPath: iconPath,
      progress: (instantValue / 20.0).clamp(0.0, 1.0),
    );
  }
}
