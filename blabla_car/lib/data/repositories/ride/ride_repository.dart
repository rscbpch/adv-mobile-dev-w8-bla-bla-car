import 'package:blabla_car/model/ride/ride.dart';
import 'package:blabla_car/model/ride_pref/ride_pref.dart';

abstract class RideRepository {
  List<Ride> getAllRide();
  List<Ride> getRidesFor(RidePreference preferences);
}
