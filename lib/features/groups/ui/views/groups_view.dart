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
      builder: (context) {
        return AlertDialog(
          backgroundColor: Theme.of(context).cardColor,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16.r),
          ),
          title: const Text('Add New Group'),
          content: Form(
            key: _formKey,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextFormField(
                  controller: _nameController,
                  decoration: const InputDecoration(labelText: 'Group Name'),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Please enter group name';
                    }
                    return null;
                  },
                ),
                SizedBox(height: 16.h),
                TextFormField(
                  controller: _descriptionController,
                  decoration: const InputDecoration(labelText: 'Description'),
                  maxLines: 3,
                ),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Cancel'),
            ),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Theme.of(context).primaryColor,
              ),
              onPressed: () {
                if (_formKey.currentState!.validate()) {
                  cubit.addGroup(
                    name: _nameController.text,
                    description: _descriptionController.text,
                  );
                  Navigator.pop(context);
                }
              },
              child: Text(
                'Add',
                style: TextStyle(
                  fontSize: 16.sp,
                  fontWeight: FontWeight.w600,
                  color: Colors.white,
                ),
              ),
            ),
          ],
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
            floatingActionButton: Tooltip(
              message: 'Add New Group',
              child: FloatingActionButton(
                heroTag: 'groups_fab',
                onPressed: () =>
                    _showAddGroupDialog(context, context.read<GroupsCubit>()),
                child: const Icon(Icons.add),
              ),
            ),
            body: SafeArea(
              child: BlocListener<GroupsCubit, GroupsState>(
                listener: (context, state) {
                  state.maybeWhen(
                    addGroupSuccess: (group) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text(
                            'Group added successfully',
                          ),
                          backgroundColor: Colors.green,
                        ),
                      );
                      _nameController.clear();
                      _descriptionController.clear();
                    },
                    addGroupError: (message) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text(message),
                          backgroundColor: Colors.red,
                        ),
                      );
                    },
                    addMemberSuccess: (member) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text('Member added successfully'),
                          backgroundColor: Colors.green,
                        ),
                      );
                    },
                    addMemberError: (message) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text(message),
                          backgroundColor: Colors.red,
                        ),
                      );
                    },
                    startGroupCallSuccess: (response) {
                      if (response.groupCall != null) {
                        setState(() {
                          _activeCalls[response.groupCall!.groupId] =
                              response.groupCall!.id;
                        });
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text('Group Call Started'),
                            backgroundColor: Colors.green,
                          ),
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
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text(message),
                          backgroundColor: Colors.red,
                        ),
                      );
                    },
                    endGroupCallSuccess: () {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text('Group Call Ended'),
                          backgroundColor: Colors.orange,
                        ),
                      );
                    },
                    endGroupCallError: (message) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text(message),
                          backgroundColor: Colors.red,
                        ),
                      );
                    },
                    orElse: () {},
                  );
                },
                child: RefreshIndicator(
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
                          child: Column(
                            children: [
                              Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  Text(
                                    context.tr.groups,
                                    style: TextStyle(
                                      fontSize: 16.sp,
                                      fontWeight: FontWeight.bold,
                                      color: AppColors.primaryColor,
                                    ),
                                  ),
                                  // Text(
                                  //   context.tr.viewAll,
                                  //   style: TextStyle(
                                  //     color: Colors.grey,
                                  //     fontSize: 12.sp,
                                  //   ),
                                  // ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ),

                      SliverPadding(
                        padding: EdgeInsets.symmetric(
                          horizontal: 16.w,
                          vertical: 16.h,
                        ),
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
                                child: Center(child: Text(message)),
                              ),
                              loaded:
                                  (
                                    List<GroupModel> groups,
                                    int? currentUserId,
                                  ) {
                                    if (groups.isEmpty) {
                                      return const SliverFillRemaining(
                                        child: Center(
                                          child: Text("No groups found"),
                                        ),
                                      );
                                    }
                                    return SliverList(
                                      delegate: SliverChildBuilderDelegate(
                                        (context, index) {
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
                                        },
                                        childCount: groups.length,
                                      ),
                                    );
                                  },
                              orElse: () => const SliverFillRemaining(
                                child: SizedBox(),
                              ),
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
            'Add Member',
            style: TextStyle(fontSize: 18.sp, fontWeight: FontWeight.bold),
          ),
          SizedBox(height: 16.h),
          TextField(
            controller: _searchController,
            decoration: InputDecoration(
              hintText: 'Search for users...',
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
                      return const Center(child: Text('No users found'));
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

    final ownerName = ownerMember?.user?.name ?? 'Unknown';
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
        border: Border.all(
          color: Colors.grey.withOpacity(0.1),
        ),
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
                    color: Theme.of(context).primaryColor,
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
                          color: Colors.grey,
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
                    'You',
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
                  Icon(Icons.person_outline, size: 16.sp, color: Colors.grey),
                  SizedBox(width: 4.w),
                  Text(
                    'Owner: $ownerName',
                    style: TextStyle(
                      fontSize: 12.sp,
                      color: Colors.grey[700],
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
                              'Add',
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
                            color: Colors.green.withOpacity(0.1),
                            borderRadius: BorderRadius.circular(20.r),
                          ),
                          child: Row(
                            children: [
                              Icon(
                                Icons.call,
                                size: 16.sp,
                                color: Colors.green,
                              ),
                              SizedBox(width: 4.w),
                              Text(
                                'Start',
                                style: TextStyle(
                                  fontSize: 12.sp,
                                  color: Colors.green,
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
                            color: Colors.red.withOpacity(0.1),
                            borderRadius: BorderRadius.circular(20.r),
                          ),
                          child: Row(
                            children: [
                              Icon(
                                Icons.call_end,
                                size: 16.sp,
                                color: Colors.red,
                              ),
                              SizedBox(width: 4.w),
                              Text(
                                'End',
                                style: TextStyle(
                                  fontSize: 12.sp,
                                  color: Colors.red,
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
                    Icon(Icons.group_outlined, size: 16.sp, color: Colors.grey),
                    SizedBox(width: 4.w),
                    Text(
                      '${group.members?.length ?? 0} Members',
                      style: TextStyle(
                        fontSize: 12.sp,
                        color: Colors.grey[700],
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
