import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:snapcalls_app/core/core.dart';
import 'package:snapcalls_app/core/extensions/localization_extension.dart';
import 'package:snapcalls_app/cubits/calls_cubit/calls_cubit.dart';
import 'package:snapcalls_app/cubits/calls_cubit/calls_state.dart'
    as calls_state;
import 'package:snapcalls_app/features/calls/data/incoming_call_details_resolver.dart';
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
class IncomingCallView extends StatefulWidget {
  const IncomingCallView({required this.callSession, super.key});

  final CallSessionResponseModel callSession;

  @override
  State<IncomingCallView> createState() => _IncomingCallViewState();
}

class _IncomingCallViewState extends State<IncomingCallView> {
  /// The push data, enriched with the call reason once it's looked up.
  late CallSessionResponseModel callSession = widget.callSession;

  @override
  void initState() {
    super.initState();
    _resolveMissingDetails();
  }

  /// The incoming-call push doesn't carry the reason yet, so fetch it (from
  /// the call / its scheduled call) while the phone is already ringing.
  Future<void> _resolveMissingDetails() async {
    final resolved = await IncomingCallDetailsResolver.resolve(callSession);
    if (!mounted || identical(resolved, callSession)) return;
    setState(() => callSession = resolved);
    final session = resolved.session;
    if (session != null) {
      context.read<CallsCubit>().updateIncomingDetails(session);
    }
  }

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
    // From the incoming-call push: `duration` ('open' or minutes) and the
    // optional `reason` the caller typed.
    final durationMinutes = callSession.durationLimitMinutes;
    final reason = callSession.reason;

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
              context.showErrorSnackBar(message);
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
            child: LayoutBuilder(
              builder: (context, constraints) {
                // Fit the screen on any phone: spacing scales with the
                // available height, short screens (or large system fonts)
                // switch to smaller avatar/ring sizes, and if it still
                // doesn't fit, the content scrolls instead of overflowing.
                final height = constraints.maxHeight;
                final textScale = MediaQuery.textScalerOf(context).scale(1);
                final compact = height < 700 || textScale > 1.15;
                double gap(double fraction, double max) =>
                    (height * fraction).clamp(8.0, max);

                return SingleChildScrollView(
                  child: ConstrainedBox(
                    constraints: BoxConstraints(minHeight: height),
                    child: IntrinsicHeight(
                      child: Padding(
                        padding: EdgeInsets.symmetric(horizontal: 24.w),
                        child: _buildContent(
                          context,
                          name: name,
                          avatar: avatar,
                          reason: reason,
                          durationMinutes: durationMinutes,
                          compact: compact,
                          gap: gap,
                        ),
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildContent(
    BuildContext context, {
    required String? name,
    required String avatar,
    required String? reason,
    required int? durationMinutes,
    required bool compact,
    required double Function(double fraction, double max) gap,
  }) {
    return Column(
      children: [
        SizedBox(height: gap(0.015, 12)),
        const SnapCallsBrandHeader(),
        SizedBox(height: gap(0.04, 40)),
        CallAvatarRing(
          avatarUrl: avatar,
          active: true,
          size: compact ? 92 : 120,
        ),
        SizedBox(height: gap(0.02, 20)),
        Text(
          (name == null || name.isEmpty) ? context.tr.defaultUserName : name,
          textAlign: TextAlign.center,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: TextStyle(
            color: CallTheme.textPrimary,
            fontSize: 22.sp,
            fontWeight: FontWeight.w700,
          ),
        ),
        // The reason may arrive a moment after the screen opens
        // (looked up from the call / its schedule): ease it in.
        AnimatedSize(
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeOut,
          child: CallReasonCard(reason: reason),
        ),
        CallDurationLimitPill(minutes: durationMinutes),
        SizedBox(height: gap(0.03, 28)),
        // The agreed length (e.g. 03:00), or "Open" for an
        // open-ended call - not a stopwatch, which would always
        // read 00:00 while ringing.
        CallDurationRing(
          label: context.tr.durationShort,
          value: durationMinutes == null
              ? context.tr.openEndedCall
              : '${durationMinutes.toString().padLeft(2, '0')}:00',
          glow: true,
          size: compact ? 118 : 150,
        ),
        // Pushes the buttons to the bottom when there's room;
        // keeps a minimum gap when there isn't.
        const Spacer(),
        SizedBox(height: gap(0.02, 16)),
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
        SizedBox(height: gap(0.035, 32)),
      ],
    );
  }
}
