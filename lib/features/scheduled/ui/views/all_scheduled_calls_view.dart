import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:skeletonizer/skeletonizer.dart';
import 'package:snapcalls_app/core/core.dart';
import 'package:snapcalls_app/core/dependency_injection/injector.dart';
import 'package:snapcalls_app/core/extensions/localization_extension.dart';
import 'package:snapcalls_app/cubits/scheduled_cubit/scheduled_cubit.dart';
import 'package:snapcalls_app/cubits/scheduled_cubit/scheduled_state.dart';
import 'package:snapcalls_app/features/auth/data/models/user_model.dart'
    as auth;
import 'package:snapcalls_app/features/auth/data/repositories/auth_repository.dart';
import 'package:snapcalls_app/features/scheduled/data/models/get_all_scheduled_calls_response_model.dart';
import 'package:snapcalls_app/features/scheduled/ui/widgets/scheduled_call_card.dart';

class AllScheduledCallsView extends StatefulWidget {
  const AllScheduledCallsView({super.key});

  @override
  State<AllScheduledCallsView> createState() => _AllScheduledCallsViewState();
}

class _AllScheduledCallsViewState extends State<AllScheduledCallsView> {
  final ScrollController _scrollController = ScrollController();
  int? _currentUserId;

  static final ScheduledCallModel _skeletonCall = ScheduledCallModel(
    id: 0,
    callerId: 0,
    receiverId: -1,
    callDateTime: DateTime.now(),
    durationMinutes: 30,
    type: 'video',
    reason: 'موعد تجريبي',
    status: 'completed',
    caller: const auth.UserModel(
      id: 0,
      name: 'اسم المستخدم',
      email: '',
      phone: '',
      isVerified: false,
    ),
    receiver: const auth.UserModel(
      id: -1,
      name: 'اسم المستخدم',
      email: '',
      phone: '',
      isVerified: false,
    ),
  );

  @override
  void initState() {
    super.initState();
    _currentUserId = di<AuthRepository>().userNotifier.value?.id;
    _scrollController.addListener(_onScroll);

    final state = context.read<ScheduledCubit>().state;
    final hasData = state.mapOrNull(loaded: (_) => true) ?? false;
    if (!hasData) {
      context.read<ScheduledCubit>().getScheduledCalls(isRefresh: true);
    }
  }

  @override
  void dispose() {
    _scrollController
      ..removeListener(_onScroll)
      ..dispose();
    super.dispose();
  }

  void _onScroll() {
    if (!_scrollController.hasClients) return;
    final nearBottom =
        _scrollController.position.pixels >=
        _scrollController.position.maxScrollExtent - 200;
    if (!nearBottom) return;

    final cubit = context.read<ScheduledCubit>();
    final state = cubit.state;
    final canLoadMore =
        state.mapOrNull(loaded: (s) => !s.hasReachedMax) ?? false;
    if (canLoadMore) {
      cubit.getScheduledCalls();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: AppColors.surface,
        elevation: 0,
        centerTitle: true,
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(1),
          child: Container(
            height: 1,
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  AppColors.cardBorder.withValues(alpha: 0),
                  AppColors.cardBorder,
                  AppColors.cardBorder.withValues(alpha: 0),
                ],
              ),
            ),
          ),
        ),
        leading: IconButton(
          icon: Icon(
            Icons.arrow_back_ios_new_rounded,
            color: AppColors.textPrimary,
            size: 18.sp,
          ),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(
          context.tr.allScheduledCalls,
          style: TextStyle(
            fontSize: 16.sp,
            fontWeight: FontWeight.w700,
            color: AppColors.textPrimary,
            letterSpacing: 0.3,
          ),
        ),
      ),
      body: BlocBuilder<ScheduledCubit, ScheduledState>(
        builder: (context, state) {
          return state.maybeWhen(
            loading: () => Skeletonizer(
              child: ListView.separated(
                padding: EdgeInsets.all(16.r),
                itemCount: 6,
                separatorBuilder: (context, index) => SizedBox(height: 10.h),
                itemBuilder: (context, index) => ScheduledCallCard(
                  call: _skeletonCall,
                  currentUserId: null,
                  onTap: () {},
                ),
              ),
            ),
            loaded: (calls, hasReachedMax, currentPage) {
              if (calls.isEmpty) {
                return RefreshIndicator(
                  color: AppColors.accentCyan,
                  backgroundColor: AppColors.cardElevated,
                  onRefresh: () => context
                      .read<ScheduledCubit>()
                      .getScheduledCalls(isRefresh: true),
                  child: EmptyStateView(
                    fill: true,
                    icon: Icons.event_available_rounded,
                    title: context.tr.emptyScheduledTitle,
                    message: context.tr.emptyScheduledMessage,
                  ),
                );
              }

              return RefreshIndicator(
                color: AppColors.primaryColor,
                onRefresh: () => context
                    .read<ScheduledCubit>()
                    .getScheduledCalls(isRefresh: true),
                child: ListView.separated(
                  controller: _scrollController,
                  physics: const AlwaysScrollableScrollPhysics(),
                  padding: EdgeInsets.all(16.r),
                  itemCount: calls.length + (hasReachedMax ? 0 : 1),
                  separatorBuilder: (context, index) => SizedBox(height: 10.h),
                  itemBuilder: (context, index) {
                    if (index >= calls.length) {
                      return Padding(
                        padding: EdgeInsets.symmetric(vertical: 16.h),
                        child: const Center(
                          child: CircularProgressIndicator(
                            color: AppColors.primaryColor,
                            strokeWidth: 2,
                          ),
                        ),
                      );
                    }

                    final call = calls[index];
                    return ScheduledCallCard(
                      call: call,
                      currentUserId: _currentUserId,
                      onTap: () {
                        context.pushNamed(
                          scheduledCallDetailsPageRoute,
                          arguments: {'callId': call.id},
                        );
                      },
                    );
                  },
                ),
              );
            },
            error: (message) => Center(
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: 24.w),
                child: Text(
                  message,
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: AppColors.errorColor,
                    fontSize: 13.sp,
                  ),
                ),
              ),
            ),
            orElse: () => const SizedBox.shrink(),
          );
        },
      ),
    );
  }
}
