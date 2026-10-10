import 'package:snapcalls_app/features/contacts/data/models/get_all_contacts_response_model.dart';
import 'package:snapcalls_app/features/home/data/models/get_all_users_response_model.dart';

/// Finds the SnapCalls account a contact-book entry refers to.
///
/// The contacts API returns [ContactModel.userId] as the *owner* of the
/// contact-book entry (the logged-in user), not the account of the person
/// the contact refers to - using it as a receiver/participant id causes
/// "cannot call yourself" / participant-count errors. The only reliable way
/// to find their real account is to match the contact's phone number against
/// the registered-users directory.
///
/// Returns null when the contact hasn't joined SnapCalls.
AllUsersModel? findRegisteredUserForContact(
  ContactModel contact,
  List<AllUsersModel> users,
) {
  final target = _normalizedPhone(contact.phone);
  if (target.length < 6) return null;

  for (final user in users) {
    final candidate = _normalizedPhone(user.phone ?? '');
    if (candidate.length < 6) continue;
    if (candidate == target) return user;

    // Tolerates leading '+' / '00' / country-code formatting differences by
    // comparing the trailing subscriber-number digits.
    if (candidate.length >= 9 &&
        target.length >= 9 &&
        candidate.substring(candidate.length - 9) ==
            target.substring(target.length - 9)) {
      return user;
    }
  }
  return null;
}

String _normalizedPhone(String raw) => raw.replaceAll(RegExp(r'\D'), '');
