import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:snapcalls_app/core/core.dart';
import 'package:snapcalls_app/core/extensions/localization_extension.dart';
import 'package:snapcalls_app/cubits/calls_cubit/calls_cubit.dart';
import 'package:snapcalls_app/cubits/contact_categories_cubit/contact_categories_cubit.dart';
import 'package:snapcalls_app/cubits/contacts_cubit/contacts_cubit.dart';
import 'package:snapcalls_app/cubits/contacts_cubit/contacts_state.dart'
    as contacts_state;
import 'package:snapcalls_app/cubits/scheduled_cubit/scheduled_cubit.dart';
import 'package:snapcalls_app/cubits/users_cubit/users_cubit.dart';
import 'package:snapcalls_app/features/calls/ui/widgets/call_start_options_dialog.dart';
import 'package:snapcalls_app/features/contacts/data/models/get_all_contacts_response_model.dart';
import 'package:snapcalls_app/features/contacts/utils/registered_user_matcher.dart';
import 'package:snapcalls_app/features/home/data/models/get_all_users_response_model.dart';
import 'package:snapcalls_app/features/home/ui/dialogs/add_contact_with_image_dialog.dart';
import 'package:snapcalls_app/features/scheduled/ui/views/schedule_call_view.dart';
import 'package:toastification/toastification.dart';

/// Home "Contacts" card: rows with avatar, name and direct voice / video call
/// buttons. Shows the first few contacts (optionally filtered by
/// [categoryId]) and expands to the full, paginated list.
class ContactsSection extends StatefulWidget {
  const ContactsSection({super.key, this.categoryId});

  /// Only show contacts in this category; null shows all.
  final int? categoryId;

  @override
  State<ContactsSection> createState() => _ContactsSectionState();
}

class _ContactsSectionState extends State<ContactsSection> {
  static const _collapsedCount = 3;

  bool _expanded = false;

  @override
  void initState() {
    super.initState();
    context.read<ContactsCubit>().getAllContacts();
  }

  static String _avatarUrl(String? avatar) {
    if (avatar == null || avatar.isEmpty) return '';
    return avatar.startsWith('http')
        ? avatar
        : "https://snapcall.coddiv.com/$avatar";
  }

  Future<void> _addContact() async {
    final result = await showDialog(
      context: context,
      builder: (context) => const AddContactWithImageDialog(),
    );
    if (result == true && mounted) {
      await Future.wait([
        context.read<ContactCategoriesCubit>().getContactCategories(
          isRefresh: true,
        ),
        context.read<ContactsCubit>().getAllContacts(isRefresh: true),
      ]);
    }
  }

  /// The contact's SnapCalls account, matched by phone ([ContactModel.userId]
  /// is the contact-book *owner*, i.e. you). Loads the directory if needed
  /// and tells the user when the contact hasn't joined yet.
  Future<AllUsersModel?> _resolveAccount(ContactModel contact) async {
    final usersCubit = context.read<UsersCubit>();
    if (usersCubit.allUsers.isEmpty) await usersCubit.getAllUsers();
    if (!mounted) return null;
    final account = findRegisteredUserForContact(contact, usersCubit.allUsers);
    if (account == null) {
      context.defaultSnackBar(
        title: context.tr.contactNotRegisteredTitle,
        description: context.tr.contactNotRegisteredMessage,
        type: ToastificationType.warning,
      );
    }
    return account;
  }

  Future<void> _startCall(ContactModel contact, String type) async {
    final account = await _resolveAccount(contact);
    if (account == null || !mounted) return;
    final options = await CallStartOptionsDialog.show(
      context,
      receiverName: contact.name,
      initialType: type,
    );
    if (options == null || !mounted) return;
    await context.read<CallsCubit>().startCallSession(
      receiverId: account.id,
      receiverName: contact.name,
      receiverAvatar: contact.avatar ?? account.avatar,
      type: options.type,
      duration: options.duration,
      reason: options.reason,
    );
  }

  Future<void> _scheduleCall(ContactModel contact, String type) async {
    final account = await _resolveAccount(contact);
    if (account == null || !mounted) return;
    final scheduled = await ScheduleCallView.open(
      context,
      receiverId: account.id,
      receiverName: contact.name,
      receiverAvatarUrl: _avatarUrl(contact.avatar),
      initialType: type,
    );
    if (scheduled && mounted) {
      await context.read<ScheduledCubit>().getScheduledCalls(isRefresh: true);
    }
  }

  void _showContactMenu(ContactModel contact, Offset position) {
    showMenu<String>(
      context: context,
      position: RelativeRect.fromLTRB(
        position.dx,
        position.dy,
        position.dx,
        position.dy,
      ),
      items: [
        _menuItem('video', Icons.videocam_rounded, context.tr.instantVideoCall),
        _menuItem('audio', Icons.call_rounded, context.tr.instantAudioCall),
        _menuItem(
          'schedule',
          Icons.calendar_month_rounded,
          context.tr.scheduleCall,
        ),
      ],
    ).then((value) {
      if (value == null) return;
      if (value == 'schedule') {
        _scheduleCall(contact, 'audio');
      } else {
        _startCall(contact, value);
      }
    });
  }

