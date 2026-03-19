import 'package:flutter/foundation.dart';
import 'package:blabla_car/data/repositories/ride/ride_repository.dart';
import 'package:blabla_car/model/ride/ride.dart';
import 'package:blabla_car/model/ride_pref/ride_pref.dart';
import 'package:blabla_car/ui/states/ride_preference_state.dart';

class RideSelectionViewModel extends ChangeNotifier {
  RideSelectionViewModel({required RidePreferenceState ridePreferenceState, required RideRepository rideRepository})
    : _ridePreferenceState = ridePreferenceState,
      _rideRepository = rideRepository {
    _ridePreferenceState.addListener(_onRidePreferenceStateChanged);
  }

  final RidePreferenceState _ridePreferenceState;
  final RideRepository _rideRepository;

  RidePreference? get selectedPreference => _ridePreferenceState.selectedPreference;

  List<RidePreference> get preferenceHistory => _ridePreferenceState.preferenceHistory;

  int get maxAllowedSeats => _ridePreferenceState.maxAllowedSeats;

  List<Ride> get matchingRides {
    final selected = selectedPreference;
    if (selected == null) {
      return [];
    }
    return _rideRepository.getRidesFor(selected);
  }

  void selectPreference(RidePreference preference) {
    _ridePreferenceState.selectPreference(preference);
  }

  void _onRidePreferenceStateChanged() {
    notifyListeners();
  }

  @override
  void dispose() {
    _ridePreferenceState.removeListener(_onRidePreferenceStateChanged);
    super.dispose();
  }
}
