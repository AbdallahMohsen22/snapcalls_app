import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:snapcalls_app/core/core.dart';
import 'package:snapcalls_app/core/extensions/localization_extension.dart';

/// What the caller picked in [CallStartOptionsDialog].
class CallStartOptions {
  const CallStartOptions({
    required this.type,
    required this.duration,
    this.reason,
  });

  /// `'audio'` or `'video'`.
  final String type;

  /// `'open'` for an unlimited call, or the chosen duration in minutes as a
  /// plain integer string (e.g. `'15'`) - matches `call/start`'s existing
  /// `duration: 'open'` contract; a fixed-minutes value isn't documented
  /// anywhere the app can confirm, so this is the most natural reading of
  /// that field and should be verified against real backend behavior.
  final String duration;

  /// Optional reason, shown to the receiver before they answer.
  final String? reason;
}

/// Lets the caller choose call type (audio/video) and duration (open-ended
/// or a fixed number of minutes) before a call actually starts, instead of
/// every "call" button silently hardcoding `type` and defaulting to `open`.
class CallStartOptionsDialog extends StatefulWidget {
  const CallStartOptionsDialog({
    required this.receiverName,
    this.initialType = 'audio',
    this.initialReason,
    this.initialDurationMinutes,
    super.key,
  });

  final String receiverName;
  final String initialType;

  /// Pre-fills the reason (e.g. a scheduled call's reason).
  final String? initialReason;

  /// Pre-selects a fixed duration (e.g. a scheduled call's agreed length);
  /// null starts on "Open".
  final int? initialDurationMinutes;

  /// Shows the dialog and returns the chosen options, or null if the user
  /// cancelled/dismissed it.
  static Future<CallStartOptions?> show(
    BuildContext context, {
    required String receiverName,
    String initialType = 'audio',
    String? initialReason,
    int? initialDurationMinutes,
  }) {
    return showDialog<CallStartOptions>(
      context: context,
      builder: (_) => CallStartOptionsDialog(
        receiverName: receiverName,
        initialType: initialType,
        initialReason: initialReason,
        initialDurationMinutes: initialDurationMinutes,
      ),
    );
  }

  @override
  State<CallStartOptionsDialog> createState() => _CallStartOptionsDialogState();
}

class _CallStartOptionsDialogState extends State<CallStartOptionsDialog> {
  late String _type = widget.initialType;
  late bool _isOpenDuration = (widget.initialDurationMinutes ?? 0) <= 0;
  late final TextEditingController _minutesController = TextEditingController(
    text: _isOpenDuration ? null : '${widget.initialDurationMinutes}',
  );
  late final TextEditingController _reasonController = TextEditingController(
    text: widget.initialReason,
  );
  String? _durationError;

  @override
  void dispose() {
    _minutesController.dispose();
    _reasonController.dispose();
    super.dispose();
  }

  String? get _reason {
    final text = _reasonController.text.trim();
    return text.isEmpty ? null : text;
  }