  PopupMenuItem<String> _menuItem(String value, IconData icon, String label) {
    return PopupMenuItem<String>(
      value: value,
      child: Row(
        children: [
          Icon(icon, color: AppColors.accentCyan, size: 20.sp),
          SizedBox(width: 10.w),
          Text(label),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    // Rebuild when the users directory loads so registration status updates.
    context.watch<UsersCubit>();
    return BlocBuilder<ContactsCubit, contacts_state.ContactsState>(
      buildWhen: (previous, current) => current.maybeMap(
        loading: (_) => true,
        loaded: (_) => true,
        error: (_) => true,
        orElse: () => false,
      ),
      builder: (context, state) {
        final loaded = state.maybeWhen(
          loaded: (contacts, hasMore, isLoadingMore) => (
            contacts: contacts,
            hasMore: hasMore,
            loadingMore: isLoadingMore,
          ),
          orElse: () => null,
        );
        final contacts = loaded == null
            ? const <ContactModel>[]
            : widget.categoryId == null
            ? loaded.contacts
            : loaded.contacts
                  .where((c) => c.categoryId == widget.categoryId)
                  .toList();
        final canExpand =
            contacts.length > _collapsedCount || (loaded?.hasMore ?? false);
        final visible = _expanded
            ? contacts
            : contacts.take(_collapsedCount).toList();

        return Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            SectionHeader(
              title: context.tr.homeContacts,
              actionLabel: canExpand
                  ? (_expanded ? context.tr.homeShowLess : context.tr.viewAll)
                  : null,
              onAction: () => setState(() => _expanded = !_expanded),
              trailing: AddSquareButton(
                tooltip: context.tr.addToContacts,
                size: 34,
                onTap: _addContact,
              ),
            ),
            GlassCard(
              radius: 22,
              padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 6.h),
              child: state.maybeWhen(
                loading: () => Column(
                  children: [
                    for (var i = 0; i < _collapsedCount; i++) ...[
                      const _ContactRowSkeleton(),
                      if (i < _collapsedCount - 1) const _RowDivider(),
                    ],
                  ],
                ),
                error: (message) => EmptyStateView.error(
                  compact: true,
                  title: context.tr.somethingWentWrong,
                  message: message,
                  actionLabel: context.tr.tryAgain,
                  onAction: () => context.read<ContactsCubit>().getAllContacts(
                    isRefresh: true,
                  ),
                ),
                orElse: () {
                  // Nothing loaded yet (first frame / after a session reset).
                  if (loaded == null) return const SizedBox.shrink();
                  if (visible.isEmpty) {
                    final filtered = widget.categoryId != null;
                    return EmptyStateView(
                      compact: true,
                      icon: filtered
                          ? Icons.folder_open_rounded
                          : Icons.person_add_alt_1_rounded,
                      title: filtered
                          ? context.tr.emptyCategoryTitle
                          : context.tr.emptyContactsTitle,
                      message: filtered
                          ? context.tr.emptyCategoryMessage
                          : context.tr.emptyContactsMessage,
                      actionLabel: context.tr.addToContacts,
                      actionIcon: Icons.add_rounded,
                      onAction: _addContact,
                    );
                  }
                  final directory = context.read<UsersCubit>().allUsers;
                  return Column(
                    children: [
                      for (final contact in visible) ...[
                        _ContactRow(
                          contact: contact,
                          // Unknown until the directory loads: keep enabled.
                          isRegistered:
                              directory.isEmpty ||
                              findRegisteredUserForContact(
                                    contact,
                                    directory,
                                  ) !=
                                  null,
                          avatarUrl: _avatarUrl(contact.avatar),
                          onTap: () => context.pushNamed(
                            contactDetailsPageRoute,
                            arguments: contact,
                          ),
                          onLongPress: (position) =>
                              _showContactMenu(contact, position),
                          onVoiceCall: () => _startCall(contact, 'audio'),
                          onVideoCall: () => _startCall(contact, 'video'),
                        ),
                        if (contact != visible.last) const _RowDivider(),
                      ],
                      if (_expanded && loaded.hasMore)
                        Padding(
                          padding: EdgeInsets.symmetric(vertical: 8.h),
                          child: loaded.loadingMore
                              ? SizedBox(
                                  width: 22.r,
                                  height: 22.r,
                                  child: const CircularProgressIndicator(
                                    strokeWidth: 2.5,
                                    color: AppColors.accentCyan,
                                  ),
                                )
                              : TextButton(
                                  onPressed: () => context
                                      .read<ContactsCubit>()
                                      .loadMoreContacts(),
                                  child: Text(context.tr.homeLoadMore),
                                ),
                        ),
                    ],
                  );
                },
              ),
            ),
          ],
        );
      },
    );
  }
}

