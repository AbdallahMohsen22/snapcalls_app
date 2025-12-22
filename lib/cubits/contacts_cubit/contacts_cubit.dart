import 'dart:io';
import 'package:bloc/bloc.dart';
import 'package:dio/dio.dart';
import 'package:snapcalls_app/core/dependency_injection/injector.dart';
import 'package:snapcalls_app/cubits/contacts_cubit/contacts_state.dart';
import 'package:snapcalls_app/features/contacts/data/models/add_contact_request_body.dart';
import 'package:snapcalls_app/features/contacts/data/repos/contacts_repository.dart';

class ContactsCubit extends Cubit<ContactsState> {
  ContactsCubit() : super(const ContactsState.initial());

  final ContactsRepository _contactsRepository = di<ContactsRepository>();

  Future<void> getAllContacts({bool isRefresh = false}) async {
    if (state is Loading) return;

    if (!isRefresh) {
      emit(const ContactsState.loading());
    }

    try {
      final response = await _contactsRepository.getAllContacts();
      emit(ContactsState.loaded(contacts: response.data));
    } on DioException catch (e) {
      final errorMessage = e.response?.data?['message'] ??
          e.message ??
          'Failed to load contacts. Please try again.';
      emit(ContactsState.error(message: errorMessage));
    } catch (e) {
      emit(ContactsState.error(message: e.toString()));
    }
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
      final errorMessage = e.response?.data?['message'] ??
          e.message ??
          'Failed to add contact. Please try again.';
      emit(ContactsState.addContactError(message: errorMessage));
    } catch (e) {
      emit(ContactsState.addContactError(message: e.toString()));
    }
  }
}
