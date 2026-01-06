import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:intl/intl.dart';
import 'package:snapcalls_app/core/core.dart';
import 'package:snapcalls_app/cubits/scheduled_cubit/scheduled_cubit.dart';
import 'package:snapcalls_app/cubits/scheduled_cubit/scheduled_state.dart';
import 'package:snapcalls_app/generated/l10n.dart';
import 'package:toastification/toastification.dart';

class ScheduleCallDialog extends StatefulWidget {

  const ScheduleCallDialog({
    required this.receiverId, super.key,
  });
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
        title: S.of(context).error,
        description: S.of(context).pleaseFillAllFields,
        type: ToastificationType.error,
      );
      return;
    }

    final callDateTime = _formatDateTimeForServer();
    if (callDateTime.isEmpty) {
      context.defaultSnackBar(
        title: S.of(context).error,
        description: 'Please select both date and time',
        type: ToastificationType.error,
      );
      return;
    }

    final durationMinutes = int.tryParse(_durationController.text);
    if (durationMinutes == null || durationMinutes <= 0) {
      context.defaultSnackBar(
        title: S.of(context).error,
        description: 'Please enter a valid duration',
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
        state.when(
          initial: () {},
          loading: () {},
          loaded: (scheduledCalls, hasReachedMax, currentPage) {},
          error: (message) {},
          addScheduleInitial: () {},
          addScheduleLoading: () {},
          addScheduleSuccess: (response) {
            context.defaultSnackBar(
              title: S.of(context).ErrorHandler_success,
              description: 'Call scheduled successfully',
              type: ToastificationType.success,
            );
            Navigator.pop(context, true);
          },
          addScheduleError: (message) {
            context.defaultSnackBar(
              title: S.of(context).error,
              description: message,
              type: ToastificationType.error,
            );
          },
          acceptCallLoading: () {},
          acceptCallSuccess: () {},
          acceptCallError: (message) {},
          rejectCallLoading: () {},
          rejectCallSuccess: () {},
          rejectCallError: (message) {},
          updateDurationLoading: () {},
          updateDurationSuccess: () {},
          updateDurationError: (message) {},
          cancelCallLoading: () {},
          cancelCallSuccess: () {},
          cancelCallError: (message) {},
          getCallDetailsLoading: () {},
          getCallDetailsSuccess: (call) {},
          getCallDetailsError: (message) {},
          calendarLoading: () {},
          calendarSuccess: (calendar) {},
          calendarError: (message) {},
        );
      },
      child: Dialog(
        backgroundColor: Colors.white,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20.r)),
        child: Padding(
          padding: EdgeInsets.all(20.r),
          child: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Text(
                  S.of(context).scheduleCall,
                  style: TextStyle(
                    fontSize: 18.sp,
                    fontWeight: FontWeight.bold,
                    color: AppColors.primaryColor,
                  ),
                ),
                SizedBox(height: 20.h),

                // Toggle Buttons
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    _buildTypeButton("فيديو", 2),
                    SizedBox(width: 8.w),
                    _buildTypeButton("مكالمة صوتية", 1),
                  ],
                ),
                SizedBox(height: 20.h),

                // Time Field
                GestureDetector(
                  onTap: _pickTime,
                  child: AbsorbPointer(
                    child: CustomFormField(
                      controller: _timeController,
                      hintText: "الوقت",
                      fillColor: Colors.white,
                      borderColor: Colors.grey.shade400,
                      suffixIcon: const Icon(Icons.access_time, color: Colors.grey),
                      stream: const Stream.empty(),
                      onChanged: (v) {},
                    ),
                  ),
                ),
                SizedBox(height: 12.h),

                // Date Field
                GestureDetector(
                  onTap: _pickDate,
                  child: AbsorbPointer(
                    child: CustomFormField(
                      controller: _dateController,
                      hintText: "التاريخ",
                      fillColor: Colors.white,
                      borderColor: Colors.grey.shade400,
                      suffixIcon: const Icon(Icons.calendar_today_outlined, color: Colors.grey),
                      stream: const Stream.empty(),
                      onChanged: (v) {},
                    ),
                  ),
                ),
                SizedBox(height: 12.h),

                // Duration Field
                CustomFormField(
                  controller: _durationController,
                  hintText: "مدة المكالمة",
                  fillColor: Colors.white,
                  borderColor: Colors.grey.shade400,
                  suffixIcon: const Icon(Icons.timer_outlined, color: Colors.grey),
                  keyboardType: TextInputType.number,
                  stream: const Stream.empty(),
                  onChanged: (v) {},
                ),
                SizedBox(height: 12.h),

                // Reason Field
                Container(
                  height: 120.h,
                  decoration: BoxDecoration(
                    border: Border.all(color: Colors.grey.shade400),
                    borderRadius: BorderRadius.circular(12.r),
                  ),
                  child: TextField(
                    controller: _reasonController,
                    textAlign: TextAlign.right,
                    maxLines: 5,
                    decoration: InputDecoration(
                      hintText: "سبب الاتصال",
                      border: InputBorder.none,
                      contentPadding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
                      hintStyle: TextStyle(color: Colors.grey.shade300),
                    ),
                  ),
                ),

                SizedBox(height: 20.h),
                BlocBuilder<ScheduledCubit, ScheduledState>(
                  builder: (context, state) {
                    final isLoading = state.maybeWhen(
                      addScheduleLoading: () => true,
                      orElse: () => false,
                    );

                    return Row(
                      children: [
                        Expanded(
                          child: OutlinedButton(
                            onPressed: isLoading ? null : _scheduleCall,
                            style: ElevatedButton.styleFrom(
                              backgroundColor: AppColors.primaryColor,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(12.r),
                              ),
                              padding: EdgeInsets.symmetric(vertical: 12.h),
                            ),
                            child: isLoading
                                ? SizedBox(
                                    height: 20.h,
                                    width: 20.w,
                                    child: const CircularProgressIndicator(
                                      strokeWidth: 2,
                                      color: Colors.white,
                                    ),
                                  )
                                : Text(
                                    "تأكيد",
                                    style: TextStyle(
                                      color: Colors.white,
                                      fontWeight: FontWeight.bold,
                                      fontSize: 14.sp,
                                    ),
                                  ),
                          ),
                        ),
                        SizedBox(width: 12.w),
                        Expanded(
                          child: OutlinedButton(
                            onPressed: isLoading
                                ? null
                                : () => Navigator.pop(context),
                            style: OutlinedButton.styleFrom(
                              side: BorderSide(color: Colors.grey.shade300),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(12.r),
                              ),
                              padding: EdgeInsets.symmetric(vertical: 12.h),
                            ),
                            child: Text(
                              "الغاء",
                              style: TextStyle(
                                color: Colors.grey,
                                fontSize: 14.sp,
                              ),
                            ),
                          ),
                        ),
                      ],
                    );
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildTypeButton(String label, int index) {
    final isSelected = selectedType == index;
    return GestureDetector(
      onTap: () {
        setState(() {
          selectedType = index;
        });
      },
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h),
        decoration: BoxDecoration(
          color: isSelected ? AppColors.primaryColor : Colors.white,
          border: Border.all(color: AppColors.primaryColor),
          borderRadius: BorderRadius.circular(12.r),
        ),
        child: Text(
          label,
          style: TextStyle(
            color: isSelected ? Colors.white : AppColors.primaryColor,
            fontWeight: FontWeight.bold,
            fontSize: 12.sp,
          ),
        ),
      ),
    );
  }
}
