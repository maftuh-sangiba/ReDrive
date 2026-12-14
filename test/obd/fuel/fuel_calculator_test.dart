import 'package:flutter_test/flutter_test.dart';
import 'package:ReDrive/obd/fuel/fuel_calculator.dart';
import 'package:ReDrive/widget/fuel/fuel_consumption_card.dart';
import 'package:flutter/material.dart';

void main() {
  group('FuelCalculator Tests', () {
    test('Calculates instant liters per hour correctly', () {
      final profile = VehicleProfile(
        displacementL: 2.0,
        volumetricEfficiency: 0.85,
        airFuelRatio: 14.7,
        fuelDensityKgPerL: 0.745,
      );

      final lph = FuelCalculator.instantLitersPerHour(
        mapKpa: 60.0,
        rpm: 3000.0,
        iatCelsius: 25.0,
        profile: profile,
      );

      expect(lph, greaterThan(0.0));
    });

    test('Returns zero when RPM or MAP is zero or negative', () {
      final profile = VehicleProfile();
      expect(FuelCalculator.instantLitersPerHour(mapKpa: 0, rpm: 2000, iatCelsius: 20, profile: profile), 0.0);
      expect(FuelCalculator.instantLitersPerHour(mapKpa: 50, rpm: 0, iatCelsius: 20, profile: profile), 0.0);
    });

    test('Calculates instant L/100km correctly', () {
      final l100km = FuelCalculator.instantLitersPer100Km(lph: 8.0, speedKmh: 80.0);
      expect(l100km, 10.0);
    });

    test('Returns zero when speed is very low', () {
      expect(FuelCalculator.instantLitersPer100Km(lph: 8.0, speedKmh: 0.5), 0.0);
    });
  });

  group('FuelConsumptionCard Widget Tests', () {
    testWidgets('Renders values and units correctly', (WidgetTester tester) async {
      bool resetCalled = false;

      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: FuelConsumptionCard(
              instantValue: 7.5,
              averageValue: 8.2,
              instantUnit: 'L/100km',
              averageUnit: 'L/100km',
              onResetTrip: () {
                resetCalled = true;
              },
            ),
          ),
        ),
      );

      expect(find.text('Fuel Consumption'), findsOneWidget);
      expect(find.text('7.5'), findsOneWidget);
      expect(find.text('8.2'), findsOneWidget);
      expect(find.text('L/100km'), findsNWidgets(2));

      await tester.tap(find.byType(IconButton));
      expect(resetCalled, true);
    });
  });
}
