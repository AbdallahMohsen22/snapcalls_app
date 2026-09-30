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
    @Default(false) bool hasMore,
    @Default(false) bool isLoadingMore,
  }) = Loaded;
  const factory ContactsState.error({required String message}) = Error;

  // States for adding contact
  const factory ContactsState.addContactInitial() = _AddContactInitialState;
  const factory ContactsState.addContactLoading() = _AddContactLoadingState;
  const factory ContactsState.addContactSuccess({
    required AddContactResponseModel response,
  }) = _AddContactSuccessState;
  const factory ContactsState.addContactError({
    required String message,
  }) = _AddContactErrorState;

  // States for updating contact
  const factory ContactsState.updateContactLoading() =
      _UpdateContactLoadingState;
  const factory ContactsState.updateContactSuccess({
    required AddContactResponseModel response,
  }) = _UpdateContactSuccessState;
  const factory ContactsState.updateContactError({
    required String message,
  }) = _UpdateContactErrorState;

  // States for getting single contact
  const factory ContactsState.getContactLoading() = _GetContactLoadingState;
  const factory ContactsState.getContactSuccess({
    required ContactModel contact,
  }) = _GetContactSuccessState;
  const factory ContactsState.getContactError({
    required String message,
  }) = _GetContactErrorState;

  // States for deleting contact
  const factory ContactsState.deleteContactLoading() =
      _DeleteContactLoadingState;
  const factory ContactsState.deleteContactSuccess() =
      _DeleteContactSuccessState;
  const factory ContactsState.deleteContactError({
    required String message,
  }) = _DeleteContactErrorState;
}
