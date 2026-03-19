import 'package:flutter/foundation.dart';
import 'package:blabla_car/model/ride_pref/ride_pref.dart';
import 'package:blabla_car/ui/states/ride_preference_state.dart';

class HomeViewModel extends ChangeNotifier {
  final RidePreferenceState _ridePreferenceState;

  HomeViewModel(this._ridePreferenceState) {
    // Listen to changes in RidePreferenceState
    _ridePreferenceState.addListener(_onRidePreferenceStateChanged);
  }

  void _onRidePreferenceStateChanged() {
    // Notify listeners of this view model when the global state changes
    notifyListeners();
  }

  RidePreference? get selectedPreference => _ridePreferenceState.selectedPreference;

  List<RidePreference> get preferenceHistory => _ridePreferenceState.preferenceHistory;

  int get maxAllowedSeats => _ridePreferenceState.maxAllowedSeats;

  void selectPreference(RidePreference preference) {
    _ridePreferenceState.selectPreference(preference);
  }

  @override
  void dispose() {
    // Stop listening to RidePreferenceState changes
    _ridePreferenceState.removeListener(_onRidePreferenceStateChanged);
    super.dispose();
  }
}
