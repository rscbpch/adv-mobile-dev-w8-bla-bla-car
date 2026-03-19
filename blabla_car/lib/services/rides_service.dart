import 'package:blabla_car/data/repositories/ride/ride_repository_mock.dart';
import 'package:blabla_car/model/ride/ride.dart';
import 'package:blabla_car/model/ride_pref/ride_pref.dart';

////
///   This service handles:
///   - The list of available rides
///
class RidesService {
  static final List<Ride> allRides = RideRepositoryMock().getAllRide();

 
  ///
  ///  Return the relevant rides, given the passenger preferences
  ///
  static List<Ride> getRidesFor(RidePreference preferences) {
    return allRides
        .where(
          (ride) =>
              ride.departureLocation == preferences.departure &&
              ride.arrivalLocation == preferences.arrival &&
              ride.availableSeats >= preferences.requestedSeats
        )
        .toList();
  }
}
