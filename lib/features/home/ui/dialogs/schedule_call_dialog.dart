import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:intl/intl.dart';
import 'package:snapcalls_app/core/core.dart';
import 'package:snapcalls_app/core/extensions/localization_extension.dart';
import 'package:snapcalls_app/cubits/scheduled_cubit/scheduled_cubit.dart';
import 'package:snapcalls_app/cubits/scheduled_cubit/scheduled_state.dart';
import 'package:toastification/toastification.dart';

class ScheduleCallDialog extends StatefulWidget {
  const ScheduleCallDialog({required this.receiverId, super.key});
  final int receiverId;

  @override
  State<ScheduleCallDialog> createState() => _ScheduleCallDialogState();
}

class _ScheduleCallDialogState extends State<ScheduleCallDialog> {
  int selectedType = 1; // 1: audio, 2: video (Default Audio)
  final TextEditingController _dateController = TextEditingController();
  final TextEditingController _timeController = TextEditingController();
  final TextEditingController _durationController = TextEditingController();
  final TextEditingController _reasonController = TextEditingController();

  DateTime? _selectedDate;
  TimeOfDay? _selectedTime;

  @override
  void dispose() {
    _dateController.dispose();
    _timeController.dispose();
    _durationController.dispose();
    _reasonController.dispose();
    super.dispose();
  }

  Future<void> _pickDate() async {
    final now = DateTime.now();
    final picked = await showDatePicker(
      context: context,
      initialDate: now,
      firstDate: now,
      lastDate: now.add(const Duration(days: 365 * 5)),
    );
    if (picked != null) {
      setState(() {
        _selectedDate = picked;
        _dateController.text = DateFormat('yyyy-MM-dd').format(picked);
      });
    }
  }

  Future<void> _pickTime() async {
    final picked = await showTimePicker(
      context: context,
      initialTime: TimeOfDay.now(),
    );
    if (picked != null) {
      setState(() {
        _selectedTime = picked;
        _timeController.text =
            "${picked.hour.toString().padLeft(2, '0')}:${picked.minute.toString().padLeft(2, '0')}";
      });
    }
  }

  String _formatDateTimeForServer() {
    if (_selectedDate == null || _selectedTime == null) return '';

    final year = _selectedDate!.year.toString();
    final month = _selectedDate!.month.toString().padLeft(2, '0');
    final day = _selectedDate!.day.toString().padLeft(2, '0');
    final hour = _selectedTime!.hour.toString().padLeft(2, '0');
    final minute = _selectedTime!.minute.toString().padLeft(2, '0');

    return '$year-$month-$day $hour:$minute';
  }

