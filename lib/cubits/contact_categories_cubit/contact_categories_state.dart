import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:snapcalls_app/features/contacts/data/models/contact_categories_response_model.dart';

part 'contact_categories_state.freezed.dart';

@freezed
class ContactCategoriesState with _$ContactCategoriesState {
  const factory ContactCategoriesState.initial() = _Initial;
  const factory ContactCategoriesState.loading() = _Loading;
  const factory ContactCategoriesState.loaded({
    required List<ContactCategoriesResponseModel> categories,
  }) = _Loaded;
  const factory ContactCategoriesState.error({
    required String message,
  }) = _Error;
}




