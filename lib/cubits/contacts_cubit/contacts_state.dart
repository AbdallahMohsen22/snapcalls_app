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

  // States for updating contact
  const factory ContactsState.updateContactLoading() = UpdateContactLoading;
  const factory ContactsState.updateContactSuccess({
    required AddContactResponseModel response,
  }) = UpdateContactSuccess;
  const factory ContactsState.updateContactError({
    required String message,
  }) = UpdateContactError;

  // States for getting single contact
  const factory ContactsState.getContactLoading() = GetContactLoading;
  const factory ContactsState.getContactSuccess({
    required ContactModel contact,
  }) = GetContactSuccess;
  const factory ContactsState.getContactError({
    required String message,
  }) = GetContactError;

  // States for deleting contact
  const factory ContactsState.deleteContactLoading() = DeleteContactLoading;
  const factory ContactsState.deleteContactSuccess() = DeleteContactSuccess;
  const factory ContactsState.deleteContactError({
    required String message,
  }) = DeleteContactError;
}