  void _scheduleCall() {
    if (_dateController.text.isEmpty ||
        _timeController.text.isEmpty ||
        _durationController.text.isEmpty ||
        _reasonController.text.isEmpty) {
      context.defaultSnackBar(
        title: context.tr.error,
        description: context.tr.pleaseFillAllFields,
        type: ToastificationType.error,
      );
      return;
    }

    final callDateTime = _formatDateTimeForServer();
    if (callDateTime.isEmpty) {
      context.defaultSnackBar(
        title: context.tr.error,
        description: context.tr.pleaseFillAllFields,
        type: ToastificationType.error,
      );
      return;
    }

    final durationMinutes = int.tryParse(_durationController.text);
    if (durationMinutes == null || durationMinutes <= 0) {
      context.defaultSnackBar(
        title: context.tr.error,
        description: context.tr.pleaseFillAllFields,
        type: ToastificationType.error,
      );
      return;
    }

    final type = selectedType == 1 ? 'audio' : 'video';

    context.read<ScheduledCubit>().scheduleCall(
      receiverId: widget.receiverId,
      callDateTime: callDateTime,
      durationMinutes: durationMinutes,
      type: type,
      reason: _reasonController.text.trim(),
    );
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<ScheduledCubit, ScheduledState>(
      listener: (context, state) {
        state.maybeWhen(
          addScheduleSuccess: (response) {
            context.defaultSnackBar(
              title: context.tr.ErrorHandler_success,
              description: context.tr.scheduleCall,
              type: ToastificationType.success,
            );
            Navigator.pop(context, true);
          },
          addScheduleError: (message) {
            context.defaultSnackBar(
              title: context.tr.error,
              description: message,
              type: ToastificationType.error,
            );
          },
          orElse: () {},
        );
      },
      child: BlocBuilder<ScheduledCubit, ScheduledState>(
        builder: (context, state) {
          final isLoading = state.maybeWhen(
            addScheduleLoading: () => true,
            orElse: () => false,
          );

          return AppDialog(
            title: context.tr.scheduleCall,
            icon: Icon(
              Icons.event_available_outlined,
              color: AppColors.primaryColor,
              size: 20.r,
            ),
            actions: AppDialogActions(
              confirmLabel: context.tr.confirm,
              onConfirm: isLoading ? null : _scheduleCall,
              cancelLabel: context.tr.cancel,
              onCancel: isLoading ? null : () => Navigator.pop(context),
              isLoading: isLoading,
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                // Call type toggle
                Row(
                  children: [
                    Expanded(child: _buildTypeButton(context.tr.voiceCall, 1)),
                    SizedBox(width: 8.w),
                    Expanded(child: _buildTypeButton(context.tr.video, 2)),
                  ],
                ),
                SizedBox(height: 16.h),

                Tooltip(
                  message: context.tr.time,
                  child: GestureDetector(
                    onTap: _pickTime,
                    child: AbsorbPointer(
                      child: CustomFormField(
                        controller: _timeController,
                        hintText: context.tr.time,
                        suffixIcon: Icon(
                          Icons.access_time,
                          color: AppColors.textMuted,
                        ),
                        stream: const Stream.empty(),
                        onChanged: (v) {},
                      ),
                    ),
                  ),
                ),
                SizedBox(height: 12.h),

                Tooltip(
                  message: context.tr.date,
                  child: GestureDetector(
                    onTap: _pickDate,
                    child: AbsorbPointer(
                      child: CustomFormField(
                        controller: _dateController,
                        hintText: context.tr.date,
                        suffixIcon: Icon(
                          Icons.calendar_today_outlined,
                          color: AppColors.textMuted,
                        ),
                        stream: const Stream.empty(),
                        onChanged: (v) {},
                      ),
                    ),
                  ),
                ),
                SizedBox(height: 12.h),

                CustomFormField(
                  controller: _durationController,
                  hintText: context.tr.callDuration,
                  suffixIcon: Icon(
                    Icons.timer_outlined,
                    color: AppColors.textMuted,
                  ),
                  keyboardType: TextInputType.number,
                  stream: const Stream.empty(),
                  onChanged: (v) {},
                ),
                SizedBox(height: 12.h),

                CustomFormField(
                  controller: _reasonController,
                  hintText: context.tr.reasonForCall,
                  maxLines: 4,
                  stream: const Stream.empty(),
                  onChanged: (v) {},
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _buildTypeButton(String label, int index) {
    final isSelected = selectedType == index;
    return Tooltip(
      message: label,
      child: GestureDetector(
        onTap: () {
          setState(() {
            selectedType = index;
          });
        },
        child: Container(
          padding: EdgeInsets.symmetric(vertical: 10.h),
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: isSelected ? AppColors.primaryColor : AppColors.primaryWhite,
            border: Border.all(
              color: isSelected
                  ? AppColors.primaryColor
                  : AppColors.borderStrong,
            ),
            borderRadius: BorderRadius.circular(Dimensions.r12),
          ),
          child: Text(
            label,
            style: CustomTextStyle.kTextStyleF13.copyWith(
              color: isSelected
                  ? AppColors.primaryWhite
                  : AppColors.primaryColor,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
      ),
    );
  }
}
