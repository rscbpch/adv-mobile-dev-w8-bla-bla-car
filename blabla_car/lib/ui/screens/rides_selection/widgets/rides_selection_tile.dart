import 'package:blabla_car/model/ride/ride.dart';
import 'package:blabla_car/ui/theme/theme.dart';
import 'package:blabla_car/utils/date_time_utils.dart';
import 'package:flutter/material.dart';

///
/// This tile represents a ride
///
class RideSelectionTile extends StatelessWidget {
  final Ride ride;
  final VoidCallback onPressed;

  const RideSelectionTile({super.key, required this.ride, required this.onPressed});

  String get departure => ride.departureLocation.name;
  String get arrival => ride.arrivalLocation.name;
  String get departureTime => DateTimeUtils.formatTime(ride.departureDate);
  String get arrivalTime => DateTimeUtils.formatTime(ride.arrivalDateTime);
  String get price => '\$${ride.pricePerSeat.toStringAsFixed(0)}';
  String get seats => '${ride.remainingSeats} seat${ride.remainingSeats > 1 ? 's' : ''}';

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: BlaSpacings.s),
      child: Material(
        color: Colors.white,
        elevation: 1,
        borderRadius: BorderRadius.circular(BlaSpacings.radius),
        child: InkWell(
          onTap: onPressed,
          borderRadius: BorderRadius.circular(BlaSpacings.radius),
          child: Padding(
            padding: const EdgeInsets.all(BlaSpacings.m),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        '$departure -> $arrival',
                        style: BlaTextStyles.body.copyWith(color: BlaColors.textNormal, fontWeight: FontWeight.w600),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                    const SizedBox(width: BlaSpacings.s),
                    Text(
                      price,
                      style: BlaTextStyles.title.copyWith(color: BlaColors.primary, fontWeight: FontWeight.w600),
                    ),
                  ],
                ),
                const SizedBox(height: BlaSpacings.s),
                Row(
                  children: [
                    Icon(Icons.schedule, size: 16, color: BlaColors.iconLight),
                    const SizedBox(width: 6),
                    Text('$departureTime - $arrivalTime', style: BlaTextStyles.label.copyWith(color: BlaColors.textLight)),
                    const SizedBox(width: BlaSpacings.m),
                    Icon(Icons.event_seat_outlined, size: 16, color: BlaColors.iconLight),
                    const SizedBox(width: 6),
                    Expanded(
                      child: Text(
                        seats,
                        style: BlaTextStyles.label.copyWith(color: BlaColors.textLight),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                    Icon(Icons.chevron_right, color: BlaColors.iconLight),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
