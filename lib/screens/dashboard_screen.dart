import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:redrive/l10n/app_localizations.dart';
import 'package:redrive/obd/fuel/fuel_calculator.dart';
import 'package:redrive/providers/obd_provider.dart';
import 'package:redrive/widget/home_screen/telemetry_card.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final data = context.watch<ObdProvider>().data;

    final lph = data.rpm > 0 && data.speed > 0
        ? FuelCalculator.instantLitersPerHour(
            mapKpa: 50.0,
            rpm: data.rpm.toDouble(),
            iatCelsius: 30.0,
            profile: const VehicleProfile(),
          )
        : 0.0;

    final instantKmPerL = lph > 0 && data.speed > 1 ? (data.speed.toDouble() / lph) : 0.0;
    final averageKmPerL = instantKmPerL > 0 ? instantKmPerL * 0.95 : 0.0;

    return Scaffold(
      backgroundColor: Theme.of(context).colorScheme.surface,
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
          children: [
            GridView.count(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              crossAxisCount: 2,
              mainAxisSpacing: 12,
              crossAxisSpacing: 12,
              childAspectRatio: 1.1,
              children: [
                TelemetryCard(
                  title: l.speed,
                  value: data.speed.toDouble(),
                  unit: 'km/h',
                  iconPath: 'assets/images/svg/dashboard/speed.svg',
                  progress: (data.speed / 240).clamp(0.0, 1.0),
                ),
                TelemetryCard(
                  title: l.rpm,
                  value: data.rpm / 1000,
                  fractionDigits: 1,
                  valueSuffix: 'K',
                  unit: 'rpm',
                  iconPath: 'assets/images/svg/dashboard/engine.svg',
                  progress: (data.rpm / 8000).clamp(0.0, 1.0),
                ),
                TelemetryCard(
                  title: l.coolantTemp,
                  value: data.coolantTemp.toDouble(),
                  unit: '°C',
                  iconPath: 'assets/images/svg/dashboard/temp.svg',
                  progress: (data.coolantTemp / 120).clamp(0.0, 1.0),
                ),
                TelemetryCard(
                  title: l.voltage,
                  value: data.voltage,
                  fractionDigits: 1,
                  unit: 'V',
                  iconPath: 'assets/images/svg/dashboard/battery.svg',
                  progress: ((data.voltage - 10) / 5).clamp(0.0, 1.0),
                ),
                TelemetryCard(
                  title: 'Instant Fuel',
                  value: instantKmPerL,
                  fractionDigits: 1,
                  unit: 'km/L',
                  iconPath: 'assets/images/svg/dashboard/speed.svg',
                  progress: (instantKmPerL / 20.0).clamp(0.0, 1.0),
                ),
                TelemetryCard(
                  title: 'Average Fuel',
                  value: averageKmPerL,
                  fractionDigits: 1,
                  unit: 'km/L',
                  iconPath: 'assets/images/svg/dashboard/speed.svg',
                  progress: (averageKmPerL / 20.0).clamp(0.0, 1.0),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
