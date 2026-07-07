import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:waka/models/api_responses/inec_option.dart';
import 'package:waka/services/polling_result_upload_queue_service.dart';
import 'package:waka/ui/screens/home_navigator/results/results_screen_controller.dart';
import 'package:waka/ui/widgets/core_widgets/spaces.dart';

class ResultsScreen extends StatelessWidget {
  const ResultsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<ResultsScreenController>(
      init: ResultsScreenController(),
      builder: (controller) => Scaffold(
        body: SingleChildScrollView(
          padding: EdgeInsets.fromLTRB(
            20,
            24,
            20,
            context.mediaQueryViewPadding.bottom + 24,
          ),
          child: Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(18),
              color: Colors.white,
              boxShadow: [
                BoxShadow(
                  offset: const Offset(0, 8),
                  blurRadius: 30,
                  color: Colors.black.withValues(alpha: 0.08),
                ),
              ],
            ),
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 14,
                    ),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(12),
                      color: const Color(0xFF0F766E),
                    ),
                    child: const Text(
                      'RESULTS CAPTURE',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 16,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                  const VerticalGap(16),
                  _DropdownField(
                    label: 'State',
                    value: controller.selectedStateId,
                    options: controller.states,
                    onChanged: controller.onStateChanged,
                    enabled: true,
                  ),
                  const VerticalGap(12),
                  _DropdownField(
                    label: 'Local Government',
                    value: controller.selectedLgaId,
                    options: controller.lgas,
                    onChanged: controller.onLgaChanged,
                    enabled: controller.canSelectLga,
                  ),
                  const VerticalGap(12),
                  _DropdownField(
                    label: 'Registration Area (Ward)',
                    value: controller.selectedWardId,
                    options: controller.wards,
                    onChanged: controller.onWardChanged,
                    enabled: controller.canSelectWard,
                  ),
                  const VerticalGap(12),
                  _DropdownField(
                    label: 'Polling Unit',
                    value: controller.selectedPollingUnitId,
                    options: controller.pollingUnits,
                    onChanged: controller.onPollingUnitChanged,
                    enabled: controller.canSelectPollingUnit,
                  ),
                  const VerticalGap(12),
                  RichText(
                    text: const TextSpan(
                      text: 'Authorization Code',
                      style: TextStyle(
                        color: Color(0xFF334155),
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                      ),
                      children: [
                        TextSpan(
                          text: ' *',
                          style: TextStyle(
                            color: Color(0xFFDC2626),
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const VerticalGap(6),
                  TextField(
                    controller: controller.authorizationCodeController,
                    enabled: !controller.isCaptureLoading,
                    maxLength: 6,
                    keyboardType: TextInputType.number,
                    inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                    decoration: InputDecoration(
                      counterText: '',
                      hintText: 'Enter 6-digit authorization code',
                      filled: true,
                      fillColor: Colors.white,
                      contentPadding: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 12,
                      ),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10),
                        borderSide: const BorderSide(
                          color: Color(0xFFCBD5E1),
                        ),
                      ),
                    ),
                  ),
                  const VerticalGap(8),
                  const Text(
                    'After verification, camera opens directly. The capture is saved on this device first, then uploads in the background.',
                    style: TextStyle(
                      color: Color(0xFF64748B),
                      fontSize: 12,
                    ),
                  ),
                  const _PendingUploadStatus(),
                  if (controller.loadingMessage.isNotEmpty) ...[
                    const VerticalGap(14),
                    Row(
                      children: [
                        const SizedBox(
                          height: 14,
                          width: 14,
                          child: CircularProgressIndicator(strokeWidth: 2),
                        ),
                        const HorizontalGap(8),
                        Expanded(
                          child: Text(
                            controller.loadingMessage,
                            style: const TextStyle(
                              color: Color(0xFF475569),
                              fontSize: 13,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                  const VerticalGap(20),
                  SizedBox(
                    width: double.infinity,
                    child: FilledButton.icon(
                      onPressed: controller.canCapture
                          ? controller.onCaptureTap
                          : null,
                      style: FilledButton.styleFrom(
                        backgroundColor: const Color(0xFF0F766E),
                        disabledBackgroundColor: const Color(0xFF94A3B8),
                        padding: const EdgeInsets.symmetric(vertical: 14),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                      ),
                      icon: const Icon(Icons.camera_alt_outlined, size: 18),
                      label: Text(
                        controller.buttonLabel,
                        style: const TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.w700,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _PendingUploadStatus extends StatelessWidget {
  const _PendingUploadStatus();

  @override
  Widget build(BuildContext context) {
    if (!Get.isRegistered<PollingResultUploadQueueService>()) {
      return const SizedBox.shrink();
    }

    final uploadQueue = Get.find<PollingResultUploadQueueService>();

    return Obx(() {
      if (uploadQueue.pendingCount.value <= 0) {
        return const SizedBox.shrink();
      }

      return Padding(
        padding: const EdgeInsets.only(top: 12),
        child: Container(
          width: double.infinity,
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: const Color(0xFFEFF6FF),
            borderRadius: BorderRadius.circular(10),
            border: Border.all(color: const Color(0xFFBFDBFE)),
          ),
          child: Row(
            children: [
              const SizedBox(
                width: 16,
                height: 16,
                child: CircularProgressIndicator(strokeWidth: 2),
              ),
              const HorizontalGap(8),
              Expanded(
                child: Text(
                  uploadQueue.lastStatusMessage.value,
                  style: const TextStyle(
                    color: Color(0xFF1E3A8A),
                    fontSize: 12,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
            ],
          ),
        ),
      );
    });
  }
}

class _DropdownField extends StatelessWidget {
  final String label;
  final String? value;
  final List<InecOption> options;
  final ValueChanged<String?> onChanged;
  final bool enabled;

  const _DropdownField({
    required this.label,
    required this.value,
    required this.options,
    required this.onChanged,
    required this.enabled,
  });

  @override
  Widget build(BuildContext context) {
    final selectedValue =
        options.any((option) => option.id == value) ? value : null;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        RichText(
          text: TextSpan(
            text: label,
            style: const TextStyle(
              color: Color(0xFF334155),
              fontSize: 14,
              fontWeight: FontWeight.w600,
            ),
            children: const [
              TextSpan(
                text: ' *',
                style: TextStyle(
                  color: Color(0xFFDC2626),
                  fontWeight: FontWeight.w700,
                ),
              ),
            ],
          ),
        ),
        const VerticalGap(6),
        DropdownButtonFormField<String>(
          initialValue: selectedValue,
          items: options
              .map(
                (option) => DropdownMenuItem<String>(
                  value: option.id,
                  child: Text(
                    option.name,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              )
              .toList(),
          onChanged: enabled ? onChanged : null,
          decoration: InputDecoration(
            filled: true,
            fillColor: enabled ? Colors.white : const Color(0xFFF1F5F9),
            contentPadding: const EdgeInsets.symmetric(
              horizontal: 12,
              vertical: 12,
            ),
            hintText: '--SELECT--',
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(10),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(10),
              borderSide: BorderSide(
                color:
                    enabled ? const Color(0xFFCBD5E1) : const Color(0xFFE2E8F0),
              ),
            ),
          ),
          isExpanded: true,
          icon: const Icon(Icons.keyboard_arrow_down_rounded),
        ),
      ],
    );
  }
}
