import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:snapcalls_app/features/contacts/data/models/contact_categories_response_model.dart';

part 'contact_categories_state.freezed.dart';

@freezed
class ContactCategoriesState with _$ContactCategoriesState {
  const factory ContactCategoriesState.initial() = ContactCategoriesInitial;
  const factory ContactCategoriesState.loading() = ContactCategoriesLoading;
  const factory ContactCategoriesState.loaded({
    required List<ContactCategoriesResponseModel> categories,
  }) = ContactCategoriesLoaded;
  const factory ContactCategoriesState.error({
    required String message,
  }) = ContactCategoriesError;

  // Add category states
  const factory ContactCategoriesState.addLoading() = AddCategoryLoading;
  const factory ContactCategoriesState.addSuccess() = AddCategorySuccess;
  const factory ContactCategoriesState.addError({
    required String message,
  }) = AddCategoryError;
}
