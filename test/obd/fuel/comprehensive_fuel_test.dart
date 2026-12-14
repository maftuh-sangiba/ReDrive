import 'package:flutter_test/flutter_test.dart';
import 'package:ReDrive/obd/fuel/fuel_calculator.dart';
import 'package:ReDrive/widget/fuel/fuel_consumption_card.dart';
import 'package:flutter/material.dart';

void main() {
  group('FuelCalculator Tests', () {
    test('Calculates instant liters per hour correctly', () {
      final profile = VehicleProfile(
        displacementL: 1.5,
        volumetricEfficiency: 0.8,
        airFuelRatio: 14.7,
        fuelDensityKgPerL: 0.745,
      );

      final lph = FuelCalculator.instantLitersPerHour(
        mapKpa: 50.0,
        rpm: 2500.0,
        iatCelsius: 30.0,
        profile: profile,
      );

      expect(lph, greaterThan(0));
    });

    test('Calculates L/100km correctly', () {
      final l100km = FuelCalculator.instantLitersPer100Km(lph: 6.0, speedKmh: 100.0);
      expect(l100km, closeTo(6.0, 0.01));
    });
  });

  group('FuelConsumptionCard Widget Tests', () {
    testWidgets('Renders fuel values and handles reset', (WidgetTester tester) async {
      bool resetPressed = false;

      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: FuelConsumptionCard(
              instantValue: 7.5,
              averageValue: 6.8,
              onResetTrip: () {
                resetPressed = true;
              },
            ),
          ),
        ),
      );

      expect(find.text('Fuel Consumption'), findsOneWidget);
      expect(find.text('7.5'), findsOneWidget);
      expect(find.text('6.8'), findsOneWidget);

      await tester.tap(find.byType(IconButton));
      expect(resetPressed, true);
    });
  });
}
