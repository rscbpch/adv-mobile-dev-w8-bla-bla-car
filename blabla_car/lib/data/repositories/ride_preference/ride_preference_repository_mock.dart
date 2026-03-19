import 'package:blabla_car/data/repositories/ride_preference/ride_preference_repository.dart';
import 'package:blabla_car/data/repositories/location/location_repository_mock.dart';
import 'package:blabla_car/model/ride_pref/ride_pref.dart';

const fakeLocations = LocationRepositoryMock.fakeLocations;

class RidePreferenceRepositoryMock extends RidePreferenceRepository {
  List<RidePreference> fakeRidePrefs = [
    RidePreference(
      departure: fakeLocations[0], // London
      departureDate: DateTime.now().add(Duration(days: 1)), // Tomorrow
      arrival: fakeLocations[3], // Paris
      requestedSeats: 2,
    ),
    RidePreference(
      departure: fakeLocations[1], // Manchester
      departureDate: DateTime.now().add(Duration(days: 7)), // Next week
      arrival: fakeLocations[4], // Lyon
      requestedSeats: 3,
    ),
    RidePreference(
      departure: fakeLocations[2], // Birmingham
      departureDate: DateTime.now(), // Today
      arrival: fakeLocations[5], // Marseille
      requestedSeats: 1,
    ),
    RidePreference(
      departure: fakeLocations[0], // London
      departureDate: DateTime.now().add(Duration(days: 1)), // Tomorrow
      arrival: fakeLocations[3], // Paris
      requestedSeats: 2,
    ),
    RidePreference(
      departure: fakeLocations[4], // Manchester
      departureDate: DateTime.now().add(Duration(days: 7)), // Next week
      arrival: fakeLocations[0], // Lyon
      requestedSeats: 3,
    ),
    RidePreference(
      departure: fakeLocations[5], // Birmingham
      departureDate: DateTime.now(), // Today
      arrival: fakeLocations[1], // Marseille
      requestedSeats: 1,
    ),
  ];

  @override
  List<RidePreference> getAllRidePreference() {
    return fakeRidePrefs;
  }
}
