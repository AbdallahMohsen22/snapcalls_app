import 'package:snapcalls_app/core/extensions/localization_extension.dart';
import 'package:snapcalls_app/core/helpers/app_helper.dart';
import 'package:snapcalls_app/core/shared/widgets/custom_text_time.dart';
import 'package:snapcalls_app/core/theme/app_colors.dart';
import 'package:snapcalls_app/core/theme/app_text_styles.dart';
import 'package:snapcalls_app/core/shared/widgets/custom_text_date.dart';
import 'package:snapcalls_app/features/booking/ui/widgets/schedule_input_field.dart';
import 'package:snapcalls_app/generated/assets.dart';
import 'package:snapcalls_app/generated/l10n.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:intl/intl.dart';

class RequestScheduleSection extends StatefulWidget {
  const RequestScheduleSection({super.key});

  @override
  State<RequestScheduleSection> createState() => _RequestScheduleSectionState();
}

class _RequestScheduleSectionState extends State<RequestScheduleSection> {
  DateTime? selectedDate;
  TimeOfDay? selectedTime;
  final TextEditingController _dateController = TextEditingController();
  final TextEditingController _timeController = TextEditingController();

  final _startDateCtrl = TextEditingController();
  final _startTimeCtrl = TextEditingController();

  final _startDateFocusNode = FocusNode();
  final _startTimeFocusNode = FocusNode();

  // Date formatting
  final _dateFmtUI = DateFormat('yMMMd');
  DateTime? _selectedStartDate;
  TimeOfDay? _selectedStartTime;

  // Format date and time for server: "2025-09-24 12:30"
  String? _formatDateTimeForServer() {
    if (_selectedStartDate == null || _selectedStartTime == null) return null;

    final year = _selectedStartDate!.year.toString();
    final month = _selectedStartDate!.month.toString().padLeft(2, '0');
    final day = _selectedStartDate!.day.toString().padLeft(2, '0');
    final hour = _selectedStartTime!.hour.toString().padLeft(2, '0');
    final minute = _selectedStartTime!.minute.toString().padLeft(2, '0');

    return '$year-$month-$day $hour:$minute';
  }

  Future<void> _pickDate() async {
    final now = DateTime.now();
    final picked = await showDatePicker(
      context: context,
      initialDate: now,
      firstDate: now,
      lastDate: now.add(const Duration(days: 365 * 5)),
    );
    FocusScope.of(context).unfocus();
    if (picked != null) {
      setState(() {
        _selectedStartDate = picked;
        _startDateCtrl.text = _dateFmtUI.format(picked);
        _updateDateTimeDisplay();
      });
    }
  }

  Future<void> _pickTime() async {
    final t = await showTimePicker(
      context: context,
      initialTime: TimeOfDay.now(),
    );
    if (t != null) {
      setState(() {
        _selectedStartTime = t;
        _startTimeCtrl.text =
            "${t.hour.toString().padLeft(2, '0')}:${t.minute.toString().padLeft(2, '0')}";
        _updateDateTimeDisplay();
      });
    }
  }

  void _updateDateTimeDisplay() {
    if (_selectedStartDate != null && _selectedStartTime != null) {
      // Update the display text if needed
      final dateTime = DateTime(
        _selectedStartDate!.year,
        _selectedStartDate!.month,
        _selectedStartDate!.day,
        _selectedStartTime!.hour,
        _selectedStartTime!.minute,
      );
      // You can update a display field here if needed
    }
  }

  @override
  void dispose() {
    _dateController.dispose();
    _timeController.dispose();

    _startDateCtrl.dispose();
    _startTimeCtrl.dispose();

    _startDateFocusNode.dispose();
    _startTimeFocusNode.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          context.tr.requestSchedule,
          style: CustomTextStyle.kTextStyleF14.copyWith(
            fontWeight: FontWeight.w400,
          ),
        ),
        SizedBox(height: 20.h),
        // Date Picker
        Row(
          children: [
            Expanded(
              child: GestureDetector(
                onTap: _pickDate,
                child: AbsorbPointer(
                  child: CustomTextDate(
                    title: "تاريخ البدء",
                    label: "تاريخ البدء",
                    controller: _startDateCtrl,
                    enabled: false,
                    showCursor: false,
                  ),
                ),
              ),
            ),
          ],
        ),
        SizedBox(height: 15.h),

        // Time Picker
        Row(
          children: [
            Expanded(
              child: GestureDetector(
                onTap: _pickTime,
                child: AbsorbPointer(
                  child: CustomTextTime(
                    title: "وقت البدء ",
                    label: "وقت البدء ",
                    controller: _startTimeCtrl,
                    enabled: false,
                    showCursor: false,
                  ),
                ),
              ),
            ),
          ],
        ),
        SizedBox(height: 30.h),
      ],
    );
  }
}
