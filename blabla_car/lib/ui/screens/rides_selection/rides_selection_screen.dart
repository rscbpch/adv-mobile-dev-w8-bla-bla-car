import 'package:blabla_car/model/ride/ride.dart';
import 'package:blabla_car/model/ride_pref/ride_pref.dart';
import 'package:blabla_car/ui/screens/rides_selection/view_model/ride_selection_view_model.dart';
import 'package:blabla_car/ui/screens/rides_selection/widgets/rides_selection_header.dart';
import 'package:blabla_car/ui/screens/rides_selection/widgets/rides_selection_tile.dart';
import 'package:blabla_car/ui/theme/theme.dart';
import 'package:blabla_car/ui/widgets/pickers/location/ride_preference_modal.dart';
import 'package:blabla_car/utils/animations_util.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

///
///  The Ride Selection screen allows user to select a ride, once ride preferences have been defined.
///  The screen also allow user to:
///   -  re-define the ride preferences
///   -  activate some filters.
///
class RidesSelectionScreen extends StatelessWidget {
  const RidesSelectionScreen({super.key});

  void onBackTap(BuildContext context) {
    Navigator.pop(context);
  }

  void onFilterPressed() {
    // TODO
  }

  void onRideSelected(Ride ride) {
    // Later
  }

  void onPreferencePressed(BuildContext context, RideSelectionViewModel viewModel) async {
    final selectedRidePreference = viewModel.selectedPreference;
    if (selectedRidePreference == null) {
      return;
    }

    // 1 - Navigate to the rides preference picker
    RidePreference? newPreference = await Navigator.of(
      context,
    ).push<RidePreference>(AnimationUtils.createRightToLeftRoute(RidePreferenceModal(initialPreference: selectedRidePreference, maxAllowedSeats: viewModel.maxAllowedSeats)));

    if (newPreference != null) {
      // 2 - Ask the view model to update the current preference in global state
      viewModel.selectPreference(newPreference);
    }
  }

  @override
  Widget build(BuildContext context) {
    final viewModel = context.watch<RideSelectionViewModel>();
    final selectedRidePreference = viewModel.selectedPreference;
    final matchingRides = viewModel.matchingRides;

    if (selectedRidePreference == null) {
      return Scaffold(
        body: Center(child: Text('No ride preference selected yet.', style: BlaTextStyles.body)),
      );
    }

    final viewInsets = MediaQuery.of(context).viewInsets;

    return Scaffold(
      body: SafeArea(
        child: AnimatedPadding(
          duration: const Duration(milliseconds: 200),
          curve: Curves.easeOut,
          padding: EdgeInsets.only(bottom: viewInsets.bottom),
          child: Padding(
            padding: const EdgeInsets.only(left: BlaSpacings.m, right: BlaSpacings.m, top: BlaSpacings.s),
            child: Column(
              children: [
                RideSelectionHeader(
                  ridePreference: selectedRidePreference,
                  onBackPressed: () => onBackTap(context),
                  onFilterPressed: onFilterPressed,
                  onPreferencePressed: () => onPreferencePressed(context, viewModel),
                ),
          
                SizedBox(height: 20),
          
                Expanded(
                  child: ListView.builder(
                    itemCount: matchingRides.length,
                    itemBuilder: (ctx, index) => RideSelectionTile(ride: matchingRides[index], onPressed: () => onRideSelected(matchingRides[index])),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
