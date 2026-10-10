import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:snapcalls_app/core/core.dart';
import 'package:snapcalls_app/core/extensions/localization_extension.dart';

class ServiceNotesDialog extends StatefulWidget {
  const ServiceNotesDialog({super.key});

  @override
  State<ServiceNotesDialog> createState() => _ServiceNotesDialogState();
}

class _ServiceNotesDialogState extends State<ServiceNotesDialog> {
  final _controller = TextEditingController();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AppDialog(
      title: 'حدد بيانات مركبتك',
      icon: Icon(
        Icons.directions_car_filled_outlined,
        color: AppColors.primaryColor,
        size: 20.r,
      ),
      actions: AppDialogActions(
        confirmLabel: context.tr.confirm,
        onConfirm: () => Navigator.pop(context, _controller.text.trim()),
        cancelLabel: context.tr.cancel,
        onCancel: () => Navigator.pop(context),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            'اكتب الخدمة المطلوبة',
            style: CustomTextStyle.kTextStyleF14.copyWith(
              color: AppColors.textMuted,
            ),
          ),
          SizedBox(height: 10.h),
          CustomFormField(
            controller: _controller,
            maxLines: 5,
            hintText: context.tr.notes,
            keyboardType: TextInputType.multiline,
            textCapitalization: TextCapitalization.sentences,
          ),
        ],
      ),
    );
  }
}
