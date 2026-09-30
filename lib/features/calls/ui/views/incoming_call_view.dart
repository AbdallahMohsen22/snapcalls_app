import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:snapcalls_app/core/core.dart';
import 'package:snapcalls_app/core/extensions/localization_extension.dart';
import 'package:snapcalls_app/cubits/calls_cubit/calls_cubit.dart';
import 'package:snapcalls_app/cubits/calls_cubit/calls_state.dart'
    as calls_state;
import 'package:snapcalls_app/features/calls/data/models/call_session_response_model.dart';
import 'package:snapcalls_app/features/calls/ui/widgets/call_action_button.dart';
import 'package:snapcalls_app/features/calls/ui/widgets/call_avatar_ring.dart';
import 'package:snapcalls_app/features/calls/ui/widgets/call_duration_limit_pill.dart';
import 'package:snapcalls_app/features/calls/ui/widgets/call_duration_ring.dart';
import 'package:snapcalls_app/features/calls/ui/widgets/call_reason_card.dart';
import 'package:snapcalls_app/features/calls/ui/widgets/call_theme.dart';
import 'package:snapcalls_app/features/calls/ui/widgets/snap_calls_brand_header.dart';

/// The receiver's ringing screen — shown when an incoming call is pushed
/// via FCM (see [CallsCubit.receiveIncomingCall]). Does not join the Agora
/// channel until the user taps Accept.
///
/// Purely presentational: the ringtone and every state transition (answer
/// success/error, the caller cancelling) are owned by [CallsCubit] and
/// reacted to here via [BlocListener] - this widget holds no lifecycle-bound
/// state of its own, so it's a [StatelessWidget].
class IncomingCallView extends StatelessWidget {
  const IncomingCallView({required this.callSession, super.key});

  final CallSessionResponseModel callSession;

  void _accept(BuildContext context) {
    context.read<CallsCubit>().answerCallSession(callSession.id);
  }

  void _reject(BuildContext context) {
    context.read<CallsCubit>().endCallSession(callSession.id);
    _dismiss(context);
  }

  void _dismiss(BuildContext context) {
    Navigator.of(
      context,
    ).pushNamedAndRemoveUntil(bottomNavBarPageRoute, (route) => false);
  }

  @override
  Widget build(BuildContext context) {
    final caller = callSession.caller;
    final name = caller?.name.trim();
    final avatar = caller?.resolvedAvatarUrl ?? '';
    // No fixed-duration field is available on the call session response
    // yet, so the duration-limit pill is omitted until the backend
    // provides one (e.g. cross-referencing a scheduled call's duration).
    const int? durationMinutes = null;

    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, result) {
        if (didPop) return;
        // Treat the system back gesture/button as a reject rather than
        // letting the screen close without resolving the call.
        _reject(context);
      },
      child: BlocListener<CallsCubit, calls_state.CallsState>(
        listener: (context, state) {
          // Navigation on answerCallSuccess is handled by the single
          // app-root listener (material_app.dart) - it also has to cover
          // the case where this screen was never shown at all (answered
          // natively via iOS CallKit while the app was killed), so a local
          // listener here would either double-navigate or be redundant.
          state.maybeWhen(
            answerCallError: (message) {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text(message), backgroundColor: Colors.red),
              );
            },
            remoteCallEnded: (sessionId) {
              // The caller cancelled before we answered/rejected.
              if (sessionId != callSession.id) return;
              _dismiss(context);
            },
            orElse: () {},
          );
        },
        child: Scaffold(
          backgroundColor: CallTheme.background,
          body: SafeArea(
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 24.w),
              child: Column(
                children: [
                  SizedBox(height: 12.h),
                  const SnapCallsBrandHeader(),
                  SizedBox(height: 40.h),
                  CallAvatarRing(avatarUrl: avatar, active: true),
                  SizedBox(height: 20.h),
                  Text(
                    (name == null || name.isEmpty)
                        ? context.tr.defaultUserName
                        : name,
                    textAlign: TextAlign.center,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      color: CallTheme.textPrimary,
                      fontSize: 22.sp,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const CallReasonCard(reason: null),
                  if (durationMinutes != null)
                    CallDurationLimitPill(minutes: durationMinutes),
                  SizedBox(height: 28.h),
                  CallDurationRing(
                    label: context.tr.durationShort,
                    value: '00:00',
                    glow: true,
                  ),
                  const Spacer(),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      CallCircleActionButton(
                        icon: Icons.call_end_rounded,
                        label: context.tr.reject,
                        color: CallTheme.reject,
                        onTap: () => _reject(context),
                      ),
                      CallCircleActionButton(
                        icon: Icons.call_rounded,
                        label: context.tr.accept,
                        color: CallTheme.accept,
                        onTap: () => _accept(context),
                      ),
                    ],
                  ),
                  SizedBox(height: 32.h),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
