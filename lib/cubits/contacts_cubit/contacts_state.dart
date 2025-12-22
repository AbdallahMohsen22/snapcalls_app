import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:snapcalls_app/features/contacts/data/models/add_contact_response_model.dart';
import 'package:snapcalls_app/features/contacts/data/models/get_all_contacts_response_model.dart';

part 'contacts_state.freezed.dart';

@freezed
class ContactsState with _$ContactsState {
  const factory ContactsState.initial() = Initial;
  const factory ContactsState.loading() = Loading;
  const factory ContactsState.loaded({
    required List<ContactModel> contacts,
  }) = Loaded;
  const factory ContactsState.error({required String message}) = Error;
  
  // States for adding contact
  const factory ContactsState.addContactInitial() = AddContactInitial;
  const factory ContactsState.addContactLoading() = AddContactLoading;
  const factory ContactsState.addContactSuccess({
    required AddContactResponseModel response,
  }) = AddContactSuccess;
  const factory ContactsState.addContactError({
    required String message,
  }) = AddContactError;
}
