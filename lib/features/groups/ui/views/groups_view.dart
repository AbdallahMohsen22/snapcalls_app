import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:snapcalls_app/core/core.dart';
import 'package:snapcalls_app/core/dependency_injection/injector.dart';
import 'package:snapcalls_app/core/extensions/localization_extension.dart';
import 'package:snapcalls_app/core/shared/widgets/custom_sliver_app_bar.dart';
import 'package:snapcalls_app/cubits/groups_cubit/groups_cubit.dart';
import 'package:snapcalls_app/cubits/groups_cubit/groups_state.dart';
import 'package:snapcalls_app/cubits/users_cubit/users_cubit.dart';
import 'package:snapcalls_app/cubits/users_cubit/users_state.dart';
import 'package:snapcalls_app/features/groups/data/models/group_model.dart';

class GroupsView extends StatefulWidget {
  const GroupsView({super.key});

  @override
  State<GroupsView> createState() => _GroupsViewState();
}

class _GroupsViewState extends State<GroupsView> {
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _descriptionController = TextEditingController();
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  // Map of groupId -> callId for active calls managed by this view locally
  final Map<int, int> _activeCalls = {};

  @override
  void dispose() {
    _nameController.dispose();
    _descriptionController.dispose();
    super.dispose();
  }

  void _showAddGroupDialog(BuildContext context, GroupsCubit cubit) {
    showDialog(
      context: context,
      builder: (dialogContext) {
        return AppDialog(
          title: context.tr.groupAddNew,
          icon: Icon(
            Icons.group_add_rounded,
            color: AppColors.accentCyan,
            size: 22.r,
          ),
          child: Form(
            key: _formKey,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                AppFieldLabel(context.tr.groupName),
                SizedBox(height: 6.h),
                CustomFormField(
                  controller: _nameController,
                  hintText: context.tr.groupName,
                  nextAction: TextInputAction.next,
                  preIcon: const Icon(Icons.groups_rounded),
                  validator: (value) {
                    if (value == null || value.trim().isEmpty) {
                      return context.tr.groupNameRequired;
                    }
                    return null;
                  },
                ),
                SizedBox(height: 14.h),
                AppFieldLabel(context.tr.groupDescription),
                SizedBox(height: 6.h),
                CustomFormField(
                  controller: _descriptionController,
                  hintText: context.tr.groupDescription,
                  maxLines: 3,
                ),
              ],
            ),
          ),
          actions: AppDialogActions(
            cancelLabel: context.tr.cancel,
            confirmLabel: context.tr.groupAdd,
            onConfirm: () {
              if (_formKey.currentState!.validate()) {
                cubit.addGroup(
                  name: _nameController.text.trim(),
                  description: _descriptionController.text.trim(),
                );
                Navigator.pop(dialogContext);
              }
            },
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (context) => di<GroupsCubit>()..getAllGroups()),
        BlocProvider(create: (context) => di<UsersCubit>()..getAllUsers()),
      ],
      child: Builder(
        builder: (context) {
          return Scaffold(
            backgroundColor: Colors.transparent,
            body: SafeArea(
              bottom: false,
              child: BlocListener<GroupsCubit, GroupsState>(
                listener: (context, state) {
                  state.maybeWhen(
                    addGroupSuccess: (group) {
                      context.showSuccessSnackBar(
                        context.tr.groupAddedSuccessfully,
                      );
                      _nameController.clear();
                      _descriptionController.clear();
                    },
                    addGroupError: (message) {
                      context.showErrorSnackBar(message);
                    },
                    addMemberSuccess: (member) {
                      context.showSuccessSnackBar(
                        context.tr.groupMemberAddedSuccessfully,
                      );
                    },
                    addMemberError: (message) {
                      context.showErrorSnackBar(message);
                    },
                    startGroupCallSuccess: (response) {
                      if (response.groupCall != null) {
                        setState(() {
                          _activeCalls[response.groupCall!.groupId] =
                              response.groupCall!.id;
                        });
                        context.showSuccessSnackBar(
                          context.tr.groupCallStarted,
                        );
                        // Navigate to GroupCallView
                        Navigator.pushNamed(
                          context,
                          groupCallPageRoute,
                          arguments: {
                            'callResponse': response,
                            'cubit': context.read<GroupsCubit>(),
                          },
                        );
                      }
                    },
                    startGroupCallError: (message) {
                      context.showErrorSnackBar(message);
                    },
                    endGroupCallSuccess: () {
                      context.showWarningSnackBar(context.tr.groupCallEnded);
                    },
                    endGroupCallError: (message) {
                      context.showErrorSnackBar(message);
                    },
                    orElse: () {},
                  );
                },
                child: RefreshIndicator(
                  color: AppColors.accentCyan,
                  backgroundColor: AppColors.cardElevated,
                  onRefresh: () =>
                      context.read<GroupsCubit>().getAllGroups(isRefresh: true),
                  child: CustomScrollView(
                    physics: const AlwaysScrollableScrollPhysics(),
                    slivers: [
                      const CustomSliverAppBar(),

                      SliverToBoxAdapter(
                        child: Padding(
                          padding: EdgeInsets.symmetric(
                            horizontal: 16.w,
                            vertical: 12.h,
                          ),
                          child: SectionHeader(
                            title: context.tr.groups,
                            padding: EdgeInsets.zero,
                            // Lives in the header rather than a FAB: the
                            // floating nav bar (extendBody) would cover a FAB.
                            trailing: AddSquareButton(
                              tooltip: context.tr.groupAddNew,
                              onTap: () => _showAddGroupDialog(
                                context,
                                context.read<GroupsCubit>(),
                              ),
                            ),
                          ),
                        ),
                      ),

                      SliverPadding(
                        // Bottom inset keeps the last card clear of the
                        // floating nav bar.
                        padding: EdgeInsets.fromLTRB(16.w, 8.h, 16.w, 110.h),
                        sliver: BlocBuilder<GroupsCubit, GroupsState>(
                          buildWhen: (previous, current) =>
                              current is GroupsInitial ||
                              current is GroupsLoading ||
                              current is GroupsLoaded ||
                              current is GroupsError,
                          builder: (context, state) {
                            return state.maybeWhen(
                              loading: () => const SliverFillRemaining(
                                child: Center(
                                  child: CircularProgressIndicator(),
                                ),
                              ),
                              error: (message) => SliverFillRemaining(
                                hasScrollBody: false,
                                child: Center(
                                  child: EmptyStateView.error(
                                    title: context.tr.somethingWentWrong,
                                    message: message,
                                    actionLabel: context.tr.tryAgain,
                                    onAction: () => context
                                        .read<GroupsCubit>()
                                        .getAllGroups(isRefresh: true),
                                  ),
                                ),
                              ),
                              loaded:
                                  (
                                    List<GroupModel> groups,
                                    int? currentUserId,
                                  ) {
                                    if (groups.isEmpty) {
                                      return SliverFillRemaining(
                                        hasScrollBody: false,
                                        child: Center(
                                          child: EmptyStateView(
                                            icon: Icons.diversity_3_rounded,
                                            title: context.tr.emptyGroupsTitle,
                                            message:
                                                context.tr.emptyGroupsMessage,
                                            actionLabel:
                                                context.tr.emptyGroupsAction,
                                            actionIcon: Icons.add_rounded,
                                            onAction: () => _showAddGroupDialog(
                                              context,
                                              context.read<GroupsCubit>(),
                                            ),
                                          ),
                                        ),
                                      );
                                    }
                                    return SliverList(
                                      delegate: SliverChildBuilderDelegate((
                                        context,
                                        index,
                                      ) {
                                        final group = groups[index];
                                        final activeCallId =
                                            _activeCalls[group.id];

                                        return _GroupCard(
                                          group: group,
                                          currentUserId: currentUserId,
                                          activeCallId: activeCallId,
                                          onStartCall: () {
                                            context
                                                .read<GroupsCubit>()
                                                .startGroupCall(group.id);
                                          },
                                          onEndCall: (callId) {
                                            context
                                                .read<GroupsCubit>()
                                                .endGroupCall(callId);
                                            // Optimistically remove
                                            setState(() {
                                              _activeCalls.remove(group.id);
                                            });
                                          },
                                          onAddMember: () =>
                                              _showAddMemberBottomSheet(
                                                context,
                                                group,
                                              ),
                                        );
                                      }, childCount: groups.length),
                                    );
                                  },
                              orElse: () =>
                                  const SliverFillRemaining(child: SizedBox()),
                            );
                          },
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  void _showAddMemberBottomSheet(BuildContext context, GroupModel group) {
    final groupsCubit = context.read<GroupsCubit>();
    final usersCubit = context.read<UsersCubit>();
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20.r)),
      ),
      builder: (_) {
        return MultiBlocProvider(
          providers: [
            BlocProvider.value(value: usersCubit),
            BlocProvider.value(value: groupsCubit),
          ],
          child: _AddMemberSheet(
            groupId: group.id,
            existingMemberIds:
                group.members?.map((m) => m.userId).toList() ?? [],
          ),
        );
      },
    );
  }
}

class _AddMemberSheet extends StatefulWidget {
  final int groupId;
  final List<int> existingMemberIds;

  const _AddMemberSheet({
    required this.groupId,
    required this.existingMemberIds,
  });

  @override
  State<_AddMemberSheet> createState() => _AddMemberSheetState();
}

class _AddMemberSheetState extends State<_AddMemberSheet> {
  final TextEditingController _searchController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Container(
      height: MediaQuery.of(context).size.height * 0.7,
      padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 16.h),
      child: Column(
        children: [
          Text(
            context.tr.groupAddMember,
            style: TextStyle(fontSize: 18.sp, fontWeight: FontWeight.bold),
          ),
          SizedBox(height: 16.h),
          TextField(
            controller: _searchController,
            decoration: InputDecoration(
              hintText: context.tr.groupSearchUsersHint,
              prefixIcon: const Icon(Icons.search),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12.r),
              ),
            ),
            onChanged: (value) {
              context.read<UsersCubit>().searchUsers(value);
            },
          ),
          SizedBox(height: 16.h),
          Expanded(
            child: BlocBuilder<UsersCubit, UsersState>(
              builder: (context, state) {
                return state.maybeWhen(
                  loading: () =>
                      const Center(child: CircularProgressIndicator()),
                  loaded: (users) {
                    final filteredUsers = users.where((user) {
                      return !widget.existingMemberIds.contains(user.id);
                    }).toList();

                    if (filteredUsers.isEmpty) {
                      return EmptyStateView(
                        fill: true,
                        compact: true,
                        icon: Icons.how_to_reg_rounded,
                        title: context.tr.emptyAddMembersTitle,
                        message: context.tr.emptyAddMembersMessage,
                      );
                    }

                    return ListView.builder(
                      itemCount: filteredUsers.length,
                      itemBuilder: (context, index) {
                        final user = filteredUsers[index];
                        return ListTile(
                          leading: CircleAvatar(
                            backgroundColor: Theme.of(
                              context,
                            ).primaryColor.withValues(alpha: 0.1),
                            child: Text(
                              user.name?.substring(0, 1).toUpperCase() ?? '',
                            ),
                          ),
                          title: Text(user.name ?? ''),
                          subtitle: Text(user.phone ?? ''),
                          trailing: IconButton(
                            icon: const Icon(Icons.add_circle_outline),
                            onPressed: () {
                              context.read<GroupsCubit>().addGroupMember(
                                groupId: widget.groupId,
                                userId: user.id,
                              );
                              Navigator.pop(context);
                            },
                          ),
                        );
                      },
                    );
                  },
                  error: (message) => Center(child: Text(message)),
                  orElse: () => const SizedBox(),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

class _GroupCard extends StatelessWidget {
  final GroupModel group;
  final int? currentUserId;
  // New properties
  final int? activeCallId;
  final VoidCallback? onStartCall;
  final Function(int callId)? onEndCall;
  final VoidCallback? onAddMember;

  const _GroupCard({
    required this.group,
    this.currentUserId,
    this.activeCallId,
    this.onStartCall,
    this.onEndCall,
    this.onAddMember,
  });

  @override
  Widget build(BuildContext context) {
    // Find owner name
    final ownerMember = group.members
        ?.where((m) => m.userId == group.ownerId)
        .firstOrNull;

    final ownerName = ownerMember?.user?.name ?? context.tr.groupUnknownOwner;
    final isCurrentUserOwner =
        currentUserId != null && group.ownerId == currentUserId;

    return Container(
      margin: EdgeInsets.only(bottom: 12.h),
      padding: EdgeInsets.all(16.r),
      decoration: BoxDecoration(
        color: Theme.of(context).cardColor,
        borderRadius: BorderRadius.circular(16.r),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
        border: Border.all(color: Colors.grey.withOpacity(0.1)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              CircleAvatar(
                radius: 24.r,
                backgroundColor: Theme.of(
                  context,
                ).primaryColor.withOpacity(0.1),
                child: Text(
                  group.name.substring(0, 1).toUpperCase(),
                  style: TextStyle(
                    fontSize: 20.sp,
                    fontWeight: FontWeight.bold,
                    color: Theme.of(context).colorScheme.onSurface,
                  ),
                ),
              ),
              SizedBox(width: 12.w),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      group.name,
                      style: TextStyle(
                        fontSize: 16.sp,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    if (group.description != null &&
                        group.description!.isNotEmpty)
                      Text(
                        group.description!,
                        style: TextStyle(
                          fontSize: 12.sp,
                          color: AppColors.textMuted,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                  ],
                ),
              ),
              if (isCurrentUserOwner)
                Container(
                  padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 4.h),
                  decoration: BoxDecoration(
                    color: Theme.of(context).primaryColor.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(8.r),
                  ),
                  child: Text(
                    context.tr.groupYou,
                    style: TextStyle(
                      fontSize: 10.sp,
                      color: Theme.of(context).primaryColor,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
            ],
          ),
          SizedBox(height: 12.h),
          Divider(color: Colors.grey.withOpacity(0.1)),
          SizedBox(height: 8.h),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  Icon(
                    Icons.person_outline,
                    size: 16.sp,
                    color: AppColors.textMuted,
                  ),
                  SizedBox(width: 4.w),
                  Text(
                    context.tr.groupOwner(ownerName),
                    style: TextStyle(
                      fontSize: 12.sp,
                      color: AppColors.textSecondary,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),

              if (isCurrentUserOwner) ...[
                Row(
                  children: [
                    InkWell(
                      onTap: onAddMember,
                      child: Container(
                        padding: EdgeInsets.symmetric(
                          horizontal: 10.w,
                          vertical: 6.h,
                        ),
                        decoration: BoxDecoration(
                          color: Theme.of(
                            context,
                          ).primaryColor.withOpacity(0.1),
                          borderRadius: BorderRadius.circular(20.r),
                        ),
                        child: Row(
                          children: [
                            Icon(
                              Icons.person_add,
                              size: 16.sp,
                              color: Theme.of(context).primaryColor,
                            ),
                            SizedBox(width: 4.w),
                            Text(
                              context.tr.groupAdd,
                              style: TextStyle(
                                fontSize: 12.sp,
                                color: Theme.of(context).primaryColor,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    SizedBox(width: 8.w),
                    if (activeCallId == null)
                      InkWell(
                        onTap: onStartCall,
                        child: Container(
                          padding: EdgeInsets.symmetric(
                            horizontal: 12.w,
                            vertical: 6.h,
                          ),
                          decoration: BoxDecoration(
                            color: AppColors.accept.withOpacity(0.1),
                            borderRadius: BorderRadius.circular(20.r),
                          ),
                          child: Row(
                            children: [
                              Icon(
                                Icons.call,
                                size: 16.sp,
                                color: AppColors.accept,
                              ),
                              SizedBox(width: 4.w),
                              Text(
                                context.tr.groupStartCall,
                                style: TextStyle(
                                  fontSize: 12.sp,
                                  color: AppColors.accept,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ],
                          ),
                        ),
                      )
                    else
                      InkWell(
                        onTap: () => onEndCall?.call(activeCallId!),
                        child: Container(
                          padding: EdgeInsets.symmetric(
                            horizontal: 12.w,
                            vertical: 6.h,
                          ),
                          decoration: BoxDecoration(
                            color: AppColors.errorColor.withOpacity(0.1),
                            borderRadius: BorderRadius.circular(20.r),
                          ),
                          child: Row(
                            children: [
                              Icon(
                                Icons.call_end,
                                size: 16.sp,
                                color: AppColors.errorColor,
                              ),
                              SizedBox(width: 4.w),
                              Text(
                                context.tr.groupEndCall,
                                style: TextStyle(
                                  fontSize: 12.sp,
                                  color: AppColors.errorColor,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                  ],
                ),
              ] else ...[
                Row(
                  children: [
                    Icon(
                      Icons.group_outlined,
                      size: 16.sp,
                      color: AppColors.textMuted,
                    ),
                    SizedBox(width: 4.w),
                    Text(
                      context.tr.groupMembersCount(group.members?.length ?? 0),
                      style: TextStyle(
                        fontSize: 12.sp,
                        color: AppColors.textSecondary,
                      ),
                    ),
                  ],
                ),
              ],
            ],
          ),
        ],
      ),
    );
  }
}