class _RowDivider extends StatelessWidget {
  const _RowDivider();

  @override
  Widget build(BuildContext context) {
    return Container(height: 1, color: AppColors.cardBorder);
  }
}

class _ContactRow extends StatelessWidget {
  const _ContactRow({
    required this.contact,
    required this.isRegistered,
    required this.avatarUrl,
    required this.onTap,
    required this.onLongPress,
    required this.onVoiceCall,
    required this.onVideoCall,
  });

  final ContactModel contact;

  /// False when the contact hasn't joined SnapCalls: call buttons are dimmed
  /// (tapping them explains why instead of failing silently).
  final bool isRegistered;
  final String avatarUrl;
  final VoidCallback onTap;
  final ValueChanged<Offset> onLongPress;
  final VoidCallback onVoiceCall;
  final VoidCallback onVideoCall;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(14.r),
      child: GestureDetector(
        onLongPressStart: (details) => onLongPress(details.globalPosition),
        child: Padding(
          padding: EdgeInsets.symmetric(vertical: 10.h),
          child: Row(
            children: [
              _RingAvatar(url: avatarUrl, size: 50),
              SizedBox(width: 14.w),
              Expanded(
                child: Text(
                  contact.name,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    color: AppColors.textPrimary,
                    fontSize: 16.sp,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
              Opacity(
                //opacity: isRegistered ? 1 : 0.4,
                opacity: 1,
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    _CircleCallButton(
                      icon: Icons.call_rounded,
                      colors: const [AppColors.accentCyan, Color(0xFF2D8CFF)],
                      tooltip: context.tr.instantAudioCall,
                      onTap: onVoiceCall,
                    ),
                    SizedBox(width: 10.w),
                    _CircleCallButton(
                      icon: Icons.videocam_rounded,
                      colors: const [Color(0xFF5B6CFF), AppColors.accentPurple],
                      tooltip: context.tr.instantVideoCall,
                      onTap: onVideoCall,
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Avatar with a thin gradient ring.
class _RingAvatar extends StatelessWidget {
  const _RingAvatar({required this.url, required this.size});

  final String url;
  final double size;

  @override
  Widget build(BuildContext context) {
    final inner = size.r - 4.r;
    return Container(
      width: size.r,
      height: size.r,
      padding: EdgeInsets.all(2.r),
      decoration: const BoxDecoration(
        shape: BoxShape.circle,
        gradient: AppColors.accentGradient,
      ),
      child: ClipOval(
        child: Container(
          color: AppColors.cardElevated,
          child: url.isNotEmpty
              ? CachedNetworkImageWrapper(
                  imageUrl: url,
                  width: inner,
                  height: inner,
                  fit: BoxFit.cover,
                  useAvatarPlaceholder: true,
                )
              : Icon(
                  Icons.person_rounded,
                  color: AppColors.textMuted,
                  size: inner * 0.55,
                ),
        ),
      ),
    );
  }
}

/// Filled gradient circle call button with a soft glow.
class _CircleCallButton extends StatelessWidget {
  const _CircleCallButton({
    required this.icon,
    required this.colors,
    required this.tooltip,
    required this.onTap,
  });

  final IconData icon;
  final List<Color> colors;
  final String tooltip;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Tooltip(
      message: tooltip,
      child: DecoratedBox(
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: colors,
          ),
          boxShadow: [
            BoxShadow(
              color: colors.last.withValues(alpha: 0.4),
              blurRadius: 12,
              offset: const Offset(0, 3),
            ),
          ],
        ),
        child: Material(
          type: MaterialType.transparency,
          child: InkWell(
            customBorder: const CircleBorder(),
            onTap: onTap,
            child: SizedBox(
              width: 46.r,
              height: 46.r,
              child: Icon(icon, color: AppColors.textPrimary, size: 22.sp),
            ),
          ),
        ),
      ),
    );
  }
}

class _ContactRowSkeleton extends StatelessWidget {
  const _ContactRowSkeleton();

  @override
  Widget build(BuildContext context) {
    Widget circle(double size) => Container(
      width: size.r,
      height: size.r,
      decoration: const BoxDecoration(
        shape: BoxShape.circle,
        color: AppColors.cardElevated,
      ),
    );
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 10.h),
      child: Row(
        children: [
          circle(50),
          SizedBox(width: 14.w),
          Expanded(
            child: Align(
              alignment: AlignmentDirectional.centerStart,
              child: Container(
                width: 110.w,
                height: 12.h,
                decoration: BoxDecoration(
                  color: AppColors.cardElevated,
                  borderRadius: BorderRadius.circular(6.r),
                ),
              ),
            ),
          ),
          circle(46),
          SizedBox(width: 10.w),
          circle(46),
        ],
      ),
    );
  }
}
