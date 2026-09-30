import 'dart:io';
import 'package:dio/dio.dart';
import 'package:snapcalls_app/core/service/api_client.dart';
import 'package:snapcalls_app/features/contacts/data/models/add_contact_request_body.dart';
import 'package:snapcalls_app/features/contacts/data/models/add_contact_response_model.dart';
import 'package:snapcalls_app/features/contacts/data/models/get_all_contacts_response_model.dart';
import 'package:snapcalls_app/features/contacts/data/models/get_all_contacts_response_model.dart' show ContactModel;

class ContactsRepository {
  final ApiClient _apiClient;

  ContactsRepository(this._apiClient);

  Future<GetAllContactsResponseModel> getAllContacts({int page = 1}) async {
    return await _apiClient.getAllContacts(page);
  }

  Future<AddContactResponseModel> addContact({
    required String name,
    required String categoryId,
    required String phone,
    required String email,
    String? notes,
    File? avatar,
  }) async {
    final Map<String, dynamic> data = {
      "name": name,
      "category_id": categoryId,
      "phone": phone,
      "email": email,
      "notes": notes ?? "",
    };

    if (avatar != null) {
      data["avatar"] = await MultipartFile.fromFile(
        avatar.path,
        filename: avatar.path.split(Platform.pathSeparator).last,
      );
    }

    final formData = FormData.fromMap(data);

    return await _apiClient.addContact(formData);
  }

  Future<AddContactResponseModel> updateContact({
    required int id,
    required String name,
    required String categoryId,
    required String phone,
    required String email,
    String? notes,
    File? avatar,
  }) async {
    final Map<String, dynamic> data = {
      "name": name,
      "category_id": categoryId,
      "phone": phone,
      "email": email,
      "notes": notes ?? "",
      "_method": "PUT",
    };

    if (avatar != null) {
      data["avatar"] = await MultipartFile.fromFile(
        avatar.path,
        filename: avatar.path.split(Platform.pathSeparator).last,
      );
    }

    final formData = FormData.fromMap(data);

    return await _apiClient.updateContact(id, formData);
  }

  Future<ContactModel> getContact(int id) async {
    return await _apiClient.getContact(id);
  }

  Future<void> deleteContact(int id) async {
    return await _apiClient.deleteContact(id);
  }
}
