import 'package:blabla_car/model/ride_pref/ride_pref.dart';
import 'package:blabla_car/ui/states/ride_preference_state.dart';
import 'package:blabla_car/ui/screens/home/widgets/home_history_tile.dart';
import 'package:blabla_car/ui/screens/rides_selection/rides_selection_screen.dart';
import 'package:blabla_car/ui/theme/theme.dart';
import 'package:blabla_car/ui/widgets/pickers/ride_preference/bla_ride_preference_picker.dart';
import 'package:blabla_car/utils/animations_util.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

const String blablaHomeImagePath = 'assets/images/blabla_home.png';

///
/// This screen allows user to:
/// - Enter his/her ride preference and launch a search on it
/// - Or select a last entered ride preferences and launch a search on it
///
class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  void _onRidePrefSelected(BuildContext context, RidePreference selectedPreference) async {
    // Update preference in global state
    context.read<RidePreferenceState>().selectPreference(selectedPreference);

    // Navigate to rides screen
    await Navigator.of(context).push(AnimationUtils.createBottomToTopRoute(RidesSelectionScreen()));
  }

  @override
  Widget build(BuildContext context) {
    final ridePreferenceState = context.watch<RidePreferenceState>();
    final topPadding = MediaQuery.of(context).padding.top;

    return Stack(
      children: [
        _buildBackground(),
        SizedBox(
          width: double.infinity,
          child: Column(
            children: [
              SizedBox(height: topPadding + 16),

              // 1 - THE HEADER
              SizedBox( // ← from v1 (constrained width + rich styling)
                width: 250,
                child: Text(
                  'Your pick of rides at low prices',
                  style: BlaTextStyles.heading.copyWith(
                    color: BlaColors.white,
                    fontWeight: FontWeight.w500,
                    height: 1.2,
                  ),
                  textAlign: TextAlign.center,
                ),
              ),

              SizedBox(height: 100),
          
              Container(
                margin: EdgeInsets.symmetric(horizontal: BlaSpacings.xxl),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    // 2 - THE FORM
                    BlaRidePreferencePicker(
                      initRidePreference: ridePreferenceState.selectedPreference,
                      maxAllowedSeats: ridePreferenceState.maxAllowedSeats,
                      onRidePreferenceSelected: (pref) => _onRidePrefSelected(context, pref),
                    ),
                    SizedBox(height: BlaSpacings.m),
          
                    // 3 - THE HISTORY
                    _buildHistory(context, ridePreferenceState.preferenceHistory),
                  ],
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildHistory(BuildContext context, List<RidePreference> preferenceHistory) {
    // Reverse the history of preferences
    List<RidePreference> history = preferenceHistory.reversed.toList();
    return SizedBox(
      height: 200, // Set a fixed height
      child: ListView.builder(
        shrinkWrap: true, // Fix ListView height issue
        physics: AlwaysScrollableScrollPhysics(),
        itemCount: history.length,
        itemBuilder: (ctx, index) => HomeHistoryTile(ridePref: history[index], onPressed: () => _onRidePrefSelected(context, history[index])),
      ),
    );
  }

  Widget _buildBackground() {
    return SizedBox(
      width: double.infinity,
      height: 340,
      child: Image.asset(
        blablaHomeImagePath,
        fit: BoxFit.cover, // Adjust image fit to cover the container
      ),
    );
  }
}
