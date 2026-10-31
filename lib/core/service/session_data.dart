import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:snapcalls_app/cubits/blocked_users_cubit/blocked_users_cubit.dart';
import 'package:snapcalls_app/cubits/contact_categories_cubit/contact_categories_cubit.dart';
import 'package:snapcalls_app/cubits/contacts_cubit/contacts_cubit.dart';
import 'package:snapcalls_app/cubits/notifications_cubit/notifications_cubit.dart';
import 'package:snapcalls_app/cubits/scheduled_cubit/scheduled_cubit.dart';
import 'package:snapcalls_app/cubits/users_cubit/users_cubit.dart';

/// The app-wide cubits (scheduled calls, contacts, users, categories,
/// blocked users) live above the navigator, so they outlive a sign-in.
/// These helpers make sure one account never sees another account's data.
class SessionData {
  SessionData._();

  /// Clears every per-user cubit. Call when the session ends (logout,
  /// account deletion, expired token).
  static void clear(BuildContext context) {
    _safe(() => context.read<ScheduledCubit>().reset());
    _safe(() => context.read<ContactsCubit>().reset());
    _safe(() => context.read<UsersCubit>().reset());
    _safe(() => context.read<ContactCategoriesCubit>().reset());
    _safe(() => context.read<BlockedUsersCubit>().clear());
  }

  /// Clears whatever is cached and fetches everything fresh for the signed-in
  /// user. Called when the main screen opens (after login, registration or a
  /// cold start), so Home never shows old scheduled calls.
  static void reload(BuildContext context) {
    clear(context);
    _safe(() => context.read<ScheduledCubit>().getScheduledCalls());
    _safe(() => context.read<ContactsCubit>().getAllContacts());
    _safe(() => context.read<UsersCubit>().getAllUsers());
    _safe(() => context.read<ContactCategoriesCubit>().getContactCategories());
    _safe(() => context.read<BlockedUsersCubit>().load());
    _safe(() => context.read<NotificationsCubit>().getUnreadCount());
  }

  static void _safe(void Function() action) {
    try {
      action();
    } on Object catch (e) {
      debugPrint('SessionData: $e');
    }
  }
}
