import 'package:waka/models/api_responses/commons/location_position.dart';

class TurnByTurnMapNavigationScreenParameter {
  final LocationPosition destinationPosition;
  final String destinationPlaceName;
  TurnByTurnMapNavigationScreenParameter({
    required this.destinationPosition,
    this.destinationPlaceName = '',
  });
}
