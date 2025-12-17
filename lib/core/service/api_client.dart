import 'package:snapcalls_app/core/constants/api_constants.dart';
import 'package:dio/dio.dart';
import 'package:retrofit/retrofit.dart';
import 'package:snapcalls_app/features/contacts/data/models/add_category_request_body.dart';
import 'package:snapcalls_app/features/contacts/data/models/add_category_response_model.dart';
import 'package:snapcalls_app/features/contacts/data/models/contact_categories_response_model.dart';

part 'api_client.g.dart';

@RestApi(baseUrl: ApiConstants.apiBaseUrl)
abstract class ApiClient {
  factory ApiClient(Dio dio, {String baseUrl}) = _ApiClient;

  @GET(ApiConstants.contactCategoriesEndPoint)
  Future<ContactCategoriesResponseModel> getContactCategories();

  @POST(ApiConstants.contactCategoriesEndPoint)
  Future<AddCategoryResponseModel> addCategories(
      @Body() AddCategoryRequestBody addCategoryRequestBody,
      );
}
