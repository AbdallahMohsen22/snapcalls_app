import 'dart:io';
import 'package:snapcalls_app/core/constants/api_constants.dart';
import 'package:dio/dio.dart';
import 'package:retrofit/retrofit.dart';
import 'package:snapcalls_app/features/auth/data/models/update_fcm_token_request_body.dart';
import 'package:snapcalls_app/features/auth/data/models/update_fcm_token_response_model.dart';
import 'package:snapcalls_app/features/auth/login/data/models/login_request_body.dart';
import 'package:snapcalls_app/features/auth/login/data/models/login_response_model.dart';
import 'package:snapcalls_app/features/auth/register/data/models/register_request_body.dart';
import 'package:snapcalls_app/features/auth/register/data/models/register_response_model.dart';
import 'package:snapcalls_app/features/contacts/data/models/add_category_request_body.dart';
import 'package:snapcalls_app/features/contacts/data/models/add_category_response_model.dart';
import 'package:snapcalls_app/features/contacts/data/models/add_contact_request_body.dart';
import 'package:snapcalls_app/features/contacts/data/models/add_contact_response_model.dart';
import 'package:snapcalls_app/features/contacts/data/models/contact_categories_response_model.dart';
import 'package:snapcalls_app/features/contacts/data/models/get_all_contacts_response_model.dart';
import 'package:snapcalls_app/features/home/data/models/get_all_users_response_model.dart';
import 'package:snapcalls_app/features/scheduled/data/models/add_schedule_call_request_body.dart';
import 'package:snapcalls_app/features/scheduled/data/models/add_schedule_call_response_model.dart';
import 'package:snapcalls_app/features/scheduled/data/models/get_all_scheduled_calls_response_model.dart';

part 'api_client.g.dart';

@RestApi(baseUrl: ApiConstants.apiBaseUrl)
abstract class ApiClient {
  factory ApiClient(Dio dio, {String baseUrl}) = _ApiClient;

  /// Auth
  @POST(ApiConstants.loginEndPoint)
  Future<LoginResponseModel> login(
      @Body() LoginRequestBody loginRequestBody,
      );

  @POST(ApiConstants.registerEndPoint)
  @MultiPart()
  Future<RegisterResponseModel> register(
    @Part(name: "name") String name,
    @Part(name: "email") String email,
    @Part(name: "phone") String phone,
    @Part(name: "password") String password,
    @Part(name: "password_confirmation") String passwordConfirmation,
    @Part(name: "avatar") File avatar,
    @Part(name: "fcm_token") String? fcmToken,
  );


  @POST(ApiConstants.updateFcmTokenEndPoint)
  Future<UpdateFCMTokenResponseModel> updateFcmToken(
      @Body() UpdateFCMTokenRequestBody updateFCMTokenRequestBody,
      );


  /// Contact Categories
  @GET(ApiConstants.contactCategoriesEndPoint)
  Future<ContactCategoriesResponseModel> getContactCategories();


  @GET(ApiConstants.getAllUsersEndPoint)
  Future<GetAllUsersResponseModel> getAllUsers();





  @POST(ApiConstants.contactCategoriesEndPoint)
  Future<AddCategoryResponseModel> addCategories(
      @Body() AddCategoryRequestBody addCategoryRequestBody,
      );

  ///Contacts

  @GET(ApiConstants.getAllContactsEndPoint)
  Future<GetAllContactsResponseModel> getAllContacts();


  @POST(ApiConstants.addContactEndPoint)
  Future<AddContactResponseModel> addContact(
    @Body() FormData formData,
  );


  ///Get All Scheduled Calls
  @GET(ApiConstants.getAllScheduledCallsEndPoint)
  Future<GetAllScheduledCallsResponseModel> getAllScheduledCalls(
      @Query("page") int page,
      );


  @POST(ApiConstants.addScheduledCallsEndPoint)
  Future<AddScheduleCallResponseModel> addScheduledCalls(
      @Body() AddScheduleCallRequestBody addScheduleCallRequestBody,
      );
}
