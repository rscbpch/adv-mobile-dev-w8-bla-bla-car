import 'package:flutter/foundation.dart';
import 'package:blabla_car/data/repositories/ride_preference/ride_preference_repository.dart';
import 'package:blabla_car/data/repositories/ride_preference/ride_preference_repository_mock.dart';
import 'package:blabla_car/model/ride_pref/ride_pref.dart';

class RidePreferenceState extends ChangeNotifier {
  RidePreferenceState({RidePreferenceRepository? ridePreferenceRepository})
    : _ridePreferenceRepository = ridePreferenceRepository ?? RidePreferenceRepositoryMock(),
      _preferenceHistory = [] {
    _preferenceHistory.addAll(_ridePreferenceRepository.getAllRidePreference());

    if (_preferenceHistory.isNotEmpty) {
      _selectedPreference = _preferenceHistory.last;
    }
  }

  final RidePreferenceRepository _ridePreferenceRepository;

  RidePreference? _selectedPreference;
  final List<RidePreference> _preferenceHistory;

  int get maxAllowedSeats => 8;
  RidePreference? get selectedPreference => _selectedPreference;
  List<RidePreference> get preferenceHistory => List<RidePreference>.unmodifiable(_preferenceHistory);

  void selectPreference(RidePreference preference) {
    if (preference != _selectedPreference) {
      _selectedPreference = preference;
      _addPreferenceToHistory(preference);
      notifyListeners();
    }
  }

  void _addPreferenceToHistory(RidePreference preference) {
    _preferenceHistory.add(preference);
  }
}
