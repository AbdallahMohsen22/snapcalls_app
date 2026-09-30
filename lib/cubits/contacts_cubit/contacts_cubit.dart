import 'dart:io';
import 'package:bloc/bloc.dart';
import 'package:dio/dio.dart';
import 'package:snapcalls_app/core/dependency_injection/injector.dart';
import 'package:snapcalls_app/cubits/contacts_cubit/contacts_state.dart';
import 'package:snapcalls_app/features/contacts/data/models/add_contact_request_body.dart';
import 'package:snapcalls_app/features/contacts/data/models/add_contact_response_model.dart';
import 'package:snapcalls_app/features/contacts/data/models/get_all_contacts_response_model.dart'
    show ContactModel;
import 'package:snapcalls_app/features/contacts/data/repos/contacts_repository.dart';

class ContactsCubit extends Cubit<ContactsState> {
  ContactsCubit() : super(const ContactsState.initial());

  final ContactsRepository _contactsRepository = di<ContactsRepository>();
  List<ContactModel> _allContacts = [];
  int _currentPage = 1;
  int _lastPage = 1;
  String _searchQuery = '';

  Future<void> getAllContacts({bool isRefresh = false}) async {
    if (state is Loading) return;

    if (!isRefresh) {
      emit(const ContactsState.loading());
    }

    try {
      final response = await _contactsRepository.getAllContacts();
      _allContacts = response.data;
      _currentPage = response.currentPage;
      _lastPage = response.lastPage;
      _searchQuery = '';
      emit(
        ContactsState.loaded(
          contacts: _allContacts,
          hasMore: _currentPage < _lastPage,
        ),
      );
    } on DioException catch (e) {
      final errorMessage =
          e.response?.data?['message'] ??
          e.message ??
          'Failed to load contacts. Please try again.';
      emit(ContactsState.error(message: errorMessage));
    } catch (e) {
      emit(ContactsState.error(message: e.toString()));
    }
  }

  /// Fetches the next page and appends it to the already-loaded contacts.
  /// No-ops while a search filter is active (there's nothing server-side to
  /// paginate through once the list has been narrowed client-side), while
  /// already loading, or once the last page has been reached.
  Future<void> loadMoreContacts() async {
    final currentState = state;
    if (currentState is! Loaded) return;
    if (currentState.isLoadingMore || !currentState.hasMore) return;
    if (_searchQuery.isNotEmpty) return;

    emit(currentState.copyWith(isLoadingMore: true));

    try {
      final response = await _contactsRepository.getAllContacts(
        page: _currentPage + 1,
      );
      _allContacts = [..._allContacts, ...response.data];
      _currentPage = response.currentPage;
      _lastPage = response.lastPage;
      emit(
        ContactsState.loaded(
          contacts: _allContacts,
          hasMore: _currentPage < _lastPage,
        ),
      );
    } catch (e) {
      // Keep the already-loaded contacts visible; just drop the spinner so
      // the user can retry by scrolling again.
      emit(currentState.copyWith(isLoadingMore: false));
    }
  }

  void searchContacts(String query) {
    _searchQuery = query;
    if (query.isEmpty) {
      emit(
        ContactsState.loaded(
          contacts: _allContacts,
          hasMore: _currentPage < _lastPage,
        ),
      );
      return;
    }

    final filtered = _allContacts.where((contact) {
      return contact.name.toLowerCase().contains(query.toLowerCase()) ||
          contact.phone.contains(query);
    }).toList();

    emit(ContactsState.loaded(contacts: filtered));
  }

  Future<void> addContact({
    required String name,
    required String categoryId,
    required String phone,
    required String email,
    String? notes,
    File? avatar,
  }) async {
    emit(const ContactsState.addContactLoading());

    try {
      final response = await _contactsRepository.addContact(
        name: name,
        categoryId: categoryId,
        phone: phone,
        email: email,
        notes: notes,
        avatar: avatar,
      );
      emit(ContactsState.addContactSuccess(response: response));
    } on DioException catch (e) {
      final errorMessage =
          e.response?.data?['message'] ??
          e.message ??
          'Failed to add contact. Please try again.';
      emit(ContactsState.addContactError(message: errorMessage));
    } catch (e) {
      emit(ContactsState.addContactError(message: e.toString()));
    }
  }

  Future<void> updateContact({
    required int id,
    required String name,
    required String categoryId,
    required String phone,
    required String email,
    String? notes,
    File? avatar,
  }) async {
    emit(const ContactsState.updateContactLoading());

    try {
      final response = await _contactsRepository.updateContact(
        id: id,
        name: name,
        categoryId: categoryId,
        phone: phone,
        email: email,
        notes: notes,
        avatar: avatar,
      );
      emit(ContactsState.updateContactSuccess(response: response));
    } on DioException catch (e) {
      final errorMessage =
          e.response?.data?['message'] ??
          e.message ??
          'Failed to update contact. Please try again.';
      emit(ContactsState.updateContactError(message: errorMessage));
    } catch (e) {
      emit(ContactsState.updateContactError(message: e.toString()));
    }
  }

  Future<void> getContact(int id) async {
    emit(const ContactsState.getContactLoading());

    try {
      final response = await _contactsRepository.getContact(id);
      emit(ContactsState.getContactSuccess(contact: response));
    } on DioException catch (e) {
      final errorMessage =
          e.response?.data?['message'] ??
          e.message ??
          'Failed to load contact. Please try again.';
      emit(ContactsState.getContactError(message: errorMessage));
    } catch (e) {
      emit(ContactsState.getContactError(message: e.toString()));
    }
  }

  Future<void> deleteContact(int id) async {
    emit(const ContactsState.deleteContactLoading());

    try {
      await _contactsRepository.deleteContact(id);
      emit(const ContactsState.deleteContactSuccess());
    } on DioException catch (e) {
      final errorMessage =
          e.response?.data?['message'] ??
          e.message ??
          'Failed to delete contact. Please try again.';
      emit(ContactsState.deleteContactError(message: errorMessage));
    } catch (e) {
      emit(ContactsState.deleteContactError(message: e.toString()));
    }
  }
}
