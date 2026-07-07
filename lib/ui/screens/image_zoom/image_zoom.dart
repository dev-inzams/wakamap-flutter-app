import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:waka/ui/screens/image_zoom/image_zoom_screen_controller.dart';
import 'package:waka/ui/widgets/core_widgets/image.dart';
import 'package:waka/utils/extensions/context.dart';

class ImageZoomScreen extends StatelessWidget {
  const ImageZoomScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final screenSize = context.screenSzie;
    /* <-------- Initialize Screen Controller  --------> */
    return GetBuilder<ImageZoomScreenController>(
      init: ImageZoomScreenController(),
      builder: (controller) => Scaffold(
        extendBodyBehindAppBar: true,
        backgroundColor: Colors.transparent,
        /* <-------- AppBar --------> */
        appBar: AppBar(
          title: Text('Image'),
          centerTitle: true,
        ),
        /* <-------- Body Content --------> */

        body: SizedBox(
          height: screenSize.height,
          width: screenSize.width,
          /* <-------- Image View From Api at a large scale --------> */
          child: InteractiveViewer(
            maxScale: 4,
            child: MixedImageWidget(
              boxFit: BoxFit.contain,
              imageData: controller.imageData,
            ),
          ),
        ),
      ),
    );
  }
}