  void _confirm() {
    if (_isOpenDuration) {
      Navigator.of(
        context,
      ).pop(CallStartOptions(type: _type, duration: 'open', reason: _reason));
      return;
    }

    final minutes = int.tryParse(_minutesController.text.trim());
    if (minutes == null || minutes <= 0) {
      setState(() => _durationError = context.tr.enterValidDuration);
      return;
    }

    Navigator.of(context).pop(
      CallStartOptions(
        type: _type,
        duration: minutes.toString(),
        reason: _reason,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return AppDialog(
      title: context.tr.startCall,
      subtitle: context.tr.callWithName(widget.receiverName),
      icon: Icon(Icons.call_rounded, color: AppColors.primaryColor, size: 20.r),
      actions: AppDialogActions(
        confirmLabel: context.tr.startCall,
        onConfirm: _confirm,
        cancelLabel: context.tr.cancel,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          AppFieldLabel(context.tr.callTypeLabel),
          SizedBox(height: 8.h),
          Row(
            children: [
              Expanded(
                child: _OptionCard(
                  icon: Icons.call_rounded,
                  label: context.tr.audioType,
                  selected: _type == 'audio',
                  onTap: () => setState(() => _type = 'audio'),
                ),
              ),
              SizedBox(width: 10.w),
              Expanded(
                child: _OptionCard(
                  icon: Icons.videocam_rounded,
                  label: context.tr.video,
                  selected: _type == 'video',
                  onTap: () => setState(() => _type = 'video'),
                ),
              ),
            ],
          ),
          SizedBox(height: 18.h),
          AppFieldLabel(context.tr.callDuration),
          SizedBox(height: 8.h),
          Row(
            children: [
              Expanded(
                child: _OptionCard(
                  icon: Icons.all_inclusive_rounded,
                  label: context.tr.openEndedCall,
                  selected: _isOpenDuration,
                  onTap: () => setState(() {
                    _isOpenDuration = true;
                    _durationError = null;
                  }),
                ),
              ),
              SizedBox(width: 10.w),
              Expanded(
                child: _OptionCard(
                  icon: Icons.timer_outlined,
                  label: context.tr.customDuration,
                  selected: !_isOpenDuration,
                  onTap: () => setState(() => _isOpenDuration = false),
                ),
              ),
            ],
          ),
          AnimatedSize(
            duration: const Duration(milliseconds: 200),
            curve: Curves.easeOut,
            alignment: Alignment.topCenter,
            child: _isOpenDuration
                ? const SizedBox(width: double.infinity)
                : Padding(
                    padding: EdgeInsets.only(top: 12.h),
                    child: CustomFormField(
                      controller: _minutesController,
                      hintText: context.tr.enterDurationMinutes,
                      suffixIcon: Padding(
                        padding: EdgeInsets.symmetric(horizontal: 12.w),
                        child: Center(
                          widthFactor: 1,
                          child: Text(
                            context.tr.minutesUnit,
                            style: CustomTextStyle.kTextStyleF13.copyWith(
                              color: AppColors.textMuted,
                            ),
                          ),
                        ),
                      ),
                      keyboardType: TextInputType.number,
                      formatters: [FilteringTextInputFormatter.digitsOnly],
                      autofocus: widget.initialDurationMinutes == null,
                      onChanged: (_) {
                        if (_durationError != null) {
                          setState(() => _durationError = null);
                        }
                      },
                    ),
                  ),
          ),
          if (_durationError != null) ...[
            SizedBox(height: 6.h),
            Text(
              _durationError!,
              style: CustomTextStyle.kTextStyleF12.copyWith(
                color: AppColors.errorColor,
              ),
            ),
          ],
          SizedBox(height: 18.h),
          AppFieldLabel(context.tr.callReasonOptionalLabel),
          SizedBox(height: 8.h),
          CustomFormField(
            controller: _reasonController,
            hintText: context.tr.callReasonHint,
            maxLength: 120,
            maxLines: 2,
            minLines: 1,
            preIcon: const Icon(Icons.description_outlined),
            textCapitalization: TextCapitalization.sentences,
          ),
        ],
      ),
    );
  }
}

class _OptionCard extends StatelessWidget {
  const _OptionCard({
    required this.icon,
    required this.label,
    required this.selected,
    required this.onTap,
  });

  final IconData icon;
  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(Dimensions.r12),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 150),
        padding: EdgeInsets.symmetric(vertical: 12.h),
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: selected ? AppColors.primaryColor : AppColors.card,
          border: Border.all(
            color: selected ? AppColors.primaryColor : AppColors.cardBorder,
          ),
          borderRadius: BorderRadius.circular(Dimensions.r12),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              icon,
              size: 20.sp,
              color: selected
                  ? AppColors.primaryWhite
                  : AppColors.grey.shade500,
            ),
            SizedBox(height: 4.h),
            Text(
              label,
              style: CustomTextStyle.kTextStyleF13.copyWith(
                color: selected
                    ? AppColors.primaryWhite
                    : AppColors.textSecondary,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
