import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_navigation_flutter/google_navigation_flutter.dart';
// import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:waka/ui/constants/colors.dart';
import 'package:waka/ui/screens/turn_by_turn_map_navigation/turn_by_turn_map_navigation_screen_controller.dart';
import 'package:waka/ui/widgets/core_widgets/spaces.dart';
import 'package:waka/utils/app_singleton.dart';

class TurnByTurnMapNavigationScreen extends StatelessWidget {
  const TurnByTurnMapNavigationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<TurnByTurnMapNavigationScreenController>(
      init: TurnByTurnMapNavigationScreenController(),
      global: true,
      builder: (controller) => Scaffold(
        appBar: AppBar(
          titleSpacing: 16,
          title: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              const Text('WakaMap Navigation'),
              Text(
                controller.destinationTitle,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(
                  color: AppColor.grayText,
                  fontSize: 12,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
          actions: [
            IconButton(
              tooltip: 'Toggle map panels',
              onPressed: !kIsWeb && controller.navigationRunning
                  ? controller.toggleNavigationPanels
                  : null,
              icon: const Icon(Icons.dashboard_customize_outlined),
            ),
            IconButton(
              tooltip: 'Recenter',
              onPressed: !kIsWeb ? controller.recenterCameraToMyLocation : null,
              icon: const Icon(Icons.my_location_rounded),
            ),
            const HorizontalGap(6),
          ],
        ),
        body: Stack(
          children: [
            Positioned.fill(
              child: kIsWeb
                  ? Container(
                      color: AppColor.background,
                      alignment: Alignment.center,
                      padding: const EdgeInsets.symmetric(horizontal: 24),
                      child: const Text(
                        'Turn-by-turn navigation is not available on web.\nUse Android or iOS for this feature.',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          color: AppColor.grayText,
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    )
                  : GoogleMapsNavigationView(
                      initialNavigationUIEnabledPreference:
                          NavigationUIEnabledPreference.disabled,
                      initialMapType: MapType.normal,
                      initialMapToolbarEnabled: true,
                      initialZoomControlsEnabled: true,
                      // myLocationEnabled: false,
                      // myLocationButtonEnabled: true,
                      initialCompassEnabled: true,
                      initialZoomGesturesEnabled: true,
                      // markers: controller.mapMarkers,
                      // polylines: controller.mapPolyLines,
                      initialCameraPosition:
                          AppSingleton.instance.defaultCameraPosition,
                      onViewCreated: controller.onGoogleMapCreated,
                      onMapClicked: controller.onGoogleMapTapped,
                    ),
            ),
            if (!kIsWeb)
              Positioned(
                top: 14,
                left: 16,
                child: _NavigationStatusBadge(controller: controller),
              ),
            if (!kIsWeb)
              Align(
                alignment: Alignment.bottomCenter,
                child: SafeArea(
                  minimum: const EdgeInsets.fromLTRB(12, 12, 12, 12),
                  child: _NavigationInfoPanel(controller: controller),
                ),
              ),
          ],
        ),
/*         floatingActionButton: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (controller.lastCurrentLocation.isSet)
              Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  FloatingActionButton(
                    onPressed: controller.openGoogleMapNavigation,
                    child: SizedBox.square(
                        dimension: 24,
                        child: Image.asset(AppAssetImage.connectImage)),
                  ),
                  const VerticalGap(12),
                ],
              ),
            FloatingActionButton(
              onPressed: controller.onGetMyLocationButtonTap,
              child: controller.isLocationLoading
                  ? SizedBox.square(
                      dimension: 24,
                      child: CircularProgressIndicator(),
                    )
                  : Icon(Icons.my_location_outlined),
            ),
          ],
        ), */
      ),
    );
  }
}

class _NavigationStatusBadge extends StatelessWidget {
  const _NavigationStatusBadge({
    required this.controller,
  });

  final TurnByTurnMapNavigationScreenController controller;

  @override
  Widget build(BuildContext context) {
    final state = controller.navigationStateLabel.toLowerCase();
    final Color backgroundColor = state.contains('rerouting')
        ? const Color(0xFFB45309)
        : state.contains('stopped')
            ? const Color(0xFFB91C1C)
            : AppColor.button;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
      decoration: BoxDecoration(
        color: backgroundColor.withValues(alpha: 0.95),
        borderRadius: BorderRadius.circular(99),
        boxShadow: const [
          BoxShadow(
            color: Color(0x33000000),
            blurRadius: 12,
            offset: Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Icon(Icons.route_rounded, color: Colors.white, size: 16),
          const HorizontalGap(6),
          Text(
            controller.navigationStateLabel,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 12,
              fontWeight: FontWeight.w700,
            ),
          ),
        ],
      ),
    );
  }
}

class _NavigationInfoPanel extends StatelessWidget {
  const _NavigationInfoPanel({
    required this.controller,
  });

  final TurnByTurnMapNavigationScreenController controller;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.97),
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: AppColor.divider.withValues(alpha: 0.5)),
        boxShadow: const [
          BoxShadow(
            color: Color(0x30000000),
            blurRadius: 20,
            offset: Offset(0, 8),
          ),
        ],
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: AppColor.lightGreen,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: const Icon(
                  Icons.navigation_rounded,
                  color: AppColor.button,
                  size: 16,
                ),
              ),
              const HorizontalGap(10),
              Expanded(
                child: Text(
                  controller.destinationTitle,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    color: AppColor.label,
                    fontSize: 15,
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ),
            ],
          ),
          const VerticalGap(12),
          Row(
            children: [
              Expanded(
                child: _MetricTile(
                  icon: Icons.schedule_rounded,
                  label: 'ETA',
                  value: controller.etaText,
                ),
              ),
              const HorizontalGap(8),
              Expanded(
                child: _MetricTile(
                  icon: Icons.route_outlined,
                  label: 'Distance',
                  value: controller.distanceText,
                ),
              ),
            ],
          ),
          const VerticalGap(10),
          Text(
            controller.nextInstruction,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(
              color: AppColor.grayText,
              fontSize: 13,
              fontWeight: FontWeight.w600,
            ),
          ),
          const VerticalGap(12),
          Row(
            children: [
              Expanded(
                child: OutlinedButton.icon(
                  onPressed: controller.recenterCameraToMyLocation,
                  icon: const Icon(Icons.my_location_outlined, size: 18),
                  label: const Text('Recenter'),
                  style: OutlinedButton.styleFrom(
                    foregroundColor: AppColor.button,
                    side: const BorderSide(color: AppColor.button),
                    padding: const EdgeInsets.symmetric(vertical: 12),
                  ),
                ),
              ),
              const HorizontalGap(8),
              Expanded(
                child: FilledButton.icon(
                  onPressed: controller.stopNavigationAndCloseScreen,
                  icon: const Icon(Icons.close_rounded, size: 18),
                  label: const Text('End trip'),
                  style: FilledButton.styleFrom(
                    backgroundColor: AppColor.button,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(vertical: 12),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _MetricTile extends StatelessWidget {
  const _MetricTile({
    required this.icon,
    required this.label,
    required this.value,
  });

  final IconData icon;
  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 9),
      decoration: BoxDecoration(
        color: AppColor.background,
        borderRadius: BorderRadius.circular(10),
      ),
      child: Row(
        children: [
          Icon(icon, size: 16, color: AppColor.button),
          const HorizontalGap(7),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  label,
                  style: const TextStyle(
                    color: AppColor.grayText,
                    fontSize: 11,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                Text(
                  value,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    color: AppColor.label,
                    fontSize: 13,
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
