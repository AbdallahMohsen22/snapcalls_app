/// A user the current user has blocked (`GET blocked-users`).
///
/// Parsed by hand and leniently: only `id` is required, so small backend
/// shape differences don't break the Blocked users screen.
class BlockedUserModel {
  const BlockedUserModel({required this.id, this.name, this.avatar});

  final int id;
  final String? name;
  final String? avatar;

  /// Accepts a user object, or a block record wrapping one
  /// (`{"blocked_user": {...}}` / `{"user": {...}}`).
  static BlockedUserModel? tryParse(Object? json) {
    if (json is! Map) return null;
    final user = json['blocked_user'] ?? json['user'];
    final source = user is Map ? user : json;
    final rawId = source['id'] ?? json['blocked_user_id'];
    final id = rawId is int ? rawId : int.tryParse('$rawId');
    if (id == null) return null;
    return BlockedUserModel(
      id: id,
      name: source['name'] as String?,
      avatar: source['avatar'] as String?,
    );
  }

  /// The response is either a list or `{"data": [...]}`.
  static List<BlockedUserModel> listFromResponse(Object? response) {
    final list = response is Map ? response['data'] : response;
    if (list is! List) return const [];
    return [
      for (final item in list)
        if (tryParse(item) case final user?) user,
    ];
  }
}
