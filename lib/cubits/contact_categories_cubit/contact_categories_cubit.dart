import 'package:snapcalls_app/core/utils/api_error_message.dart';
import 'package:bloc/bloc.dart';
import 'package:snapcalls_app/core/dependency_injection/injector.dart';
import 'package:snapcalls_app/core/service/api_client.dart';
import 'package:snapcalls_app/cubits/contact_categories_cubit/contact_categories_state.dart';
import 'package:snapcalls_app/features/contacts/data/models/contact_categories_response_model.dart';
import 'package:snapcalls_app/features/contacts/data/models/add_category_request_body.dart';
import 'package:dio/dio.dart';

class ContactCategoriesCubit extends Cubit<ContactCategoriesState> {
  ContactCategoriesCubit() : super(const ContactCategoriesState.initial());

  final ApiClient _apiClient = di<ApiClient>();

  /// Bumped by [reset]; stale responses from a previous session are ignored.
  int _generation = 0;

  /// Drops the categories loaded for the previous session.
  void reset() {
    _generation++;
    if (!isClosed) emit(const ContactCategoriesState.initial());
  }

  Future<void> getContactCategories({bool isRefresh = false}) async {
    final generation = _generation;
    bool stale() => generation != _generation || isClosed;
    if (!isRefresh) {
      emit(const ContactCategoriesState.loading());
    }

    try {
      // Since the API endpoint returns a single object but categories endpoint typically returns a list,
      // we'll make a direct Dio call to handle the response properly
      final dio = di<Dio>();
      final response = await dio.get('contact-categories');
      if (stale()) return;

      List<ContactCategoriesResponseModel> categories = [];

      // Check if response is a list
      if (response.data is List) {
        categories = (response.data as List)
            .map(
              (json) => ContactCategoriesResponseModel.fromJson(
                json as Map<String, dynamic>,
              ),
            )
            .toList();
      } else if (response.data is Map<String, dynamic>) {
        // If it's a single object, wrap it in a list
        categories = [
          ContactCategoriesResponseModel.fromJson(
            response.data as Map<String, dynamic>,
          ),
        ];
      }

      emit(ContactCategoriesState.loaded(categories: categories));
    } on DioException catch (e) {
      if (stale()) return;
      emit(ContactCategoriesState.error(message: apiErrorMessage(e)));
    } catch (e) {
      if (stale()) return;
      emit(ContactCategoriesState.error(message: apiErrorMessage(e)));
    }
  }

  Future<void> addCategory(String name) async {
    emit(const ContactCategoriesState.addLoading());

    try {
      final requestBody = AddCategoryRequestBody(name: name);
      await _apiClient.addCategories(requestBody);
      emit(const ContactCategoriesState.addSuccess());
      // Refresh the list after successful addition
      await getContactCategories(isRefresh: true);
    } on DioException catch (e) {
      emit(ContactCategoriesState.addError(message: apiErrorMessage(e)));
    } catch (e) {
      emit(ContactCategoriesState.addError(message: apiErrorMessage(e)));
    }
  }
}
