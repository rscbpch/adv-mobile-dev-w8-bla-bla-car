import 'package:blabla_car/data/repositories/location/location_repository.dart';
import 'package:blabla_car/data/repositories/location/location_repository_mock.dart';
import 'package:blabla_car/data/repositories/ride/ride_repository.dart';
import 'package:blabla_car/data/repositories/ride/ride_repository_mock.dart';
import 'package:blabla_car/data/repositories/ride_preference/ride_preference_repository.dart';
import 'package:blabla_car/data/repositories/ride_preference/ride_preference_repository_mock.dart';
import 'package:blabla_car/main_common.dart';
import 'package:blabla_car/ui/screens/rides_selection/view_model/ride_selection_view_model.dart';
import 'package:blabla_car/ui/states/ride_preference_state.dart';
import 'package:provider/provider.dart';

List<InheritedProvider> get devProviders {
  return [
    Provider<LocationRepository>(create: (_) => LocationRepositoryMock()),
    Provider<RideRepository>(create: (_) => RideRepositoryMock()),
    Provider<RidePreferenceRepository>(create: (_) => RidePreferenceRepositoryMock()),

    ChangeNotifierProvider<RidePreferenceState>(create: (_) => RidePreferenceState()),
    ChangeNotifierProvider<RideSelectionViewModel>(
      create: (context) => RideSelectionViewModel(ridePreferenceState: context.read<RidePreferenceState>(), rideRepository: context.read<RideRepository>()),
    ),
  ];
}

void main() {
  mainCommon(devProviders);
}
