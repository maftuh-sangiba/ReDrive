class VehicleProfile {
  final double displacementL;
  final double volumetricEfficiency;
  final double airFuelRatio;
  final double fuelDensityKgPerL;

  const VehicleProfile({
    this.displacementL = 1.5,
    this.volumetricEfficiency = 0.80,
    this.airFuelRatio = 14.7,
    this.fuelDensityKgPerL = 0.745,
  });
}

class FuelCalculator {
  static double instantLitersPerHour({
    required double mapKpa,
    required double rpm,
    required double iatCelsius,
    required VehicleProfile profile,
  }) {
    if (rpm <= 0 || mapKpa <= 0) return 0.0;
    final double iatKelvin = iatCelsius + 273.15;
    final double airMassFlowGs = (mapKpa * rpm * profile.volumetricEfficiency * profile.displacementL) / (iatKelvin * 120.0) * 40.0;
    final double fuelMassFlowGs = airMassFlowGs / profile.airFuelRatio;
    final double fuelLitersPerHour = (fuelMassFlowGs * 3.6) / profile.fuelDensityKgPerL;
    return fuelLitersPerHour < 0 ? 0.0 : fuelLitersPerHour;
  }

  static double instantLitersPer100Km({required double lph, required double speedKmh}) {
    if (speedKmh <= 1.0) return 0.0;
    return (lph * 100.0) / speedKmh;
  }
}
