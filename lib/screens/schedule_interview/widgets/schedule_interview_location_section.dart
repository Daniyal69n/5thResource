import 'package:flutter/material.dart';

import '../../../theme/app_colors.dart';
import '../data/schedule_interview_data.dart';
import '../data/schedule_interview_models.dart';

class ScheduleInterviewLocationSection extends StatelessWidget {
  const ScheduleInterviewLocationSection({
    super.key,
    required this.state,
    required this.meetingLinkController,
    required this.officeController,
    required this.roomController,
    required this.buildingController,
    required this.addressController,
    required this.onChanged,
  });

  final ScheduleInterviewFormState state;
  final TextEditingController meetingLinkController;
  final TextEditingController officeController;
  final TextEditingController roomController;
  final TextEditingController buildingController;
  final TextEditingController addressController;
  final ValueChanged<ScheduleInterviewFormState> onChanged;

  InputDecoration _decoration(String hint, {IconData? prefix}) => InputDecoration(
        hintText: hint,
        prefixIcon: prefix != null ? Icon(prefix, size: 20) : null,
        filled: true,
        fillColor: AppColors.backgroundLight,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: const BorderSide(color: AppColors.borderLight),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: const BorderSide(color: AppColors.borderLight),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: const BorderSide(color: AppColors.primary, width: 1.5),
        ),
      );

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (state.isOnlineMode) ...[
          DropdownMenu<MeetingPlatform>(
            width: double.infinity,
            label: const Text('Meeting Platform'),
            initialSelection: state.platform,
            dropdownMenuEntries: MeetingPlatform.values
                .map((p) => DropdownMenuEntry(value: p, label: p.label))
                .toList(),
            onSelected: (v) {
              if (v != null) onChanged(state.copyWith(platform: v));
            },
          ),
          const SizedBox(height: 14),
          TextField(
            controller: meetingLinkController,
            onChanged: (v) => onChanged(state.copyWith(meetingLink: v)),
            decoration: _decoration(
              ScheduleInterviewData.meetingLinkHint,
              prefix: Icons.link_rounded,
            ),
          ),
          if (state.isOnsiteMode) const SizedBox(height: 20),
        ],
        if (state.isOnsiteMode) ...[
          if (state.isOnlineMode)
            Text(
              'Onsite Details',
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    fontWeight: FontWeight.w700,
                  ),
            ),
          if (state.isOnlineMode) const SizedBox(height: 12),
          TextField(
            controller: officeController,
            onChanged: (v) => onChanged(state.copyWith(officeName: v)),
            decoration: _decoration(
              ScheduleInterviewData.officeNameHint,
              prefix: Icons.business_outlined,
            ),
          ),
          const SizedBox(height: 12),
          TextField(
            controller: roomController,
            onChanged: (v) => onChanged(state.copyWith(roomNumber: v)),
            decoration: _decoration(
              ScheduleInterviewData.roomHint,
              prefix: Icons.meeting_room_outlined,
            ),
          ),
          const SizedBox(height: 12),
          TextField(
            controller: buildingController,
            onChanged: (v) => onChanged(state.copyWith(building: v)),
            decoration: _decoration(
              ScheduleInterviewData.buildingHint,
              prefix: Icons.apartment_outlined,
            ),
          ),
          const SizedBox(height: 12),
          TextField(
            controller: addressController,
            onChanged: (v) => onChanged(state.copyWith(address: v)),
            decoration: _decoration(
              ScheduleInterviewData.addressHint,
              prefix: Icons.location_on_outlined,
            ),
          ),
          const SizedBox(height: 14),
          ClipRRect(
            borderRadius: BorderRadius.circular(16),
            child: Container(
              height: 140,
              width: double.infinity,
              decoration: BoxDecoration(
                color: AppColors.primary.withValues(alpha: 0.06),
                border: Border.all(color: AppColors.borderLight),
                borderRadius: BorderRadius.circular(16),
              ),
              child: Stack(
                children: [
                  Positioned.fill(
                    child: CustomPaint(
                      painter: _MapGridPainter(),
                    ),
                  ),
                  Center(
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Container(
                          padding: const EdgeInsets.all(10),
                          decoration: BoxDecoration(
                            color: AppColors.primary.withValues(alpha: 0.12),
                            shape: BoxShape.circle,
                          ),
                          child: const Icon(
                            Icons.map_outlined,
                            color: AppColors.primary,
                            size: 28,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          'Google Maps Preview',
                          style: Theme.of(context).textTheme.bodySmall?.copyWith(
                                fontWeight: FontWeight.w600,
                                color: AppColors.textGrey,
                              ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ],
    );
  }
}

class _MapGridPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = AppColors.borderLight
      ..strokeWidth = 1;
    const step = 24.0;
    for (var x = 0.0; x < size.width; x += step) {
      canvas.drawLine(Offset(x, 0), Offset(x, size.height), paint);
    }
    for (var y = 0.0; y < size.height; y += step) {
      canvas.drawLine(Offset(0, y), Offset(size.width, y), paint);
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
