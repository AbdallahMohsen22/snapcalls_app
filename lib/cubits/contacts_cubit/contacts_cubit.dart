import 'package:snapcalls_app/core/utils/api_error_message.dart';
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

  /// Bumped by [reset]; stale responses from a previous session are ignored.
  int _generation = 0;

  /// Drops the contacts loaded for the previous session.
  void reset() {
    _generation++;
    _allContacts = [];
    _currentPage = 1;
    _lastPage = 1;
    _searchQuery = '';
    if (!isClosed) emit(const ContactsState.initial());
  }

  Future<void> getAllContacts({bool isRefresh = false}) async {
    if (state is Loading) return;
    final generation = _generation;
    bool stale() => generation != _generation || isClosed;

    if (!isRefresh) {
      emit(const ContactsState.loading());
    }

    try {
      final response = await _contactsRepository.getAllContacts();
      if (stale()) return;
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
      if (stale()) return;
      final errorMessage = apiErrorMessage(e);
      emit(ContactsState.error(message: errorMessage));
    } catch (e) {
      if (stale()) return;
      emit(ContactsState.error(message: apiErrorMessage(e)));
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
    final generation = _generation;

    try {
      final response = await _contactsRepository.getAllContacts(
        page: _currentPage + 1,
      );
      if (generation != _generation || isClosed) return;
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
      if (generation != _generation || isClosed) return;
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
      final errorMessage = apiErrorMessage(e);
      emit(ContactsState.addContactError(message: errorMessage));
    } catch (e) {
      emit(ContactsState.addContactError(message: apiErrorMessage(e)));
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
      final errorMessage = apiErrorMessage(e);
      emit(ContactsState.updateContactError(message: errorMessage));
    } catch (e) {
      emit(ContactsState.updateContactError(message: apiErrorMessage(e)));
    }
  }

  Future<void> getContact(int id) async {
    emit(const ContactsState.getContactLoading());

    try {
      final response = await _contactsRepository.getContact(id);
      emit(ContactsState.getContactSuccess(contact: response));
    } on DioException catch (e) {
      final errorMessage = apiErrorMessage(e);
      emit(ContactsState.getContactError(message: errorMessage));
    } catch (e) {
      emit(ContactsState.getContactError(message: apiErrorMessage(e)));
    }
  }

  Future<void> deleteContact(int id) async {
    emit(const ContactsState.deleteContactLoading());

    try {
      await _contactsRepository.deleteContact(id);
      emit(const ContactsState.deleteContactSuccess());
    } on DioException catch (e) {
      final errorMessage = apiErrorMessage(e);
      emit(ContactsState.deleteContactError(message: errorMessage));
    } catch (e) {
      emit(ContactsState.deleteContactError(message: apiErrorMessage(e)));
    }
  }
}
