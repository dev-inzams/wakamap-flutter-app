import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:waka/ui/screens/settings/settings_screen_controller.dart';
import 'package:waka/ui/widgets/core_widgets/other_widgets.dart';
import 'package:waka/ui/widgets/core_widgets/spaces.dart';
import 'package:waka/utils/helpers/helper.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<SettingsScreenController>(
      init: SettingsScreenController(),
      builder: (controller) => Scaffold(
        appBar: AppBar(
          title: Text('Settings'),
        ),
        body: SidePaddedWidget(
          padding: 35,
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                const ScreenTopGap(),
                const VerticalGap(25),
                CardWidget(
                  padding: EdgeInsets.symmetric(horizontal: 14),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const VerticalGap(22),
/*                       SettingsItemWidget(
                        label: 'Notification',
                        valueWidget: Switch(
                          value: controller.notificationSwitch,
                          onChanged: (value) {
                            controller.notificationSwitch = value;
                          },
                        ),
                      ),
                      const VerticalGap(12),
                      const VerticalGap(7),
                      Divider(),
                      const VerticalGap(7),
                      const VerticalGap(12), */
                      SettingsItemWidget(
                        label: 'Language',
                        valueWidget: DropdownMenu(
                          hintText: 'Select',
                          initialSelection: controller.selectedLanguageName,
                          dropdownMenuEntries: controller.languages
                              .map(
                                (e) => DropdownMenuEntry(value: e, label: e),
                              )
                              .toList(),
                        ),
                      ),
                      const VerticalGap(12),
                      SettingsItemWidget(
                        label: 'Logout',
                        valueWidget: TextButton(
                          onPressed: () {
                            AppHelper.logout();
                            Future.delayed(
                              const Duration(milliseconds: 500),
                              () {
                                Get.back();
                              },
                            );
                          },
                          child: Text('Logout'),
                        ),
                      ),
                      const VerticalGap(21),
                    ],
                  ),
                ),
                const ScreenBottomGap(),
                VerticalGap(context.mediaQueryViewPadding.bottom),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class SettingsItemWidget extends StatelessWidget {
  final String label;
  final Widget valueWidget;
  const SettingsItemWidget({
    super.key,
    required this.label,
    required this.valueWidget,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(child: Text(label, style: TextStyle(color: Colors.black))),
        valueWidget,
      ],
    );
  }
}
