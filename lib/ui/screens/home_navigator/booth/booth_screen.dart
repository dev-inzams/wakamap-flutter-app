import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:waka/models/api_responses/inec_option.dart';
import 'package:waka/ui/screens/home_navigator/booth/booth_screen_controller.dart';
import 'package:waka/ui/widgets/core_widgets/spaces.dart';

class BoothScreen extends StatelessWidget {
  const BoothScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<BoothScreenController>(
      init: BoothScreenController(),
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
                      color: const Color(0xFF198754),
                    ),
                    child: const Text(
                      'POLLING UNIT LOCATOR',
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
                    child: FilledButton(
                      onPressed: controller.canGetDirections
                          ? controller.onGetDirectionsTap
                          : null,
                      style: FilledButton.styleFrom(
                        backgroundColor: const Color(0xFF198754),
                        disabledBackgroundColor: const Color(0xFFAFC9BC),
                        padding: const EdgeInsets.symmetric(vertical: 14),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                      ),
                      child: Text(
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
