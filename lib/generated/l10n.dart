// GENERATED CODE - DO NOT MODIFY BY HAND
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'intl/messages_all.dart';

// **************************************************************************
// Generator: Flutter Intl IDE plugin
// Made by Localizely
// **************************************************************************

// ignore_for_file: non_constant_identifier_names, lines_longer_than_80_chars
// ignore_for_file: join_return_with_assignment, prefer_final_in_for_each
// ignore_for_file: avoid_redundant_argument_values, avoid_escaping_inner_quotes

class S {
  S();

  static S? _current;

  static S get current {
    assert(
      _current != null,
      'No instance of S was loaded. Try to initialize the S delegate before accessing S.current.',
    );
    return _current!;
  }

  static const AppLocalizationDelegate delegate = AppLocalizationDelegate();

  static Future<S> load(Locale locale) {
    final name = (locale.countryCode?.isEmpty ?? false)
        ? locale.languageCode
        : locale.toString();
    final localeName = Intl.canonicalizedLocale(name);
    return initializeMessages(localeName).then((_) {
      Intl.defaultLocale = localeName;
      final instance = S();
      S._current = instance;

      return instance;
    });
  }

  static S of(BuildContext context) {
    final instance = S.maybeOf(context);
    assert(
      instance != null,
      'No instance of S present in the widget tree. Did you add S.delegate in localizationsDelegates?',
    );
    return instance!;
  }

  static S? maybeOf(BuildContext context) {
    return Localizations.of<S>(context, S);
  }

  /// `success`
  String get ErrorHandler_success {
    return Intl.message(
      'success',
      name: 'ErrorHandler_success',
      desc: 'Message shown when an operation is successful.',
      args: [],
    );
  }

  /// `bad request. try again later`
  String get ErrorHandler_badRequestError {
    return Intl.message(
      'bad request. try again later',
      name: 'ErrorHandler_badRequestError',
      desc: 'Error message for a bad request from the user.',
      args: [],
    );
  }

  /// `success with not content`
  String get ErrorHandler_noContent {
    return Intl.message(
      'success with not content',
      name: 'ErrorHandler_noContent',
      desc: 'Message for successful request with no content.',
      args: [],
    );
  }

  /// `Choose an option to continue`
  String get ErrorHandler_multipleChoices {
    return Intl.message(
      'Choose an option to continue',
      name: 'ErrorHandler_multipleChoices',
      desc: 'Message shown when multiple choices are available.',
      args: [],
    );
  }

  /// `This URL is no longer available`
  String get ErrorHandler_movedPermanently {
    return Intl.message(
      'This URL is no longer available',
      name: 'ErrorHandler_movedPermanently',
      desc: 'Message for permanently moved resources.',
      args: [],
    );
  }

  /// `forbidden request. try again later`
  String get ErrorHandler_forbiddenError {
    return Intl.message(
      'forbidden request. try again later',
      name: 'ErrorHandler_forbiddenError',
      desc: 'Error message for forbidden requests.',
      args: [],
    );
  }

  /// `user unauthorized, try again later`
  String get ErrorHandler_unauthorizedError {
    return Intl.message(
      'user unauthorized, try again later',
      name: 'ErrorHandler_unauthorizedError',
      desc: 'Error message for unauthorized access.',
      args: [],
    );
  }

  /// `Payment Required`
  String get ErrorHandler_paymentRequired {
    return Intl.message(
      'Payment Required',
      name: 'ErrorHandler_paymentRequired',
      desc: 'Message shown when payment is required for access.',
      args: [],
    );
  }

  /// `unprocessable data, check it and try again`
  String get ErrorHandler_unprocessableContentError {
    return Intl.message(
      'unprocessable data, check it and try again',
      name: 'ErrorHandler_unprocessableContentError',
      desc: 'Error message for unprocessable content or invalid data.',
      args: [],
    );
  }

  /// `Invalid data, please try again`
  String get ErrorHandler_badGateway {
    return Intl.message(
      'Invalid data, please try again',
      name: 'ErrorHandler_badGateway',
      desc: 'Error message for invalid gateway data.',
      args: [],
    );
  }

  /// `Server is under maintenance`
  String get ErrorHandler_serviceUnavailable {
    return Intl.message(
      'Server is under maintenance',
      name: 'ErrorHandler_serviceUnavailable',
      desc: 'Message for when the server is unavailable due to maintenance.',
      args: [],
    );
  }

  /// `url not found, try again later`
  String get ErrorHandler_notFoundError {
    return Intl.message(
      'url not found, try again later',
      name: 'ErrorHandler_notFoundError',
      desc: 'Message for when the requested URL is not found.',
      args: [],
    );
  }

  /// `conflict found, try again later`
  String get ErrorHandler_conflictError {
    return Intl.message(
      'conflict found, try again later',
      name: 'ErrorHandler_conflictError',
      desc: 'Message shown when there is a conflict in the request.',
      args: [],
    );
  }

  /// `some thing went wrong, try again later`
  String get ErrorHandler_internalServerError {
    return Intl.message(
      'some thing went wrong, try again later',
      name: 'ErrorHandler_internalServerError',
      desc: 'Error message for internal server errors.',
      args: [],
    );
  }

  /// `some thing went wrong, try again later`
  String get ErrorHandler_unknownError {
    return Intl.message(
      'some thing went wrong, try again later',
      name: 'ErrorHandler_unknownError',
      desc: 'Message for any unknown errors that occur.',
      args: [],
    );
  }

  /// `time out, try again late`
  String get ErrorHandler_timeoutError {
    return Intl.message(
      'time out, try again late',
      name: 'ErrorHandler_timeoutError',
      desc: 'Message shown when a request times out.',
      args: [],
    );
  }

  /// `some thing went wrong, try again later`
  String get ErrorHandler_defaultError {
    return Intl.message(
      'some thing went wrong, try again later',
      name: 'ErrorHandler_defaultError',
      desc: 'Generic error message for fallback scenarios.',
      args: [],
    );
  }

  /// `cache error, try again later`
  String get ErrorHandler_cacheError {
    return Intl.message(
      'cache error, try again later',
      name: 'ErrorHandler_cacheError',
      desc: 'Error message for issues with the cache.',
      args: [],
    );
  }

  /// `Please check your internet connection`
  String get ErrorHandler_noInternetError {
    return Intl.message(
      'Please check your internet connection',
      name: 'ErrorHandler_noInternetError',
      desc: 'Message shown when there is no internet connection.',
      args: [],
    );
  }

  /// `Unsupported, please try Again later`
  String get ErrorHandler_methodNotAllowedError {
    return Intl.message(
      'Unsupported, please try Again later',
      name: 'ErrorHandler_methodNotAllowedError',
      desc: 'Message for unsupported or forbidden HTTP methods.',
      args: [],
    );
  }

  /// `Permanent redirect, method and body will not change`
  String get ErrorHandler_permanentRedirect {
    return Intl.message(
      'Permanent redirect, method and body will not change',
      name: 'ErrorHandler_permanentRedirect',
      desc: 'Message for when the resource has been permanently redirected.',
      args: [],
    );
  }

  /// `Too many requests. Please try again later.`
  String get ErrorHandler_tooManyRequests {
    return Intl.message(
      'Too many requests. Please try again later.',
      name: 'ErrorHandler_tooManyRequests',
      desc: 'Message shown when the server has received too many requests.',
      args: [],
    );
  }

  /// `Access to this resource is denied due to legal reasons.`
  String get ErrorHandler_unavailableForLegalReasons {
    return Intl.message(
      'Access to this resource is denied due to legal reasons.',
      name: 'ErrorHandler_unavailableForLegalReasons',
      desc:
          'Message shown when access to a resource is blocked for legal reasons.',
      args: [],
    );
  }

  /// `Unknown error occurred`
  String get ErrorHandler_unknownErrorOccurred {
    return Intl.message(
      'Unknown error occurred',
      name: 'ErrorHandler_unknownErrorOccurred',
      desc: 'Generic message for any unknown errors.',
      args: [],
    );
  }

  /// `Connection to server failed`
  String get ErrorHandler_connectionError {
    return Intl.message(
      'Connection to server failed',
      name: 'ErrorHandler_connectionError',
      desc: 'Message shown when the connection to the server fails.',
      args: [],
    );
  }

  /// `Request to the server was cancelled`
  String get ErrorHandler_requestError {
    return Intl.message(
      'Request to the server was cancelled',
      name: 'ErrorHandler_requestError',
      desc: 'Message for when the request is cancelled before completion.',
      args: [],
    );
  }

  /// `Connection timeout with the server`
  String get ErrorHandler_connectionTimeout {
    return Intl.message(
      'Connection timeout with the server',
      name: 'ErrorHandler_connectionTimeout',
      desc: 'Error message for when the connection times out.',
      args: [],
    );
  }

  /// `Connection to the server failed due to internet connection`
  String get ErrorHandler_connectionToServerFailed {
    return Intl.message(
      'Connection to the server failed due to internet connection',
      name: 'ErrorHandler_connectionToServerFailed',
      desc: 'Message when the server connection fails due to network issues.',
      args: [],
    );
  }

  /// `Receive timeout in connection with the server`
  String get ErrorHandler_receiveTimeout {
    return Intl.message(
      'Receive timeout in connection with the server',
      name: 'ErrorHandler_receiveTimeout',
      desc: 'Message for when a receive timeout occurs in a server connection.',
      args: [],
    );
  }

  /// `Send timeout in connection with the server`
  String get ErrorHandler_sendTimeout {
    return Intl.message(
      'Send timeout in connection with the server',
      name: 'ErrorHandler_sendTimeout',
      desc: 'Message for when a send timeout occurs in a server connection.',
      args: [],
    );
  }

  /// `Something went wrong`
  String get ErrorHandler_somethingWentWrong {
    return Intl.message(
      'Something went wrong',
      name: 'ErrorHandler_somethingWentWrong',
      desc: 'Generic error message for any unspecified issues.',
      args: [],
    );
  }

  /// `Error Occurred!`
  String get ErrorWidgets_errorOccurred {
    return Intl.message(
      'Error Occurred!',
      name: 'ErrorWidgets_errorOccurred',
      desc: 'Message displayed when an error occurs.',
      args: [],
    );
  }

  /// `Error Summary`
  String get ErrorWidgets_errorSummary {
    return Intl.message(
      'Error Summary',
      name: 'ErrorWidgets_errorSummary',
      desc: 'Label for a section summarizing an error.',
      args: [],
    );
  }

  /// `Error Context`
  String get ErrorWidgets_errorContext {
    return Intl.message(
      'Error Context',
      name: 'ErrorWidgets_errorContext',
      desc: 'Label for a section describing the error\'s context.',
      args: [],
    );
  }

  /// `Exception`
  String get ErrorWidgets_exception {
    return Intl.message(
      'Exception',
      name: 'ErrorWidgets_exception',
      desc: 'Label for an exception that caused the error.',
      args: [],
    );
  }

  /// `Error Code`
  String get ErrorWidgets_errorCode {
    return Intl.message(
      'Error Code',
      name: 'ErrorWidgets_errorCode',
      desc: 'Label for displaying the error code.',
      args: [],
    );
  }

  /// `No Internet Connection`
  String get NoInternetWidget_noInternetConnection {
    return Intl.message(
      'No Internet Connection',
      name: 'NoInternetWidget_noInternetConnection',
      desc: 'Message shown when there is no internet connection.',
      args: [],
    );
  }

  /// `Something wrong with your connection, Please try again after a moment`
  String get NoInternetWidget_checkInternetConnection {
    return Intl.message(
      'Something wrong with your connection, Please try again after a moment',
      name: 'NoInternetWidget_checkInternetConnection',
      desc: 'Message instructing the user to check their internet connection.',
      args: [],
    );
  }

  /// `Error: {errCode}, {err}`
  String GeneralMessages_error(Object errCode, Object err) {
    return Intl.message(
      'Error: $errCode, $err',
      name: 'GeneralMessages_error',
      desc:
          'General error message displaying error code and error description.',
      args: [errCode, err],
    );
  }

  /// `No image available`
  String get GeneralMessages_noImageAvailable {
    return Intl.message(
      'No image available',
      name: 'GeneralMessages_noImageAvailable',
      desc: 'Message shown when an image is unavailable.',
      args: [],
    );
  }

  /// `Error {errCode}`
  String GeneralMessages_stateError(Object errCode) {
    return Intl.message(
      'Error $errCode',
      name: 'GeneralMessages_stateError',
      desc:
          'General error message displaying error code on cubit state errors.',
      args: [errCode],
    );
  }

  /// `Error: {errCode}`
  String general_error(int errCode) {
    return Intl.message(
      'Error: $errCode',
      name: 'general_error',
      desc: '',
      args: [errCode],
    );
  }

  /// `Error`
  String get error {
    return Intl.message('Error', name: 'error', desc: '', args: []);
  }

  /// `Success`
  String get success {
    return Intl.message('Success', name: 'success', desc: '', args: []);
  }

  /// `Carak`
  String get carak {
    return Intl.message(
      'Carak',
      name: 'carak',
      desc: 'Application name',
      args: [],
    );
  }

  /// `Success`
  String get errorHandler_success {
    return Intl.message(
      'Success',
      name: 'errorHandler_success',
      desc: '',
      args: [],
    );
  }

  /// `Bad request. Try again later.`
  String get errorHandler_badRequest {
    return Intl.message(
      'Bad request. Try again later.',
      name: 'errorHandler_badRequest',
      desc: '',
      args: [],
    );
  }

  /// `Success with no content.`
  String get errorHandler_noContent {
    return Intl.message(
      'Success with no content.',
      name: 'errorHandler_noContent',
      desc: '',
      args: [],
    );
  }

  /// `Choose an option to continue.`
  String get errorHandler_multipleChoices {
    return Intl.message(
      'Choose an option to continue.',
      name: 'errorHandler_multipleChoices',
      desc: '',
      args: [],
    );
  }

  /// `This URL is no longer available.`
  String get errorHandler_movedPermanently {
    return Intl.message(
      'This URL is no longer available.',
      name: 'errorHandler_movedPermanently',
      desc: '',
      args: [],
    );
  }

  /// `Forbidden request. Try again later.`
  String get errorHandler_forbidden {
    return Intl.message(
      'Forbidden request. Try again later.',
      name: 'errorHandler_forbidden',
      desc: '',
      args: [],
    );
  }

  /// `User unauthorized. Try again later.`
  String get errorHandler_unauthorized {
    return Intl.message(
      'User unauthorized. Try again later.',
      name: 'errorHandler_unauthorized',
      desc: '',
      args: [],
    );
  }

  /// `Payment required.`
  String get errorHandler_paymentRequired {
    return Intl.message(
      'Payment required.',
      name: 'errorHandler_paymentRequired',
      desc: '',
      args: [],
    );
  }

  /// `Unprocessable data. Check and try again.`
  String get errorHandler_unprocessableContent {
    return Intl.message(
      'Unprocessable data. Check and try again.',
      name: 'errorHandler_unprocessableContent',
      desc: '',
      args: [],
    );
  }

  /// `Invalid data. Please try again.`
  String get errorHandler_badGateway {
    return Intl.message(
      'Invalid data. Please try again.',
      name: 'errorHandler_badGateway',
      desc: '',
      args: [],
    );
  }

  /// `Server is under maintenance.`
  String get errorHandler_serviceUnavailable {
    return Intl.message(
      'Server is under maintenance.',
      name: 'errorHandler_serviceUnavailable',
      desc: '',
      args: [],
    );
  }

  /// `URL not found. Try again later.`
  String get errorHandler_notFound {
    return Intl.message(
      'URL not found. Try again later.',
      name: 'errorHandler_notFound',
      desc: '',
      args: [],
    );
  }

  /// `Conflict found. Try again later.`
  String get errorHandler_conflict {
    return Intl.message(
      'Conflict found. Try again later.',
      name: 'errorHandler_conflict',
      desc: '',
      args: [],
    );
  }

  /// `Something went wrong. Please try again later.`
  String get errorHandler_internalServerError {
    return Intl.message(
      'Something went wrong. Please try again later.',
      name: 'errorHandler_internalServerError',
      desc: '',
      args: [],
    );
  }

  /// `Something went wrong. Please try again later.`
  String get errorHandler_genericError {
    return Intl.message(
      'Something went wrong. Please try again later.',
      name: 'errorHandler_genericError',
      desc: '',
      args: [],
    );
  }

  /// `Request timed out. Try again later.`
  String get errorHandler_timeout {
    return Intl.message(
      'Request timed out. Try again later.',
      name: 'errorHandler_timeout',
      desc: '',
      args: [],
    );
  }

  /// `Cache error. Try again later.`
  String get errorHandler_cacheError {
    return Intl.message(
      'Cache error. Try again later.',
      name: 'errorHandler_cacheError',
      desc: '',
      args: [],
    );
  }

  /// `Please check your internet connection.`
  String get errorHandler_noInternet {
    return Intl.message(
      'Please check your internet connection.',
      name: 'errorHandler_noInternet',
      desc: '',
      args: [],
    );
  }

  /// `Unsupported. Please try again later.`
  String get errorHandler_methodNotAllowed {
    return Intl.message(
      'Unsupported. Please try again later.',
      name: 'errorHandler_methodNotAllowed',
      desc: '',
      args: [],
    );
  }

  /// `Permanent redirect. Method and body will not change.`
  String get errorHandler_permanentRedirect {
    return Intl.message(
      'Permanent redirect. Method and body will not change.',
      name: 'errorHandler_permanentRedirect',
      desc: '',
      args: [],
    );
  }

  /// `Too many requests. Please try again later.`
  String get errorHandler_tooManyRequests {
    return Intl.message(
      'Too many requests. Please try again later.',
      name: 'errorHandler_tooManyRequests',
      desc: '',
      args: [],
    );
  }

  /// `Access denied due to legal reasons.`
  String get errorHandler_unavailableForLegalReasons {
    return Intl.message(
      'Access denied due to legal reasons.',
      name: 'errorHandler_unavailableForLegalReasons',
      desc: '',
      args: [],
    );
  }

  /// `An unknown error occurred.`
  String get errorHandler_unknownError {
    return Intl.message(
      'An unknown error occurred.',
      name: 'errorHandler_unknownError',
      desc: '',
      args: [],
    );
  }

  /// `Connection to the server failed.`
  String get errorHandler_connectionError {
    return Intl.message(
      'Connection to the server failed.',
      name: 'errorHandler_connectionError',
      desc: '',
      args: [],
    );
  }

  /// `Request to the server was cancelled.`
  String get errorHandler_requestCancelled {
    return Intl.message(
      'Request to the server was cancelled.',
      name: 'errorHandler_requestCancelled',
      desc: '',
      args: [],
    );
  }

  /// `Connection timeout with the server.`
  String get errorHandler_connectionTimeout {
    return Intl.message(
      'Connection timeout with the server.',
      name: 'errorHandler_connectionTimeout',
      desc: '',
      args: [],
    );
  }

  /// `Receive timeout in connection with the server.`
  String get errorHandler_receiveTimeout {
    return Intl.message(
      'Receive timeout in connection with the server.',
      name: 'errorHandler_receiveTimeout',
      desc: '',
      args: [],
    );
  }

  /// `Send timeout in connection with the server.`
  String get errorHandler_sendTimeout {
    return Intl.message(
      'Send timeout in connection with the server.',
      name: 'errorHandler_sendTimeout',
      desc: '',
      args: [],
    );
  }

  /// `Something went wrong.`
  String get errorHandler_somethingWentWrong {
    return Intl.message(
      'Something went wrong.',
      name: 'errorHandler_somethingWentWrong',
      desc: '',
      args: [],
    );
  }

  /// `An error occurred!`
  String get errorWidgets_errorOccurred {
    return Intl.message(
      'An error occurred!',
      name: 'errorWidgets_errorOccurred',
      desc: '',
      args: [],
    );
  }

  /// `Error Summary`
  String get errorWidgets_errorSummary {
    return Intl.message(
      'Error Summary',
      name: 'errorWidgets_errorSummary',
      desc: '',
      args: [],
    );
  }

  /// `Error Context`
  String get errorWidgets_errorContext {
    return Intl.message(
      'Error Context',
      name: 'errorWidgets_errorContext',
      desc: '',
      args: [],
    );
  }

  /// `Exception`
  String get errorWidgets_exception {
    return Intl.message(
      'Exception',
      name: 'errorWidgets_exception',
      desc: '',
      args: [],
    );
  }

  /// `Error Code`
  String get errorWidgets_errorCode {
    return Intl.message(
      'Error Code',
      name: 'errorWidgets_errorCode',
      desc: '',
      args: [],
    );
  }

  /// `OK`
  String get common_ok {
    return Intl.message('OK', name: 'common_ok', desc: '', args: []);
  }

  /// `Cancel`
  String get common_cancel {
    return Intl.message('Cancel', name: 'common_cancel', desc: '', args: []);
  }

  /// `Yes`
  String get common_yes {
    return Intl.message('Yes', name: 'common_yes', desc: '', args: []);
  }

  /// `No`
  String get common_no {
    return Intl.message('No', name: 'common_no', desc: '', args: []);
  }

  /// `Success`
  String get common_success {
    return Intl.message('Success', name: 'common_success', desc: '', args: []);
  }

  /// `Error`
  String get common_error {
    return Intl.message('Error', name: 'common_error', desc: '', args: []);
  }

  /// `Next`
  String get common_next {
    return Intl.message('Next', name: 'common_next', desc: '', args: []);
  }

  /// `Confirm`
  String get common_confirm {
    return Intl.message('Confirm', name: 'common_confirm', desc: '', args: []);
  }

  /// `Something went wrong. Please restart the app.`
  String get common_somethingWentWrong {
    return Intl.message(
      'Something went wrong. Please restart the app.',
      name: 'common_somethingWentWrong',
      desc: '',
      args: [],
    );
  }

  /// `Ready to explore?`
  String get readyToExplore {
    return Intl.message(
      'Ready to explore?',
      name: 'readyToExplore',
      desc: '',
      args: [],
    );
  }

  /// `Registration by phone number`
  String get registrationByPhoneNumber {
    return Intl.message(
      'Registration by phone number',
      name: 'registrationByPhoneNumber',
      desc: '',
      args: [],
    );
  }

  /// `Login`
  String get login {
    return Intl.message('Login', name: 'login', desc: '', args: []);
  }

  /// `Phone Number`
  String get phoneNumber {
    return Intl.message(
      'Phone Number',
      name: 'phoneNumber',
      desc: '',
      args: [],
    );
  }

  /// `Password`
  String get password {
    return Intl.message('Password', name: 'password', desc: '', args: []);
  }

  /// `Don't have an account,`
  String get dontHaveAnAccount {
    return Intl.message(
      'Don\'t have an account,',
      name: 'dontHaveAnAccount',
      desc: '',
      args: [],
    );
  }

  /// `Remember Me`
  String get rememberMe {
    return Intl.message('Remember Me', name: 'rememberMe', desc: '', args: []);
  }

  /// `Forgot password?`
  String get forgotPasswordQuestion {
    return Intl.message(
      'Forgot password?',
      name: 'forgotPasswordQuestion',
      desc: '',
      args: [],
    );
  }

  /// `Forgot password`
  String get forgotPasswordWord {
    return Intl.message(
      'Forgot password',
      name: 'forgotPasswordWord',
      desc: '',
      args: [],
    );
  }

  /// `Please enter your phone number`
  String get pleaseEnterYourPhoneNumber {
    return Intl.message(
      'Please enter your phone number',
      name: 'pleaseEnterYourPhoneNumber',
      desc: '',
      args: [],
    );
  }

  /// `Please enter a valid phone number`
  String get pleaseEnterAValidPhoneNumber {
    return Intl.message(
      'Please enter a valid phone number',
      name: 'pleaseEnterAValidPhoneNumber',
      desc: '',
      args: [],
    );
  }

  /// `Please enter your password`
  String get pleaseEnterYourPassword {
    return Intl.message(
      'Please enter your password',
      name: 'pleaseEnterYourPassword',
      desc: '',
      args: [],
    );
  }

  /// `Password must be at least 8 characters`
  String get passwordMustBeAtLeast8Characters {
    return Intl.message(
      'Password must be at least 8 characters',
      name: 'passwordMustBeAtLeast8Characters',
      desc: '',
      args: [],
    );
  }

  /// `Register`
  String get register {
    return Intl.message('Register', name: 'register', desc: '', args: []);
  }

  /// `First Name`
  String get firstName {
    return Intl.message('First Name', name: 'firstName', desc: '', args: []);
  }

  /// `Last Name`
  String get lastName {
    return Intl.message('Last Name', name: 'lastName', desc: '', args: []);
  }

  /// `Email`
  String get email {
    return Intl.message('Email', name: 'email', desc: '', args: []);
  }

  /// `By creating an account, you agree to our Terms of Use and Privacy Policy`
  String get checkPrivacy {
    return Intl.message(
      'By creating an account, you agree to our Terms of Use and Privacy Policy',
      name: 'checkPrivacy',
      desc: '',
      args: [],
    );
  }

  /// `Our Privacy and Condition`
  String get privacyAndCondition {
    return Intl.message(
      'Our Privacy and Condition',
      name: 'privacyAndCondition',
      desc: '',
      args: [],
    );
  }

  /// `Password Confirmation`
  String get passwordConfirmation {
    return Intl.message(
      'Password Confirmation',
      name: 'passwordConfirmation',
      desc: '',
      args: [],
    );
  }

  /// `Already have an account,`
  String get alreadyHaveAnAccount {
    return Intl.message(
      'Already have an account,',
      name: 'alreadyHaveAnAccount',
      desc: '',
      args: [],
    );
  }

  /// `Phone number already registered`
  String get phoneNumberAlreadyRegistered {
    return Intl.message(
      'Phone number already registered',
      name: 'phoneNumberAlreadyRegistered',
      desc: '',
      args: [],
    );
  }

  /// `Please enter your first name`
  String get pleaseEnterYourFirstName {
    return Intl.message(
      'Please enter your first name',
      name: 'pleaseEnterYourFirstName',
      desc: '',
      args: [],
    );
  }

  /// `Please enter your last name`
  String get pleaseEnterYourLastName {
    return Intl.message(
      'Please enter your last name',
      name: 'pleaseEnterYourLastName',
      desc: '',
      args: [],
    );
  }

  /// `Please enter your email`
  String get pleaseEnterYourEmail {
    return Intl.message(
      'Please enter your email',
      name: 'pleaseEnterYourEmail',
      desc: '',
      args: [],
    );
  }

  /// `Please enter a valid email`
  String get pleaseEnterAValidEmail {
    return Intl.message(
      'Please enter a valid email',
      name: 'pleaseEnterAValidEmail',
      desc: '',
      args: [],
    );
  }

  /// `Please confirm your password`
  String get pleaseConfirmYourPassword {
    return Intl.message(
      'Please confirm your password',
      name: 'pleaseConfirmYourPassword',
      desc: '',
      args: [],
    );
  }

  /// `Passwords do not match`
  String get passwordsDoNotMatch {
    return Intl.message(
      'Passwords do not match',
      name: 'passwordsDoNotMatch',
      desc: '',
      args: [],
    );
  }

  /// `Enter the code`
  String get enterTheCode {
    return Intl.message(
      'Enter the code',
      name: 'enterTheCode',
      desc: '',
      args: [],
    );
  }

  /// `OTP is sent to <a>{phoneNumber}</a>`
  String enterThe4NumbersThatWereSentToYourPhone(Object phoneNumber) {
    return Intl.message(
      'OTP is sent to <a>$phoneNumber</a>',
      name: 'enterThe4NumbersThatWereSentToYourPhone',
      desc: '',
      args: [phoneNumber],
    );
  }

  /// `Enter confirmation code`
  String get enterConfirmationCode {
    return Intl.message(
      'Enter confirmation code',
      name: 'enterConfirmationCode',
      desc: '',
      args: [],
    );
  }

  /// `Didn't receive the verification code? <a>Resend the verification code</a>`
  String get didntReceiveTheVerificationCoderesendTheVerificationCode {
    return Intl.message(
      'Didn\'t receive the verification code? <a>Resend the verification code</a>',
      name: 'didntReceiveTheVerificationCoderesendTheVerificationCode',
      desc: '',
      args: [],
    );
  }

  /// `Please enter the activation code`
  String get pleaseEnterTheActivationCode {
    return Intl.message(
      'Please enter the activation code',
      name: 'pleaseEnterTheActivationCode',
      desc: '',
      args: [],
    );
  }

  /// `Forgot Password`
  String get forgot {
    return Intl.message('Forgot Password', name: 'forgot', desc: '', args: []);
  }

  /// `Continue`
  String get continueBtn {
    return Intl.message('Continue', name: 'continueBtn', desc: '', args: []);
  }

  /// `Change Password`
  String get changePassword {
    return Intl.message(
      'Change Password',
      name: 'changePassword',
      desc: '',
      args: [],
    );
  }

  /// `New Password`
  String get newPassword {
    return Intl.message(
      'New Password',
      name: 'newPassword',
      desc: '',
      args: [],
    );
  }

  /// `Enter new password`
  String get enterNewPassword {
    return Intl.message(
      'Enter new password',
      name: 'enterNewPassword',
      desc: '',
      args: [],
    );
  }

  /// `New Password Confirmation`
  String get newPasswordConfirmation {
    return Intl.message(
      'New Password Confirmation',
      name: 'newPasswordConfirmation',
      desc: '',
      args: [],
    );
  }

  /// `Please enter your new password`
  String get pleaseEnterYourNewPassword {
    return Intl.message(
      'Please enter your new password',
      name: 'pleaseEnterYourNewPassword',
      desc: '',
      args: [],
    );
  }

  /// `Resend OTP`
  String get resendOtp {
    return Intl.message('Resend OTP', name: 'resendOtp', desc: '', args: []);
  }

  /// `Enter OTP Code`
  String get enterOtpCode {
    return Intl.message(
      'Enter OTP Code',
      name: 'enterOtpCode',
      desc: '',
      args: [],
    );
  }

  /// `OTP is sent to <a>{phoneNumber}</a>`
  String otpIsSendTo(Object phoneNumber) {
    return Intl.message(
      'OTP is sent to <a>$phoneNumber</a>',
      name: 'otpIsSendTo',
      desc: '',
      args: [phoneNumber],
    );
  }

  /// `Please confirm your new password`
  String get pleaseConfirmYourNewPassword {
    return Intl.message(
      'Please confirm your new password',
      name: 'pleaseConfirmYourNewPassword',
      desc: '',
      args: [],
    );
  }

  /// `Passwords does not match`
  String get passwordsDoesNotMatch {
    return Intl.message(
      'Passwords does not match',
      name: 'passwordsDoesNotMatch',
      desc: '',
      args: [],
    );
  }

  /// `Hello\n<a>{userName}</a>`
  String hello(Object userName) {
    return Intl.message(
      'Hello\n<a>$userName</a>',
      name: 'hello',
      desc: '',
      args: [userName],
    );
  }

  /// `Find a Home, Apartment`
  String get findAHomeApartment {
    return Intl.message(
      'Find a Home, Apartment',
      name: 'findAHomeApartment',
      desc: '',
      args: [],
    );
  }

  /// `Add an ad`
  String get addAnAd {
    return Intl.message('Add an ad', name: 'addAnAd', desc: '', args: []);
  }

  /// `{price} <a>/Month</a>`
  String pricePerMonth(Object price) {
    return Intl.message(
      '$price <a>/Month</a>',
      name: 'pricePerMonth',
      desc: '',
      args: [price],
    );
  }

  /// `Sell`
  String get sell {
    return Intl.message('Sell', name: 'sell', desc: '', args: []);
  }

  /// `Rent`
  String get rent {
    return Intl.message('Rent', name: 'rent', desc: '', args: []);
  }

  /// `Per Month`
  String get perMonth {
    return Intl.message('Per Month', name: 'perMonth', desc: '', args: []);
  }

  /// `Location and Utilities`
  String get locationAndUtilities {
    return Intl.message(
      'Location and Utilities',
      name: 'locationAndUtilities',
      desc: '',
      args: [],
    );
  }

  /// `Evaluations`
  String get evaluations {
    return Intl.message('Evaluations', name: 'evaluations', desc: '', args: []);
  }

  /// `View all`
  String get viewAll {
    return Intl.message('View all', name: 'viewAll', desc: '', args: []);
  }

  /// `{ratingCount} Rating`
  String rating(Object ratingCount) {
    return Intl.message(
      '$ratingCount Rating',
      name: 'rating',
      desc: '',
      args: [ratingCount],
    );
  }

  /// `{location} away from your location`
  String awayFromYourLocation(Object location) {
    return Intl.message(
      '$location away from your location',
      name: 'awayFromYourLocation',
      desc: '',
      args: [location],
    );
  }

  /// `Call Now`
  String get callNow {
    return Intl.message('Call Now', name: 'callNow', desc: '', args: []);
  }

  /// `Are you sure you want to close the app?`
  String get areYouSureYouWantToCloseTheApp {
    return Intl.message(
      'Are you sure you want to close the app?',
      name: 'areYouSureYouWantToCloseTheApp',
      desc: '',
      args: [],
    );
  }

  /// `Yes`
  String get yes {
    return Intl.message('Yes', name: 'yes', desc: '', args: []);
  }

  /// `No`
  String get no {
    return Intl.message('No', name: 'no', desc: '', args: []);
  }

  /// `Favorites`
  String get bookmarks {
    return Intl.message('Favorites', name: 'bookmarks', desc: '', args: []);
  }

  /// `Settings`
  String get settings {
    return Intl.message('Settings', name: 'settings', desc: '', args: []);
  }

  /// `Language`
  String get language {
    return Intl.message('Language', name: 'language', desc: '', args: []);
  }

  /// `Delete Account`
  String get deleteAccount {
    return Intl.message(
      'Delete Account',
      name: 'deleteAccount',
      desc: '',
      args: [],
    );
  }

  /// `Are you sure you want to delete your account?`
  String get areYouSureYouWantToDeleteYourAccount {
    return Intl.message(
      'Are you sure you want to delete your account?',
      name: 'areYouSureYouWantToDeleteYourAccount',
      desc: '',
      args: [],
    );
  }

  /// `Logout`
  String get logout {
    return Intl.message('Logout', name: 'logout', desc: '', args: []);
  }

  /// `My Ads`
  String get myAds {
    return Intl.message('My Ads', name: 'myAds', desc: '', args: []);
  }

  /// `Confirm`
  String get confirm {
    return Intl.message('Confirm', name: 'confirm', desc: '', args: []);
  }

  /// `Next`
  String get next {
    return Intl.message('Next', name: 'next', desc: '', args: []);
  }

  /// `Your property has been successfully added`
  String get yourPropertyHasBeenSuccessfullyAdded {
    return Intl.message(
      'Your property has been successfully added',
      name: 'yourPropertyHasBeenSuccessfullyAdded',
      desc: '',
      args: [],
    );
  }

  /// `Finish`
  String get finish {
    return Intl.message('Finish', name: 'finish', desc: '', args: []);
  }

  /// `Add more`
  String get addMore {
    return Intl.message('Add more', name: 'addMore', desc: '', args: []);
  }

  /// `Hello, Fill in the details of your <a>property</a>`
  String get helloFillInTheDetailsOfYourProperty {
    return Intl.message(
      'Hello, Fill in the details of your <a>property</a>',
      name: 'helloFillInTheDetailsOfYourProperty',
      desc: '',
      args: [],
    );
  }

  /// `Property Description`
  String get propertyDescription {
    return Intl.message(
      'Property Description',
      name: 'propertyDescription',
      desc: '',
      args: [],
    );
  }

  /// `Property Type`
  String get propertyType {
    return Intl.message(
      'Property Type',
      name: 'propertyType',
      desc: '',
      args: [],
    );
  }

  /// `Where is the <a>location</a>?`
  String get whereIsTheLocation {
    return Intl.message(
      'Where is the <a>location</a>?',
      name: 'whereIsTheLocation',
      desc: '',
      args: [],
    );
  }

  /// `Add <a>photos</a> of your property`
  String get addPhotosOfYourProperty {
    return Intl.message(
      'Add <a>photos</a> of your property',
      name: 'addPhotosOfYourProperty',
      desc: '',
      args: [],
    );
  }

  /// `Almost done. Continue filling out the information`
  String get almostDoneContinueFillingOutTheInformation {
    return Intl.message(
      'Almost done. Continue filling out the information',
      name: 'almostDoneContinueFillingOutTheInformation',
      desc: '',
      args: [],
    );
  }

  /// `Rental price`
  String get rentalPrice {
    return Intl.message(
      'Rental price',
      name: 'rentalPrice',
      desc: '',
      args: [],
    );
  }

  /// `Property Details`
  String get propertyDetails {
    return Intl.message(
      'Property Details',
      name: 'propertyDetails',
      desc: '',
      args: [],
    );
  }

  /// `Environment/Facilities`
  String get environmentFacilities {
    return Intl.message(
      'Environment/Facilities',
      name: 'environmentFacilities',
      desc: '',
      args: [],
    );
  }

  /// `Personal Account`
  String get personalAccount {
    return Intl.message(
      'Personal Account',
      name: 'personalAccount',
      desc: '',
      args: [],
    );
  }

  /// `Legal Divisions`
  String get legalDivisions {
    return Intl.message(
      'Legal Divisions',
      name: 'legalDivisions',
      desc: '',
      args: [],
    );
  }

  /// `Search`
  String get search {
    return Intl.message('Search', name: 'search', desc: '', args: []);
  }

  /// `Search for name or number`
  String get searchFor {
    return Intl.message(
      'Search for name or number',
      name: 'searchFor',
      desc: '',
      args: [],
    );
  }

  /// `Brief`
  String get brief {
    return Intl.message('Brief', name: 'brief', desc: '', args: []);
  }

  /// `Ratings`
  String get ratings {
    return Intl.message('Ratings', name: 'ratings', desc: '', args: []);
  }

  /// `Social Media Links`
  String get socialMediaLinks {
    return Intl.message(
      'Social Media Links',
      name: 'socialMediaLinks',
      desc: '',
      args: [],
    );
  }

  /// `Facebook`
  String get facebook {
    return Intl.message('Facebook', name: 'facebook', desc: '', args: []);
  }

  /// `Twitter`
  String get twitter {
    return Intl.message('Twitter', name: 'twitter', desc: '', args: []);
  }

  /// `YouTube`
  String get youtube {
    return Intl.message('YouTube', name: 'youtube', desc: '', args: []);
  }

  /// `Instagram`
  String get instagram {
    return Intl.message('Instagram', name: 'instagram', desc: '', args: []);
  }

  /// `Snapchat`
  String get snapchat {
    return Intl.message('Snapchat', name: 'snapchat', desc: '', args: []);
  }

  /// `TikTok`
  String get tiktok {
    return Intl.message('TikTok', name: 'tiktok', desc: '', args: []);
  }

  /// `Pinterest`
  String get pinterest {
    return Intl.message('Pinterest', name: 'pinterest', desc: '', args: []);
  }

  /// `About Us`
  String get aboutUs {
    return Intl.message('About Us', name: 'aboutUs', desc: '', args: []);
  }

  /// `Real state offices`
  String get realStateOffices {
    return Intl.message(
      'Real state offices',
      name: 'realStateOffices',
      desc: '',
      args: [],
    );
  }

  /// `Best Construction Companies`
  String get bestConstructionCompanies {
    return Intl.message(
      'Best Construction Companies',
      name: 'bestConstructionCompanies',
      desc: '',
      args: [],
    );
  }

  /// `Real Estates`
  String get realEstates {
    return Intl.message(
      'Real Estates',
      name: 'realEstates',
      desc: '',
      args: [],
    );
  }

  /// `Update Ad`
  String get updateAd {
    return Intl.message('Update Ad', name: 'updateAd', desc: '', args: []);
  }

  /// `Change Status`
  String get changeStatus {
    return Intl.message(
      'Change Status',
      name: 'changeStatus',
      desc: '',
      args: [],
    );
  }

  /// `Delete Ad`
  String get deleteAd {
    return Intl.message('Delete Ad', name: 'deleteAd', desc: '', args: []);
  }

  /// `Add your review`
  String get addYourReview {
    return Intl.message(
      'Add your review',
      name: 'addYourReview',
      desc: '',
      args: [],
    );
  }

  /// `Submit Review`
  String get submitReview {
    return Intl.message(
      'Submit Review',
      name: 'submitReview',
      desc: '',
      args: [],
    );
  }

  /// `Electricity`
  String get electricity {
    return Intl.message('Electricity', name: 'electricity', desc: '', args: []);
  }

  /// `Water Supply`
  String get waterSupply {
    return Intl.message(
      'Water Supply',
      name: 'waterSupply',
      desc: '',
      args: [],
    );
  }

  /// `Gas Supply`
  String get gasSupply {
    return Intl.message('Gas Supply', name: 'gasSupply', desc: '', args: []);
  }

  /// `Sewage System`
  String get sewageSystem {
    return Intl.message(
      'Sewage System',
      name: 'sewageSystem',
      desc: '',
      args: [],
    );
  }

  /// `Internet/Wi-Fi`
  String get internetWiFi {
    return Intl.message(
      'Internet/Wi-Fi',
      name: 'internetWiFi',
      desc: '',
      args: [],
    );
  }

  /// `Cable TV`
  String get cableTV {
    return Intl.message('Cable TV', name: 'cableTV', desc: '', args: []);
  }

  /// `Solar Power`
  String get solarPower {
    return Intl.message('Solar Power', name: 'solarPower', desc: '', args: []);
  }

  /// `Trash Collection`
  String get trashCollection {
    return Intl.message(
      'Trash Collection',
      name: 'trashCollection',
      desc: '',
      args: [],
    );
  }

  /// `Recycling Services`
  String get recyclingServices {
    return Intl.message(
      'Recycling Services',
      name: 'recyclingServices',
      desc: '',
      args: [],
    );
  }

  /// `Heating`
  String get heating {
    return Intl.message('Heating', name: 'heating', desc: '', args: []);
  }

  /// `Air Conditioning`
  String get airConditioning {
    return Intl.message(
      'Air Conditioning',
      name: 'airConditioning',
      desc: '',
      args: [],
    );
  }

  /// `Smart Home Features`
  String get smartHomeFeatures {
    return Intl.message(
      'Smart Home Features',
      name: 'smartHomeFeatures',
      desc: '',
      args: [],
    );
  }

  /// `Fully Furnished`
  String get fullyFurnished {
    return Intl.message(
      'Fully Furnished',
      name: 'fullyFurnished',
      desc: '',
      args: [],
    );
  }

  /// `Modern Kitchen`
  String get modernKitchen {
    return Intl.message(
      'Modern Kitchen',
      name: 'modernKitchen',
      desc: '',
      args: [],
    );
  }

  /// `Walk-in Closet`
  String get walkInCloset {
    return Intl.message(
      'Walk-in Closet',
      name: 'walkInCloset',
      desc: '',
      args: [],
    );
  }

  /// `Laundry Room`
  String get laundryRoom {
    return Intl.message(
      'Laundry Room',
      name: 'laundryRoom',
      desc: '',
      args: [],
    );
  }

  /// `Home Office`
  String get homeOffice {
    return Intl.message('Home Office', name: 'homeOffice', desc: '', args: []);
  }

  /// `Fireplace`
  String get fireplace {
    return Intl.message('Fireplace', name: 'fireplace', desc: '', args: []);
  }

  /// `Elevator`
  String get elevator {
    return Intl.message('Elevator', name: 'elevator', desc: '', args: []);
  }

  /// `Gym/Fitness Center`
  String get gymFitnessCenter {
    return Intl.message(
      'Gym/Fitness Center',
      name: 'gymFitnessCenter',
      desc: '',
      args: [],
    );
  }

  /// `Sauna/Steam Room`
  String get saunaSteamRoom {
    return Intl.message(
      'Sauna/Steam Room',
      name: 'saunaSteamRoom',
      desc: '',
      args: [],
    );
  }

  /// `Indoor Pool`
  String get indoorPool {
    return Intl.message('Indoor Pool', name: 'indoorPool', desc: '', args: []);
  }

  /// `Home Theater`
  String get homeTheater {
    return Intl.message(
      'Home Theater',
      name: 'homeTheater',
      desc: '',
      args: [],
    );
  }

  /// `Security System`
  String get securitySystem {
    return Intl.message(
      'Security System',
      name: 'securitySystem',
      desc: '',
      args: [],
    );
  }

  /// `Pet-Friendly Features`
  String get petFriendlyFeatures {
    return Intl.message(
      'Pet-Friendly Features',
      name: 'petFriendlyFeatures',
      desc: '',
      args: [],
    );
  }

  /// `Balcony/Terrace`
  String get balconyTerrace {
    return Intl.message(
      'Balcony/Terrace',
      name: 'balconyTerrace',
      desc: '',
      args: [],
    );
  }

  /// `Garden/Yard`
  String get gardenYard {
    return Intl.message('Garden/Yard', name: 'gardenYard', desc: '', args: []);
  }

  /// `Swimming Pool`
  String get swimmingPool {
    return Intl.message(
      'Swimming Pool',
      name: 'swimmingPool',
      desc: '',
      args: [],
    );
  }

  /// `Parking (Garage, Driveway, Covered Parking)`
  String get parking {
    return Intl.message(
      'Parking (Garage, Driveway, Covered Parking)',
      name: 'parking',
      desc: '',
      args: [],
    );
  }

  /// `Playground`
  String get playground {
    return Intl.message('Playground', name: 'playground', desc: '', args: []);
  }

  /// `BBQ Area`
  String get bbqArea {
    return Intl.message('BBQ Area', name: 'bbqArea', desc: '', args: []);
  }

  /// `Outdoor Seating`
  String get outdoorSeating {
    return Intl.message(
      'Outdoor Seating',
      name: 'outdoorSeating',
      desc: '',
      args: [],
    );
  }

  /// `Private Beach Access`
  String get privateBeachAccess {
    return Intl.message(
      'Private Beach Access',
      name: 'privateBeachAccess',
      desc: '',
      args: [],
    );
  }

  /// `Rooftop Deck`
  String get rooftopDeck {
    return Intl.message(
      'Rooftop Deck',
      name: 'rooftopDeck',
      desc: '',
      args: [],
    );
  }

  /// `Fenced Yard`
  String get fencedYard {
    return Intl.message('Fenced Yard', name: 'fencedYard', desc: '', args: []);
  }

  /// `24/7 Security`
  String get security24_7 {
    return Intl.message(
      '24/7 Security',
      name: 'security24_7',
      desc: '',
      args: [],
    );
  }

  /// `Gated Community`
  String get gatedCommunity {
    return Intl.message(
      'Gated Community',
      name: 'gatedCommunity',
      desc: '',
      args: [],
    );
  }

  /// `Clubhouse`
  String get clubhouse {
    return Intl.message('Clubhouse', name: 'clubhouse', desc: '', args: []);
  }

  /// `Shared Gym`
  String get sharedGym {
    return Intl.message('Shared Gym', name: 'sharedGym', desc: '', args: []);
  }

  /// `Shared Pool`
  String get sharedPool {
    return Intl.message('Shared Pool', name: 'sharedPool', desc: '', args: []);
  }

  /// `Tennis/Basketball Court`
  String get tennisBasketballCourt {
    return Intl.message(
      'Tennis/Basketball Court',
      name: 'tennisBasketballCourt',
      desc: '',
      args: [],
    );
  }

  /// `Walking/Jogging Trails`
  String get walkingJoggingTrails {
    return Intl.message(
      'Walking/Jogging Trails',
      name: 'walkingJoggingTrails',
      desc: '',
      args: [],
    );
  }

  /// `Dog Park`
  String get dogPark {
    return Intl.message('Dog Park', name: 'dogPark', desc: '', args: []);
  }

  /// `Concierge Service`
  String get conciergeService {
    return Intl.message(
      'Concierge Service',
      name: 'conciergeService',
      desc: '',
      args: [],
    );
  }

  /// `Community Garden`
  String get communityGarden {
    return Intl.message(
      'Community Garden',
      name: 'communityGarden',
      desc: '',
      args: [],
    );
  }

  /// `Event Spaces`
  String get eventSpaces {
    return Intl.message(
      'Event Spaces',
      name: 'eventSpaces',
      desc: '',
      args: [],
    );
  }

  /// `Bike Storage`
  String get bikeStorage {
    return Intl.message(
      'Bike Storage',
      name: 'bikeStorage',
      desc: '',
      args: [],
    );
  }

  /// `Car Charging Stations (EV Charging)`
  String get carChargingStations {
    return Intl.message(
      'Car Charging Stations (EV Charging)',
      name: 'carChargingStations',
      desc: '',
      args: [],
    );
  }

  /// `High-Speed Internet`
  String get highSpeedInternet {
    return Intl.message(
      'High-Speed Internet',
      name: 'highSpeedInternet',
      desc: '',
      args: [],
    );
  }

  /// `Conference Rooms`
  String get conferenceRooms {
    return Intl.message(
      'Conference Rooms',
      name: 'conferenceRooms',
      desc: '',
      args: [],
    );
  }

  /// `Reception Area`
  String get receptionArea {
    return Intl.message(
      'Reception Area',
      name: 'receptionArea',
      desc: '',
      args: [],
    );
  }

  /// `Cafeteria`
  String get cafeteria {
    return Intl.message('Cafeteria', name: 'cafeteria', desc: '', args: []);
  }

  /// `Parking Lot`
  String get parkingLot {
    return Intl.message('Parking Lot', name: 'parkingLot', desc: '', args: []);
  }

  /// `Security Services`
  String get securityServices {
    return Intl.message(
      'Security Services',
      name: 'securityServices',
      desc: '',
      args: [],
    );
  }

  /// `Restrooms`
  String get restrooms {
    return Intl.message('Restrooms', name: 'restrooms', desc: '', args: []);
  }

  /// `Storage Space`
  String get storageSpace {
    return Intl.message(
      'Storage Space',
      name: 'storageSpace',
      desc: '',
      args: [],
    );
  }

  /// `Wheelchair Accessibility`
  String get wheelchairAccessibility {
    return Intl.message(
      'Wheelchair Accessibility',
      name: 'wheelchairAccessibility',
      desc: '',
      args: [],
    );
  }

  /// `Energy-Efficient Appliances`
  String get energyEfficientAppliances {
    return Intl.message(
      'Energy-Efficient Appliances',
      name: 'energyEfficientAppliances',
      desc: '',
      args: [],
    );
  }

  /// `Water-Efficient Fixtures`
  String get waterEfficientFixtures {
    return Intl.message(
      'Water-Efficient Fixtures',
      name: 'waterEfficientFixtures',
      desc: '',
      args: [],
    );
  }

  /// `Green Building Certification (LEED, ENERGY STAR)`
  String get greenBuildingCertification {
    return Intl.message(
      'Green Building Certification (LEED, ENERGY STAR)',
      name: 'greenBuildingCertification',
      desc: '',
      args: [],
    );
  }

  /// `Proximity to Public Transport`
  String get proximityToPublicTransport {
    return Intl.message(
      'Proximity to Public Transport',
      name: 'proximityToPublicTransport',
      desc: '',
      args: [],
    );
  }

  /// `Proximity to Schools`
  String get proximityToSchools {
    return Intl.message(
      'Proximity to Schools',
      name: 'proximityToSchools',
      desc: '',
      args: [],
    );
  }

  /// `Proximity to Shopping Centers`
  String get proximityToShoppingCenters {
    return Intl.message(
      'Proximity to Shopping Centers',
      name: 'proximityToShoppingCenters',
      desc: '',
      args: [],
    );
  }

  /// `Proximity to Hospitals`
  String get proximityToHospitals {
    return Intl.message(
      'Proximity to Hospitals',
      name: 'proximityToHospitals',
      desc: '',
      args: [],
    );
  }

  /// `Proximity to Parks`
  String get proximityToParks {
    return Intl.message(
      'Proximity to Parks',
      name: 'proximityToParks',
      desc: '',
      args: [],
    );
  }

  /// `Noise Reduction Features`
  String get noiseReductionFeatures {
    return Intl.message(
      'Noise Reduction Features',
      name: 'noiseReductionFeatures',
      desc: '',
      args: [],
    );
  }

  /// `No Reviews`
  String get noReviews {
    return Intl.message('No Reviews', name: 'noReviews', desc: '', args: []);
  }

  /// `Be the first to review this property`
  String get beTheFirstToReviewThisProperty {
    return Intl.message(
      'Be the first to review this property',
      name: 'beTheFirstToReviewThisProperty',
      desc: '',
      args: [],
    );
  }

  /// `Categories`
  String get categories {
    return Intl.message('Categories', name: 'categories', desc: '', args: []);
  }

  /// `Construction Companies`
  String get constructionCompanies {
    return Intl.message(
      'Construction Companies',
      name: 'constructionCompanies',
      desc: '',
      args: [],
    );
  }

  /// `Real Estate Offices`
  String get realEstateOffices {
    return Intl.message(
      'Real Estate Offices',
      name: 'realEstateOffices',
      desc: '',
      args: [],
    );
  }

  /// `Pin is incorrect`
  String get pinIsIncorrect {
    return Intl.message(
      'Pin is incorrect',
      name: 'pinIsIncorrect',
      desc: '',
      args: [],
    );
  }

  /// `Skip`
  String get skip {
    return Intl.message('Skip', name: 'skip', desc: '', args: []);
  }

  /// `Bedroom`
  String get bedroom {
    return Intl.message('Bedroom', name: 'bedroom', desc: '', args: []);
  }

  /// `Bathroom`
  String get bathroom {
    return Intl.message('Bathroom', name: 'bathroom', desc: '', args: []);
  }

  /// `Kitchen`
  String get kitchen {
    return Intl.message('Kitchen', name: 'kitchen', desc: '', args: []);
  }

  /// `Living Room`
  String get livingRoom {
    return Intl.message('Living Room', name: 'livingRoom', desc: '', args: []);
  }

  /// `Balcony`
  String get balcony {
    return Intl.message('Balcony', name: 'balcony', desc: '', args: []);
  }

  /// `Ignore`
  String get ignore {
    return Intl.message('Ignore', name: 'ignore', desc: '', args: []);
  }

  /// `Do not show again`
  String get doNotShowAgain {
    return Intl.message(
      'Do not show again',
      name: 'doNotShowAgain',
      desc: '',
      args: [],
    );
  }

  /// `Start your journey to connect without \nlimits – join now and get closer to those who matter most.`
  String get startYourJourney {
    return Intl.message(
      'Start your journey to connect without \nlimits – join now and get closer to those who matter most.',
      name: 'startYourJourney',
      desc: '',
      args: [],
    );
  }

  /// `Better call management, better productivity`
  String get betterCallManagement {
    return Intl.message(
      'Better call management, better productivity',
      name: 'betterCallManagement',
      desc: '',
      args: [],
    );
  }

  /// `Your car broke down? Don't worry, we will take you there`
  String get yourCarBrokeDown {
    return Intl.message(
      'Your car broke down? Don\'t worry, we will take you there',
      name: 'yourCarBrokeDown',
      desc: '',
      args: [],
    );
  }

  /// `Start`
  String get start {
    return Intl.message('Start', name: 'start', desc: '', args: []);
  }

  /// `Don't let the cost stop you... with Cark, we've fixed it for you`
  String get doNotLetTheCostStopYou {
    return Intl.message(
      'Don\'t let the cost stop you... with Cark, we\'ve fixed it for you',
      name: 'doNotLetTheCostStopYou',
      desc: '',
      args: [],
    );
  }

  /// `Welcome To Carak`
  String get welcomeToCarak {
    return Intl.message(
      'Welcome To Carak',
      name: 'welcomeToCarak',
      desc: '',
      args: [],
    );
  }

  /// `Contact us`
  String get contactUs {
    return Intl.message('Contact us', name: 'contactUs', desc: '', args: []);
  }

  /// `Others`
  String get others {
    return Intl.message('Others', name: 'others', desc: '', args: []);
  }

  /// `Address`
  String get address {
    return Intl.message('Address', name: 'address', desc: '', args: []);
  }

  /// `Whatsapp`
  String get whatsapp {
    return Intl.message('Whatsapp', name: 'whatsapp', desc: '', args: []);
  }

  /// `Search now`
  String get searchNow {
    return Intl.message('Search now', name: 'searchNow', desc: '', args: []);
  }

  /// `Select the type of ad you want to add`
  String get selectTheTypeOfAdYouWantToAdd {
    return Intl.message(
      'Select the type of ad you want to add',
      name: 'selectTheTypeOfAdYouWantToAdd',
      desc: '',
      args: [],
    );
  }

  /// `Normal Ad`
  String get normalAd {
    return Intl.message('Normal Ad', name: 'normalAd', desc: '', args: []);
  }

  /// `Featured Ad`
  String get featuredAd {
    return Intl.message('Featured Ad', name: 'featuredAd', desc: '', args: []);
  }

  /// `Real Estate Company name`
  String get officeName {
    return Intl.message(
      'Real Estate Company name',
      name: 'officeName',
      desc: '',
      args: [],
    );
  }

  /// `Real Estate Company address`
  String get officeAddress {
    return Intl.message(
      'Real Estate Company address',
      name: 'officeAddress',
      desc: '',
      args: [],
    );
  }

  /// `User`
  String get registerAsUser {
    return Intl.message('User', name: 'registerAsUser', desc: '', args: []);
  }

  /// `Real Estate Company`
  String get registerAsOffice {
    return Intl.message(
      'Real Estate Company',
      name: 'registerAsOffice',
      desc: '',
      args: [],
    );
  }

  /// `Call now on Whatsapp`
  String get callNowOnWhatsapp {
    return Intl.message(
      'Call now on Whatsapp',
      name: 'callNowOnWhatsapp',
      desc: '',
      args: [],
    );
  }

  /// `Price`
  String get price {
    return Intl.message('Price', name: 'price', desc: '', args: []);
  }

  /// `No units found`
  String get noUnitsFound {
    return Intl.message(
      'No units found',
      name: 'noUnitsFound',
      desc: '',
      args: [],
    );
  }

  /// `{count, plural, =0 {just now} =1 {1 second ago} other {{count} seconds ago}}`
  String timeAgo(num count) {
    return Intl.plural(
      count,
      zero: 'just now',
      one: '1 second ago',
      other: '$count seconds ago',
      name: 'timeAgo',
      desc: 'Time ago messages with pluralization',
      args: [count],
    );
  }

  /// `{count, plural, =1 {1 minute ago} other {{count} minutes ago}}`
  String timeAgoMinute(num count) {
    return Intl.plural(
      count,
      one: '1 minute ago',
      other: '$count minutes ago',
      name: 'timeAgoMinute',
      desc: '',
      args: [count],
    );
  }

  /// `{count, plural, =1 {1 hour ago} other {{count} hours ago}}`
  String timeAgoHour(num count) {
    return Intl.plural(
      count,
      one: '1 hour ago',
      other: '$count hours ago',
      name: 'timeAgoHour',
      desc: '',
      args: [count],
    );
  }

  /// `{count, plural, =1 {1 day ago} other {{count} days ago}}`
  String timeAgoDay(num count) {
    return Intl.plural(
      count,
      one: '1 day ago',
      other: '$count days ago',
      name: 'timeAgoDay',
      desc: '',
      args: [count],
    );
  }

  /// `Your password changing request was sent to the admins, they will contact you soon`
  String get changePassRequestSuccess {
    return Intl.message(
      'Your password changing request was sent to the admins, they will contact you soon',
      name: 'changePassRequestSuccess',
      desc: '',
      args: [],
    );
  }

  /// `Property description must be added`
  String get propertyDescriptionMustBeAdded {
    return Intl.message(
      'Property description must be added',
      name: 'propertyDescriptionMustBeAdded',
      desc: '',
      args: [],
    );
  }

  /// `Price must be added`
  String get priceMustBeAdded {
    return Intl.message(
      'Price must be added',
      name: 'priceMustBeAdded',
      desc: '',
      args: [],
    );
  }

  /// `Selected Location`
  String get selectedLocation {
    return Intl.message(
      'Selected Location',
      name: 'selectedLocation',
      desc: '',
      args: [],
    );
  }

  /// `Location permission is denied.`
  String get locationPermissionIsDenied {
    return Intl.message(
      'Location permission is denied.',
      name: 'locationPermissionIsDenied',
      desc: '',
      args: [],
    );
  }

  /// `Location service is disabled.`
  String get locationServiceIsDisabled {
    return Intl.message(
      'Location service is disabled.',
      name: 'locationServiceIsDisabled',
      desc: '',
      args: [],
    );
  }

  /// `Property Images`
  String get propertyImages {
    return Intl.message(
      'Property Images',
      name: 'propertyImages',
      desc: '',
      args: [],
    );
  }

  /// `Property Images Must Be Added`
  String get propertyImagesMustBeAdded {
    return Intl.message(
      'Property Images Must Be Added',
      name: 'propertyImagesMustBeAdded',
      desc: '',
      args: [],
    );
  }

  /// `Call`
  String get call {
    return Intl.message('Call', name: 'call', desc: '', args: []);
  }

  /// `Engineering Offices`
  String get engineeringOffices {
    return Intl.message(
      'Engineering Offices',
      name: 'engineeringOffices',
      desc: '',
      args: [],
    );
  }

  /// `Continue as a guest`
  String get continueAsAGuest {
    return Intl.message(
      'Continue as a guest',
      name: 'continueAsAGuest',
      desc: '',
      args: [],
    );
  }

  /// `Select area`
  String get selectArea {
    return Intl.message('Select area', name: 'selectArea', desc: '', args: []);
  }

  /// `Create Ad Form (Individuals)`
  String get createAdFormIndividuals {
    return Intl.message(
      'Create Ad Form (Individuals)',
      name: 'createAdFormIndividuals',
      desc: '',
      args: [],
    );
  }

  /// `Terms of addition`
  String get termsOfAddition {
    return Intl.message(
      'Terms of addition',
      name: 'termsOfAddition',
      desc: '',
      args: [],
    );
  }

  /// `Why do you want to delete this ad?`
  String get whyDoYouWantToDeleteThisAd {
    return Intl.message(
      'Why do you want to delete this ad?',
      name: 'whyDoYouWantToDeleteThisAd',
      desc: '',
      args: [],
    );
  }

  /// `Sold`
  String get sold {
    return Intl.message('Sold', name: 'sold', desc: '', args: []);
  }

  /// `Changed my mind`
  String get changedMyMind {
    return Intl.message(
      'Changed my mind',
      name: 'changedMyMind',
      desc: '',
      args: [],
    );
  }

  /// `Include property-related images only (optional field)`
  String get includePropertyImagesOnly {
    return Intl.message(
      'Include property-related images only (optional field)',
      name: 'includePropertyImagesOnly',
      desc: '',
      args: [],
    );
  }

  /// `Enter the price in the correct format (optional field)`
  String get enterPriceCorrectly {
    return Intl.message(
      'Enter the price in the correct format (optional field)',
      name: 'enterPriceCorrectly',
      desc: '',
      args: [],
    );
  }

  /// `Enter the area, purpose, type, and details`
  String get enterBasicDetails {
    return Intl.message(
      'Enter the area, purpose, type, and details',
      name: 'enterBasicDetails',
      desc: '',
      args: [],
    );
  }

  /// `Select the area, purpose, type, and category accurately`
  String get selectDetailsAccurately {
    return Intl.message(
      'Select the area, purpose, type, and category accurately',
      name: 'selectDetailsAccurately',
      desc: '',
      args: [],
    );
  }

  /// `Mention details such as the area/size`
  String get mentionAreaSize {
    return Intl.message(
      'Mention details such as the area/size',
      name: 'mentionAreaSize',
      desc: '',
      args: [],
    );
  }

  /// `Please write in simple and clear Arabic language`
  String get writeInSimpleArabic {
    return Intl.message(
      'Please write in simple and clear Arabic language',
      name: 'writeInSimpleArabic',
      desc: '',
      args: [],
    );
  }

  /// `Scroll for more`
  String get scrollForMore {
    return Intl.message(
      'Scroll for more',
      name: 'scrollForMore',
      desc: '',
      args: [],
    );
  }

  /// `IQD`
  String get iqd {
    return Intl.message('IQD', name: 'iqd', desc: '', args: []);
  }

  /// `check out this ad https://akark.coddiv.com/product/{productId}`
  String shareLink(Object productId) {
    return Intl.message(
      'check out this ad https://akark.coddiv.com/product/$productId',
      name: 'shareLink',
      desc: '',
      args: [productId],
    );
  }

  /// `Check out this ad`
  String get checkOutThisAd {
    return Intl.message(
      'Check out this ad',
      name: 'checkOutThisAd',
      desc: '',
      args: [],
    );
  }

  /// `Saled`
  String get saled {
    return Intl.message('Saled', name: 'saled', desc: '', args: []);
  }

  /// `Add Image(s)`
  String get addImages {
    return Intl.message('Add Image(s)', name: 'addImages', desc: '', args: []);
  }

  /// `Whatsapp Chat`
  String get whatsappChat {
    return Intl.message(
      'Whatsapp Chat',
      name: 'whatsappChat',
      desc: '',
      args: [],
    );
  }

  /// `Month`
  String get month {
    return Intl.message('Month', name: 'month', desc: '', args: []);
  }

  /// `Featured`
  String get featured {
    return Intl.message('Featured', name: 'featured', desc: '', args: []);
  }

  /// `Hello, I'm interested in your property *{description}* listed at *{price} IQD*. Could you please provide more details? \nhttps://akark.coddiv.com/product/{id}`
  String whatsappMessage(Object description, Object price, Object id) {
    return Intl.message(
      'Hello, I\'m interested in your property *$description* listed at *$price IQD*. Could you please provide more details? \nhttps://akark.coddiv.com/product/$id',
      name: 'whatsappMessage',
      desc: '',
      args: [description, price, id],
    );
  }

  /// `Pending`
  String get pending {
    return Intl.message('Pending', name: 'pending', desc: '', args: []);
  }

  /// `Approved`
  String get approved {
    return Intl.message('Approved', name: 'approved', desc: '', args: []);
  }

  /// `Rejected`
  String get rejected {
    return Intl.message('Rejected', name: 'rejected', desc: '', args: []);
  }

  /// `Notifications`
  String get notifications {
    return Intl.message(
      'Notifications',
      name: 'notifications',
      desc: '',
      args: [],
    );
  }

  /// `You have no notifications yet`
  String get youHaveNoNotificationsYet {
    return Intl.message(
      'You have no notifications yet',
      name: 'youHaveNoNotificationsYet',
      desc: '',
      args: [],
    );
  }

  /// `Region`
  String get region {
    return Intl.message('Region', name: 'region', desc: '', args: []);
  }

  /// `Home`
  String get home {
    return Intl.message('Home', name: 'home', desc: '', args: []);
  }

  /// `Profile`
  String get profile {
    return Intl.message('Profile', name: 'profile', desc: '', args: []);
  }

  /// `Chats`
  String get chats {
    return Intl.message('Chats', name: 'chats', desc: '', args: []);
  }

  /// `Public Auctions`
  String get publicAuctions {
    return Intl.message(
      'Public Auctions',
      name: 'publicAuctions',
      desc: '',
      args: [],
    );
  }

  /// `New Ads`
  String get newAds {
    return Intl.message('New Ads', name: 'newAds', desc: '', args: []);
  }

  /// `Display Ad`
  String get displayAd {
    return Intl.message('Display Ad', name: 'displayAd', desc: '', args: []);
  }

  /// `More`
  String get more {
    return Intl.message('More', name: 'more', desc: '', args: []);
  }

  /// `Join`
  String get join {
    return Intl.message('Join', name: 'join', desc: '', args: []);
  }

  /// `Share`
  String get share {
    return Intl.message('Share', name: 'share', desc: '', args: []);
  }

  /// `Packages`
  String get packages {
    return Intl.message('Packages', name: 'packages', desc: '', args: []);
  }

  /// `Blog`
  String get blog {
    return Intl.message('Blog', name: 'blog', desc: '', args: []);
  }

  /// `Create Ad`
  String get createAd {
    return Intl.message('Create Ad', name: 'createAd', desc: '', args: []);
  }

  /// `Select Ad Type`
  String get selectAdType {
    return Intl.message(
      'Select Ad Type',
      name: 'selectAdType',
      desc: '',
      args: [],
    );
  }

  /// `Buy`
  String get buy {
    return Intl.message('Buy', name: 'buy', desc: '', args: []);
  }

  /// `Auction`
  String get auction {
    return Intl.message('Auction', name: 'auction', desc: '', args: []);
  }

  /// `Trade`
  String get trade {
    return Intl.message('Trade', name: 'trade', desc: '', args: []);
  }

  /// `Ad Title`
  String get adTitle {
    return Intl.message('Ad Title', name: 'adTitle', desc: '', args: []);
  }

  /// `Ad Description`
  String get adDescription {
    return Intl.message(
      'Ad Description',
      name: 'adDescription',
      desc: '',
      args: [],
    );
  }

  /// `Status`
  String get status {
    return Intl.message('Status', name: 'status', desc: '', args: []);
  }

  /// `New`
  String get New {
    return Intl.message('New', name: 'New', desc: '', args: []);
  }

  /// `Used`
  String get used {
    return Intl.message('Used', name: 'used', desc: '', args: []);
  }

  /// `ad`
  String get ad {
    return Intl.message('ad', name: 'ad', desc: '', args: []);
  }

  /// `Select Type`
  String get selectType {
    return Intl.message('Select Type', name: 'selectType', desc: '', args: []);
  }

  /// `Cancel`
  String get cancel {
    return Intl.message('Cancel', name: 'cancel', desc: '', args: []);
  }

  /// `Create new account`
  String get createNewAccount {
    return Intl.message(
      'Create new account',
      name: 'createNewAccount',
      desc: '',
      args: [],
    );
  }

  /// `compare between items`
  String get compareBetweenItems {
    return Intl.message(
      'compare between items',
      name: 'compareBetweenItems',
      desc: '',
      args: [],
    );
  }

  /// `Please enter OTP`
  String get pleaseEnterOtp {
    return Intl.message(
      'Please enter OTP',
      name: 'pleaseEnterOtp',
      desc: '',
      args: [],
    );
  }

  /// `OTP must be 6 digits`
  String get otpMustBe6Digits {
    return Intl.message(
      'OTP must be 6 digits',
      name: 'otpMustBe6Digits',
      desc: '',
      args: [],
    );
  }

  /// `seconds`
  String get seconds {
    return Intl.message('seconds', name: 'seconds', desc: '', args: []);
  }

  /// `OTP resent successfully`
  String get otpResentSuccessfully {
    return Intl.message(
      'OTP resent successfully',
      name: 'otpResentSuccessfully',
      desc: '',
      args: [],
    );
  }

  /// `Welcome,`
  String get welcome {
    return Intl.message('Welcome,', name: 'welcome', desc: '', args: []);
  }

  /// `Create New Account`
  String get create_account {
    return Intl.message(
      'Create New Account',
      name: 'create_account',
      desc: '',
      args: [],
    );
  }

  /// `I don't have an account, create one`
  String get no_account {
    return Intl.message(
      'I don\'t have an account, create one',
      name: 'no_account',
      desc: '',
      args: [],
    );
  }

  /// `Email or Mobile Number`
  String get email_or_phone {
    return Intl.message(
      'Email or Mobile Number',
      name: 'email_or_phone',
      desc: '',
      args: [],
    );
  }

  /// `Forgot Password?`
  String get forgot_password {
    return Intl.message(
      'Forgot Password?',
      name: 'forgot_password',
      desc: '',
      args: [],
    );
  }

  /// `Remember Me`
  String get remember_me {
    return Intl.message('Remember Me', name: 'remember_me', desc: '', args: []);
  }

  /// `Reset Password`
  String get reset_password {
    return Intl.message(
      'Reset Password',
      name: 'reset_password',
      desc: '',
      args: [],
    );
  }

  /// `Enter New Password`
  String get new_password {
    return Intl.message(
      'Enter New Password',
      name: 'new_password',
      desc: '',
      args: [],
    );
  }

  /// `Confirm New Password`
  String get confirm_password {
    return Intl.message(
      'Confirm New Password',
      name: 'confirm_password',
      desc: '',
      args: [],
    );
  }

  /// `Enter OTP Code`
  String get otp_enter {
    return Intl.message(
      'Enter OTP Code',
      name: 'otp_enter',
      desc: '',
      args: [],
    );
  }

  /// `Resend?`
  String get resend {
    return Intl.message('Resend?', name: 'resend', desc: '', args: []);
  }

  /// `Services`
  String get services {
    return Intl.message('Services', name: 'services', desc: '', args: []);
  }

  /// `Service Details`
  String get service_details {
    return Intl.message(
      'Service Details',
      name: 'service_details',
      desc: '',
      args: [],
    );
  }

  /// `Service Price`
  String get service_price {
    return Intl.message(
      'Service Price',
      name: 'service_price',
      desc: '',
      args: [],
    );
  }

  /// `Service Features`
  String get service_features {
    return Intl.message(
      'Service Features',
      name: 'service_features',
      desc: '',
      args: [],
    );
  }

  /// `Payment Details`
  String get payment_details {
    return Intl.message(
      'Payment Details',
      name: 'payment_details',
      desc: '',
      args: [],
    );
  }

  /// `Secure Payment`
  String get secure_payment {
    return Intl.message(
      'Secure Payment',
      name: 'secure_payment',
      desc: '',
      args: [],
    );
  }

  /// `Bank Card Number`
  String get bank_card_number {
    return Intl.message(
      'Bank Card Number',
      name: 'bank_card_number',
      desc: '',
      args: [],
    );
  }

  /// `CVV Code`
  String get cvv_code {
    return Intl.message('CVV Code', name: 'cvv_code', desc: '', args: []);
  }

  /// `Expiry Date`
  String get expiry_date {
    return Intl.message('Expiry Date', name: 'expiry_date', desc: '', args: []);
  }

  /// `Add Coupon Code`
  String get coupon_code {
    return Intl.message(
      'Add Coupon Code',
      name: 'coupon_code',
      desc: '',
      args: [],
    );
  }

  /// `Schedule Order`
  String get schedule_order {
    return Intl.message(
      'Schedule Order',
      name: 'schedule_order',
      desc: '',
      args: [],
    );
  }

  /// `I agree to the Terms & Conditions`
  String get agree_terms {
    return Intl.message(
      'I agree to the Terms & Conditions',
      name: 'agree_terms',
      desc: '',
      args: [],
    );
  }

  /// `Step 1 - Complete Booking`
  String get step1 {
    return Intl.message(
      'Step 1 - Complete Booking',
      name: 'step1',
      desc: '',
      args: [],
    );
  }

  /// `Step 2 - Select Location`
  String get step2 {
    return Intl.message(
      'Step 2 - Select Location',
      name: 'step2',
      desc: '',
      args: [],
    );
  }

  /// `Step 3 - Review Information`
  String get step3 {
    return Intl.message(
      'Step 3 - Review Information',
      name: 'step3',
      desc: '',
      args: [],
    );
  }

  /// `Total Cost`
  String get total_cost {
    return Intl.message('Total Cost', name: 'total_cost', desc: '', args: []);
  }

  /// `Subtotal`
  String get sub_total {
    return Intl.message('Subtotal', name: 'sub_total', desc: '', args: []);
  }

  /// `Service Fee`
  String get service_fee {
    return Intl.message('Service Fee', name: 'service_fee', desc: '', args: []);
  }

  /// `Grand Total (VAT included)`
  String get grand_total {
    return Intl.message(
      'Grand Total (VAT included)',
      name: 'grand_total',
      desc: '',
      args: [],
    );
  }

  /// `How was your experience with us?`
  String get feedback {
    return Intl.message(
      'How was your experience with us?',
      name: 'feedback',
      desc: '',
      args: [],
    );
  }

  /// `Excellent`
  String get excellent {
    return Intl.message('Excellent', name: 'excellent', desc: '', args: []);
  }

  /// `Very Good`
  String get very_good {
    return Intl.message('Very Good', name: 'very_good', desc: '', args: []);
  }

  /// `Good`
  String get good {
    return Intl.message('Good', name: 'good', desc: '', args: []);
  }

  /// `Bad`
  String get bad {
    return Intl.message('Bad', name: 'bad', desc: '', args: []);
  }

  /// `Comment`
  String get comment {
    return Intl.message('Comment', name: 'comment', desc: '', args: []);
  }

  /// `Thank you for your time`
  String get thank_you {
    return Intl.message(
      'Thank you for your time',
      name: 'thank_you',
      desc: '',
      args: [],
    );
  }

  /// `About the App`
  String get about_app {
    return Intl.message('About the App', name: 'about_app', desc: '', args: []);
  }

  /// `Privacy Policy`
  String get privacy_policy {
    return Intl.message(
      'Privacy Policy',
      name: 'privacy_policy',
      desc: '',
      args: [],
    );
  }

  /// `Technical Support`
  String get support {
    return Intl.message(
      'Technical Support',
      name: 'support',
      desc: '',
      args: [],
    );
  }

  /// `Send`
  String get send {
    return Intl.message('Send', name: 'send', desc: '', args: []);
  }

  /// `Back`
  String get back {
    return Intl.message('Back', name: 'back', desc: '', args: []);
  }

  /// `Are you sure you want to exit?`
  String get are_you_sure_exit {
    return Intl.message(
      'Are you sure you want to exit?',
      name: 'are_you_sure_exit',
      desc: '',
      args: [],
    );
  }

  /// `Requests`
  String get requests {
    return Intl.message('Requests', name: 'requests', desc: '', args: []);
  }

  /// `request`
  String get request {
    return Intl.message('request', name: 'request', desc: '', args: []);
  }

  /// `Request Details`
  String get request_details {
    return Intl.message(
      'Request Details',
      name: 'request_details',
      desc: '',
      args: [],
    );
  }

  /// `Store`
  String get store {
    return Intl.message('Store', name: 'store', desc: '', args: []);
  }

  /// `Loading`
  String get loading {
    return Intl.message('Loading', name: 'loading', desc: '', args: []);
  }

  /// `Unknown`
  String get un_known {
    return Intl.message('Unknown', name: 'un_known', desc: '', args: []);
  }

  /// `Maintenance`
  String get maintenance_services {
    return Intl.message(
      'Maintenance',
      name: 'maintenance_services',
      desc: '',
      args: [],
    );
  }

  /// `Emergency services`
  String get emergency_services {
    return Intl.message(
      'Emergency services',
      name: 'emergency_services',
      desc: '',
      args: [],
    );
  }

  /// `Tires and wheels`
  String get tires_and_wheels {
    return Intl.message(
      'Tires and wheels',
      name: 'tires_and_wheels',
      desc: '',
      args: [],
    );
  }

  /// `Spare Parts`
  String get spare_parts {
    return Intl.message('Spare Parts', name: 'spare_parts', desc: '', args: []);
  }

  /// `Tires & Wheels`
  String get tires_wheels {
    return Intl.message(
      'Tires & Wheels',
      name: 'tires_wheels',
      desc: '',
      args: [],
    );
  }

  /// `Technician Services`
  String get technician_services {
    return Intl.message(
      'Technician Services',
      name: 'technician_services',
      desc: '',
      args: [],
    );
  }

  /// `On-Site Service`
  String get on_site_service {
    return Intl.message(
      'On-Site Service',
      name: 'on_site_service',
      desc: '',
      args: [],
    );
  }

  /// `All`
  String get all {
    return Intl.message('All', name: 'all', desc: '', args: []);
  }

  /// `Confirm Order`
  String get confirm_order {
    return Intl.message(
      'Confirm Order',
      name: 'confirm_order',
      desc: '',
      args: [],
    );
  }

  /// `Service Advantages`
  String get service_advantages {
    return Intl.message(
      'Service Advantages',
      name: 'service_advantages',
      desc: '',
      args: [],
    );
  }

  /// `With Cark, you no longer need to worry about tires! We offer high-quality tire replacement, wheel alignment, and wheel alignment services, delivered quickly and efficiently, whether at the center or at your location. You can choose from the best brands, and our technical teams guarantee safe installation and optimal performance for your vehicle, so you can drive with peace of mind.`
  String get service_description {
    return Intl.message(
      'With Cark, you no longer need to worry about tires! We offer high-quality tire replacement, wheel alignment, and wheel alignment services, delivered quickly and efficiently, whether at the center or at your location. You can choose from the best brands, and our technical teams guarantee safe installation and optimal performance for your vehicle, so you can drive with peace of mind.',
      name: 'service_description',
      desc: '',
      args: [],
    );
  }

  /// `First Step`
  String get first_step {
    return Intl.message('First Step', name: 'first_step', desc: '', args: []);
  }

  /// `Complete Booking`
  String get complete_booking {
    return Intl.message(
      'Complete Booking',
      name: 'complete_booking',
      desc: '',
      args: [],
    );
  }

  /// `Request Schedule`
  String get requestSchedule {
    return Intl.message(
      'Request Schedule',
      name: 'requestSchedule',
      desc: '',
      args: [],
    );
  }

  /// `I agree on`
  String get i_agree_on {
    return Intl.message('I agree on', name: 'i_agree_on', desc: '', args: []);
  }

  /// `Terms and Conditions`
  String get terms_and_conditions {
    return Intl.message(
      'Terms and Conditions',
      name: 'terms_and_conditions',
      desc: '',
      args: [],
    );
  }

  /// `Bank Details`
  String get bank_details {
    return Intl.message(
      'Bank Details',
      name: 'bank_details',
      desc: '',
      args: [],
    );
  }

  /// `Card Number`
  String get card_number {
    return Intl.message('Card Number', name: 'card_number', desc: '', args: []);
  }

  /// `CVV`
  String get cvv {
    return Intl.message('CVV', name: 'cvv', desc: '', args: []);
  }

  /// `Add Coupon Code`
  String get add_coupon_code {
    return Intl.message(
      'Add Coupon Code',
      name: 'add_coupon_code',
      desc: '',
      args: [],
    );
  }

  /// `Payment Method`
  String get payment_method {
    return Intl.message(
      'Payment Method',
      name: 'payment_method',
      desc: '',
      args: [],
    );
  }

  /// `Amount reserved via Xescrow`
  String get amount_reserved {
    return Intl.message(
      'Amount reserved via Xescrow',
      name: 'amount_reserved',
      desc: '',
      args: [],
    );
  }

  /// `Meeting takes place between both parties to deliver the product`
  String get meeting_delivery {
    return Intl.message(
      'Meeting takes place between both parties to deliver the product',
      name: 'meeting_delivery',
      desc: '',
      args: [],
    );
  }

  /// `A fee of SAR 3.67 will be deducted from your card to verify it. The amount will be refunded immediately.`
  String get A_fee_of_SAR_will_be_deducted_from_your_card {
    return Intl.message(
      'A fee of SAR 3.67 will be deducted from your card to verify it. The amount will be refunded immediately.',
      name: 'A_fee_of_SAR_will_be_deducted_from_your_card',
      desc: '',
      args: [],
    );
  }

  /// `Start Date`
  String get start_date {
    return Intl.message('Start Date', name: 'start_date', desc: '', args: []);
  }

  /// `End Date`
  String get end_date {
    return Intl.message('End Date', name: 'end_date', desc: '', args: []);
  }

  /// `Start Time`
  String get start_time {
    return Intl.message('Start Time', name: 'start_time', desc: '', args: []);
  }

  /// `End Time`
  String get end_time {
    return Intl.message('End Time', name: 'end_time', desc: '', args: []);
  }

  /// `Second Step`
  String get second_step {
    return Intl.message('Second Step', name: 'second_step', desc: '', args: []);
  }

  /// `Third Step`
  String get third_step {
    return Intl.message('Third Step', name: 'third_step', desc: '', args: []);
  }

  /// `Failed to select location`
  String get failed_to_select_location {
    return Intl.message(
      'Failed to select location',
      name: 'failed_to_select_location',
      desc: '',
      args: [],
    );
  }

  /// `Search`
  String get search_location {
    return Intl.message('Search', name: 'search_location', desc: '', args: []);
  }

  /// `Select Location`
  String get select_location {
    return Intl.message(
      'Select Location',
      name: 'select_location',
      desc: '',
      args: [],
    );
  }

  /// `Data Review`
  String get data_review {
    return Intl.message('Data Review', name: 'data_review', desc: '', args: []);
  }

  /// `Seller Phone`
  String get seller_phone {
    return Intl.message(
      'Seller Phone',
      name: 'seller_phone',
      desc: '',
      args: [],
    );
  }

  /// `Buyer Information`
  String get buyer_information {
    return Intl.message(
      'Buyer Information',
      name: 'buyer_information',
      desc: '',
      args: [],
    );
  }

  /// `Full Name`
  String get full_name {
    return Intl.message('Full Name', name: 'full_name', desc: '', args: []);
  }

  /// `Total Service Cost`
  String get total_service_cost {
    return Intl.message(
      'Total Service Cost',
      name: 'total_service_cost',
      desc: '',
      args: [],
    );
  }

  /// `STC Pay`
  String get stc_pay {
    return Intl.message('STC Pay', name: 'stc_pay', desc: '', args: []);
  }

  /// `Total Service Cost (with VAT)`
  String get total_service_cost_with_vat {
    return Intl.message(
      'Total Service Cost (with VAT)',
      name: 'total_service_cost_with_vat',
      desc: '',
      args: [],
    );
  }

  /// `Service Review`
  String get service_review {
    return Intl.message(
      'Service Review',
      name: 'service_review',
      desc: '',
      args: [],
    );
  }

  /// `Buyer information`
  String get buyerInformation {
    return Intl.message(
      'Buyer information',
      name: 'buyerInformation',
      desc: '',
      args: [],
    );
  }

  /// `Total Cost`
  String get totalCost {
    return Intl.message('Total Cost', name: 'totalCost', desc: '', args: []);
  }

  /// `Grand Total`
  String get grandTotal {
    return Intl.message('Grand Total', name: 'grandTotal', desc: '', args: []);
  }

  /// `Sub Total`
  String get subtotal {
    return Intl.message('Sub Total', name: 'subtotal', desc: '', args: []);
  }

  /// `Service Fee`
  String get serviceFee {
    return Intl.message('Service Fee', name: 'serviceFee', desc: '', args: []);
  }

  /// `Total (VAT)`
  String get totalVat {
    return Intl.message('Total (VAT)', name: 'totalVat', desc: '', args: []);
  }

  /// `How was your experience with us?`
  String get how_was_your_experience_with_us {
    return Intl.message(
      'How was your experience with us?',
      name: 'how_was_your_experience_with_us',
      desc: '',
      args: [],
    );
  }

  /// `Submit`
  String get submit {
    return Intl.message('Submit', name: 'submit', desc: '', args: []);
  }

  /// `Thank you for your time`
  String get thanks_for_time {
    return Intl.message(
      'Thank you for your time',
      name: 'thanks_for_time',
      desc: '',
      args: [],
    );
  }

  /// `Come back`
  String get come_back {
    return Intl.message('Come back', name: 'come_back', desc: '', args: []);
  }

  /// `Personal Details`
  String get personal_details {
    return Intl.message(
      'Personal Details',
      name: 'personal_details',
      desc: '',
      args: [],
    );
  }

  /// `Personal Information`
  String get personal_info {
    return Intl.message(
      'Personal Information',
      name: 'personal_info',
      desc: '',
      args: [],
    );
  }

  /// `Account Settings`
  String get account_settings {
    return Intl.message(
      'Account Settings',
      name: 'account_settings',
      desc: '',
      args: [],
    );
  }

  /// `Auctions`
  String get auctions {
    return Intl.message('Auctions', name: 'auctions', desc: '', args: []);
  }

  /// `Technical Support`
  String get technical_support {
    return Intl.message(
      'Technical Support',
      name: 'technical_support',
      desc: '',
      args: [],
    );
  }

  /// `Terms of Use`
  String get terms_of_use {
    return Intl.message(
      'Terms of Use',
      name: 'terms_of_use',
      desc: '',
      args: [],
    );
  }

  /// `Alerts`
  String get alerts {
    return Intl.message('Alerts', name: 'alerts', desc: '', args: []);
  }

  /// `Updates`
  String get updates {
    return Intl.message('Updates', name: 'updates', desc: '', args: []);
  }

  /// `Change Language`
  String get change_language {
    return Intl.message(
      'Change Language',
      name: 'change_language',
      desc: '',
      args: [],
    );
  }

  /// `Name`
  String get name {
    return Intl.message('Name', name: 'name', desc: '', args: []);
  }

  /// `Phone`
  String get phone {
    return Intl.message('Phone', name: 'phone', desc: '', args: []);
  }

  /// `Leave your message`
  String get leave_your_message {
    return Intl.message(
      'Leave your message',
      name: 'leave_your_message',
      desc: '',
      args: [],
    );
  }

  /// `"Taskora Provider" is a comprehensive app that connects you with a wide range of professional home and technical service providers, all with ease and convenience. Whether you need a plumber, an appliance technician, an electronics expert, or any other service, the app offers a flexible and secure way to book the right service at your preferred time. Ragha Provider aims to simplify your daily life with its user-friendly interface, transparent provider ratings, and real-time order status updates.`
  String get about_app_description {
    return Intl.message(
      '"Taskora Provider" is a comprehensive app that connects you with a wide range of professional home and technical service providers, all with ease and convenience. Whether you need a plumber, an appliance technician, an electronics expert, or any other service, the app offers a flexible and secure way to book the right service at your preferred time. Ragha Provider aims to simplify your daily life with its user-friendly interface, transparent provider ratings, and real-time order status updates.',
      name: 'about_app_description',
      desc: '',
      args: [],
    );
  }

  /// `At Taskura Provider, we respect your privacy and are committed to protecting your personal data. We only collect the information necessary to provide and improve our service, such as your name, phone number, and location. Your information will not be shared with any third parties outside of the service provision context, and it is stored using advanced security systems. By using the application, you agree to this privacy policy, and we will notify you of any future changes to this policy.`
  String get privacy_policy_description {
    return Intl.message(
      'At Taskura Provider, we respect your privacy and are committed to protecting your personal data. We only collect the information necessary to provide and improve our service, such as your name, phone number, and location. Your information will not be shared with any third parties outside of the service provision context, and it is stored using advanced security systems. By using the application, you agree to this privacy policy, and we will notify you of any future changes to this policy.',
      name: 'privacy_policy_description',
      desc: '',
      args: [],
    );
  }

  /// `Orders`
  String get orders {
    return Intl.message('Orders', name: 'orders', desc: '', args: []);
  }

  /// `Order Details`
  String get order_details {
    return Intl.message(
      'Order Details',
      name: 'order_details',
      desc: '',
      args: [],
    );
  }

  /// `Previous Orders`
  String get previous_orders {
    return Intl.message(
      'Previous Orders',
      name: 'previous_orders',
      desc: '',
      args: [],
    );
  }

  /// `Current Orders`
  String get current_orders {
    return Intl.message(
      'Current Orders',
      name: 'current_orders',
      desc: '',
      args: [],
    );
  }

  /// `order_code`
  String get order_code {
    return Intl.message('order_code', name: 'order_code', desc: '', args: []);
  }

  /// `Track Order`
  String get track_order {
    return Intl.message('Track Order', name: 'track_order', desc: '', args: []);
  }

  /// `Quantity`
  String get quantity {
    return Intl.message('Quantity', name: 'quantity', desc: '', args: []);
  }

  /// `Total`
  String get total {
    return Intl.message('Total', name: 'total', desc: '', args: []);
  }

  /// `The order delivery has been accepted`
  String get order_accepted {
    return Intl.message(
      'The order delivery has been accepted',
      name: 'order_accepted',
      desc: '',
      args: [],
    );
  }

  /// `The order is being prepared`
  String get order_pending {
    return Intl.message(
      'The order is being prepared',
      name: 'order_pending',
      desc: '',
      args: [],
    );
  }

  /// `Your order is ready for delivery`
  String get order_ready {
    return Intl.message(
      'Your order is ready for delivery',
      name: 'order_ready',
      desc: '',
      args: [],
    );
  }

  /// `The order has been delivered`
  String get order_delivered {
    return Intl.message(
      'The order has been delivered',
      name: 'order_delivered',
      desc: '',
      args: [],
    );
  }

  /// `Please enter your name`
  String get pleaseEnterYourName {
    return Intl.message(
      'Please enter your name',
      name: 'pleaseEnterYourName',
      desc: '',
      args: [],
    );
  }

  /// `Please enter a valid password`
  String get pleaseEnterAValidPassword {
    return Intl.message(
      'Please enter a valid password',
      name: 'pleaseEnterAValidPassword',
      desc: '',
      args: [],
    );
  }

  /// `Please enter your confirm password`
  String get pleaseEnterYourConfirmPassword {
    return Intl.message(
      'Please enter your confirm password',
      name: 'pleaseEnterYourConfirmPassword',
      desc: '',
      args: [],
    );
  }

  /// `Warning`
  String get warning {
    return Intl.message('Warning', name: 'warning', desc: '', args: []);
  }

  /// `Please accept the terms and conditions`
  String get pleaseAcceptTheTermsAndConditions {
    return Intl.message(
      'Please accept the terms and conditions',
      name: 'pleaseAcceptTheTermsAndConditions',
      desc: '',
      args: [],
    );
  }

  /// `Code Resend Successfully`
  String get codeResend {
    return Intl.message(
      'Code Resend Successfully',
      name: 'codeResend',
      desc: '',
      args: [],
    );
  }

  /// `Code Resend Error`
  String get codeResendError {
    return Intl.message(
      'Code Resend Error',
      name: 'codeResendError',
      desc: '',
      args: [],
    );
  }

  /// `Old Password`
  String get oldPassword {
    return Intl.message(
      'Old Password',
      name: 'oldPassword',
      desc: '',
      args: [],
    );
  }

  /// `Confirm Password`
  String get confirmPassword {
    return Intl.message(
      'Confirm Password',
      name: 'confirmPassword',
      desc: '',
      args: [],
    );
  }

  /// `Please enter your old password`
  String get pleaseEnterYourOldPassword {
    return Intl.message(
      'Please enter your old password',
      name: 'pleaseEnterYourOldPassword',
      desc: '',
      args: [],
    );
  }

  /// `Passwords match`
  String get passwordsMatch {
    return Intl.message(
      'Passwords match',
      name: 'passwordsMatch',
      desc: '',
      args: [],
    );
  }

  /// `Scheduled Calls`
  String get scheduledCalls {
    return Intl.message(
      'Scheduled Calls',
      name: 'scheduledCalls',
      desc: '',
      args: [],
    );
  }

  /// `Calls`
  String get calls {
    return Intl.message('Calls', name: 'calls', desc: '', args: []);
  }

  /// `Scheduling`
  String get scheduling {
    return Intl.message('Scheduling', name: 'scheduling', desc: '', args: []);
  }

  /// `Groups`
  String get groups {
    return Intl.message('Groups', name: 'groups', desc: '', args: []);
  }

  /// `Fast call`
  String get fastCall {
    return Intl.message('Fast call', name: 'fastCall', desc: '', args: []);
  }

  /// `All Users`
  String get allUsers {
    return Intl.message('All Users', name: 'allUsers', desc: '', args: []);
  }

  /// `Please fill all fields`
  String get pleaseFillAllFields {
    return Intl.message(
      'Please fill all fields',
      name: 'pleaseFillAllFields',
      desc: '',
      args: [],
    );
  }

  /// `Quick Connection`
  String get quickConnection {
    return Intl.message(
      'Quick Connection',
      name: 'quickConnection',
      desc: '',
      args: [],
    );
  }

  /// `Please select an image`
  String get pleaseSelectAnImage {
    return Intl.message(
      'Please select an image',
      name: 'pleaseSelectAnImage',
      desc: '',
      args: [],
    );
  }

  /// `No Plans Available`
  String get noPlansAvailable {
    return Intl.message(
      'No Plans Available',
      name: 'noPlansAvailable',
      desc: '',
      args: [],
    );
  }

  /// `Subscribe Success`
  String get subscribeSuccess {
    return Intl.message(
      'Subscribe Success',
      name: 'subscribeSuccess',
      desc: '',
      args: [],
    );
  }

  /// `Days`
  String get days {
    return Intl.message('Days', name: 'days', desc: '', args: []);
  }

  /// `Duration`
  String get duration {
    return Intl.message('Duration', name: 'duration', desc: '', args: []);
  }

  /// `Call Balance`
  String get callBalance {
    return Intl.message(
      'Call Balance',
      name: 'callBalance',
      desc: '',
      args: [],
    );
  }

  /// `Group call balance`
  String get groupCallBalance {
    return Intl.message(
      'Group call balance',
      name: 'groupCallBalance',
      desc: '',
      args: [],
    );
  }

  /// `Subscribe now`
  String get subscribeNow {
    return Intl.message(
      'Subscribe now',
      name: 'subscribeNow',
      desc: '',
      args: [],
    );
  }

  /// `Confirm subscription`
  String get confirmSubscription {
    return Intl.message(
      'Confirm subscription',
      name: 'confirmSubscription',
      desc: '',
      args: [],
    );
  }

  /// `Are you sure you want to subscribe to the plan {planName}?`
  String confirmSubscriptionMessage(Object planName) {
    return Intl.message(
      'Are you sure you want to subscribe to the plan $planName?',
      name: 'confirmSubscriptionMessage',
      desc: '',
      args: [planName],
    );
  }

  /// `Mark all as read`
  String get markAllAsRead {
    return Intl.message(
      'Mark all as read',
      name: 'markAllAsRead',
      desc: '',
      args: [],
    );
  }

  /// `Subject`
  String get subject {
    return Intl.message('Subject', name: 'subject', desc: '', args: []);
  }

  /// `Update profile`
  String get updateProfile {
    return Intl.message(
      'Update profile',
      name: 'updateProfile',
      desc: '',
      args: [],
    );
  }

  /// `Chat`
  String get chat {
    return Intl.message('Chat', name: 'chat', desc: '', args: []);
  }

  /// `Unread Notifications`
  String get unreadNotifications {
    return Intl.message(
      'Unread Notifications',
      name: 'unreadNotifications',
      desc: '',
      args: [],
    );
  }

  /// `Bio`
  String get bio {
    return Intl.message('Bio', name: 'bio', desc: '', args: []);
  }

  /// `No bio available for this user`
  String get noBioAvailable {
    return Intl.message(
      'No bio available for this user',
      name: 'noBioAvailable',
      desc: '',
      args: [],
    );
  }

  /// `Contact Information`
  String get contactInformation {
    return Intl.message(
      'Contact Information',
      name: 'contactInformation',
      desc: '',
      args: [],
    );
  }

  /// `Not available`
  String get notAvailable {
    return Intl.message(
      'Not available',
      name: 'notAvailable',
      desc: '',
      args: [],
    );
  }

  /// `Schedule Call`
  String get scheduleCall {
    return Intl.message(
      'Schedule Call',
      name: 'scheduleCall',
      desc: '',
      args: [],
    );
  }

  /// `Add New Category`
  String get addNewCategory {
    return Intl.message(
      'Add New Category',
      name: 'addNewCategory',
      desc: '',
      args: [],
    );
  }

  /// `Save`
  String get save {
    return Intl.message('Save', name: 'save', desc: '', args: []);
  }

  /// `Category Name`
  String get categoryName {
    return Intl.message(
      'Category Name',
      name: 'categoryName',
      desc: '',
      args: [],
    );
  }

  /// `e.g. Work, Family...`
  String get categoryNameHint {
    return Intl.message(
      'e.g. Work, Family...',
      name: 'categoryNameHint',
      desc: '',
      args: [],
    );
  }

  /// `Video`
  String get video {
    return Intl.message('Video', name: 'video', desc: '', args: []);
  }

  /// `Voice Call`
  String get voiceCall {
    return Intl.message('Voice Call', name: 'voiceCall', desc: '', args: []);
  }

  /// `Time`
  String get time {
    return Intl.message('Time', name: 'time', desc: '', args: []);
  }

  /// `Date`
  String get date {
    return Intl.message('Date', name: 'date', desc: '', args: []);
  }

  /// `Call Duration`
  String get callDuration {
    return Intl.message(
      'Call Duration',
      name: 'callDuration',
      desc: '',
      args: [],
    );
  }

  /// `Call Reason`
  String get reasonForCall {
    return Intl.message(
      'Call Reason',
      name: 'reasonForCall',
      desc: '',
      args: [],
    );
  }

  /// `Please select a section`
  String get pleaseSelectSection {
    return Intl.message(
      'Please select a section',
      name: 'pleaseSelectSection',
      desc: '',
      args: [],
    );
  }

  /// `Contact added successfully`
  String get contactAddedSuccessfully {
    return Intl.message(
      'Contact added successfully',
      name: 'contactAddedSuccessfully',
      desc: '',
      args: [],
    );
  }

  /// `Add to your contacts`
  String get addToContacts {
    return Intl.message(
      'Add to your contacts',
      name: 'addToContacts',
      desc: '',
      args: [],
    );
  }

  /// `Section`
  String get section {
    return Intl.message('Section', name: 'section', desc: '', args: []);
  }

  /// `Choose Section`
  String get chooseSection {
    return Intl.message(
      'Choose Section',
      name: 'chooseSection',
      desc: '',
      args: [],
    );
  }

  /// `Failed to load sections`
  String get failedToLoadSections {
    return Intl.message(
      'Failed to load sections',
      name: 'failedToLoadSections',
      desc: '',
      args: [],
    );
  }

  /// `Notes`
  String get notes {
    return Intl.message('Notes', name: 'notes', desc: '', args: []);
  }

  /// `Document`
  String get attachDocument {
    return Intl.message('Document', name: 'attachDocument', desc: '', args: []);
  }

  /// `Photo Gallery`
  String get photoGallery {
    return Intl.message(
      'Photo Gallery',
      name: 'photoGallery',
      desc: '',
      args: [],
    );
  }

  /// `No messages yet, start the conversation`
  String get noMessagesYetStartConversation {
    return Intl.message(
      'No messages yet, start the conversation',
      name: 'noMessagesYetStartConversation',
      desc: '',
      args: [],
    );
  }

  /// `User`
  String get defaultUserName {
    return Intl.message('User', name: 'defaultUserName', desc: '', args: []);
  }

  /// `User Name`
  String get userNamePlaceholder {
    return Intl.message(
      'User Name',
      name: 'userNamePlaceholder',
      desc: '',
      args: [],
    );
  }

  /// `Attach file`
  String get attachFile {
    return Intl.message('Attach file', name: 'attachFile', desc: '', args: []);
  }

  /// `Type a message...`
  String get typeAMessage {
    return Intl.message(
      'Type a message...',
      name: 'typeAMessage',
      desc: '',
      args: [],
    );
  }

  /// `Emojis`
  String get emojis {
    return Intl.message('Emojis', name: 'emojis', desc: '', args: []);
  }

  /// `Take photo`
  String get takePhoto {
    return Intl.message('Take photo', name: 'takePhoto', desc: '', args: []);
  }

  /// `Record voice`
  String get recordVoice {
    return Intl.message(
      'Record voice',
      name: 'recordVoice',
      desc: '',
      args: [],
    );
  }

  /// `Couldn't load image`
  String get couldNotLoadImage {
    return Intl.message(
      'Couldn\'t load image',
      name: 'couldNotLoadImage',
      desc: '',
      args: [],
    );
  }

  /// `Pending`
  String get callStatusPending {
    return Intl.message(
      'Pending',
      name: 'callStatusPending',
      desc: '',
      args: [],
    );
  }

  /// `Accepted`
  String get callStatusAccepted {
    return Intl.message(
      'Accepted',
      name: 'callStatusAccepted',
      desc: '',
      args: [],
    );
  }

  /// `Completed`
  String get callStatusCompleted {
    return Intl.message(
      'Completed',
      name: 'callStatusCompleted',
      desc: '',
      args: [],
    );
  }

  /// `Cancelled`
  String get callStatusCancelled {
    return Intl.message(
      'Cancelled',
      name: 'callStatusCancelled',
      desc: '',
      args: [],
    );
  }

  /// `Ended`
  String get callStatusEnded {
    return Intl.message('Ended', name: 'callStatusEnded', desc: '', args: []);
  }

  /// `Rejected`
  String get callStatusRejected {
    return Intl.message(
      'Rejected',
      name: 'callStatusRejected',
      desc: '',
      args: [],
    );
  }

  /// `Not answered`
  String get callNotAnswered {
    return Intl.message(
      'Not answered',
      name: 'callNotAnswered',
      desc: '',
      args: [],
    );
  }

  /// `Schedule again`
  String get scheduleAgain {
    return Intl.message(
      'Schedule again',
      name: 'scheduleAgain',
      desc: '',
      args: [],
    );
  }

  /// `All Scheduled Calls`
  String get allScheduledCalls {
    return Intl.message(
      'All Scheduled Calls',
      name: 'allScheduledCalls',
      desc: '',
      args: [],
    );
  }

  /// `No scheduled calls yet`
  String get noScheduledCallsYet {
    return Intl.message(
      'No scheduled calls yet',
      name: 'noScheduledCallsYet',
      desc: '',
      args: [],
    );
  }

  /// `Session Information`
  String get sessionInformation {
    return Intl.message(
      'Session Information',
      name: 'sessionInformation',
      desc: '',
      args: [],
    );
  }

  /// `Call Information`
  String get callInformation {
    return Intl.message(
      'Call Information',
      name: 'callInformation',
      desc: '',
      args: [],
    );
  }

  /// `Start Time`
  String get startTime {
    return Intl.message('Start Time', name: 'startTime', desc: '', args: []);
  }

  /// `End Time`
  String get endTime {
    return Intl.message('End Time', name: 'endTime', desc: '', args: []);
  }

  /// `Call Type`
  String get callTypeLabel {
    return Intl.message('Call Type', name: 'callTypeLabel', desc: '', args: []);
  }

  /// `Audio`
  String get audioType {
    return Intl.message('Audio', name: 'audioType', desc: '', args: []);
  }

  /// `No reason specified`
  String get callReasonNotSpecified {
    return Intl.message(
      'No reason specified',
      name: 'callReasonNotSpecified',
      desc: '',
      args: [],
    );
  }

  /// `Accept`
  String get accept {
    return Intl.message('Accept', name: 'accept', desc: '', args: []);
  }

  /// `Reject`
  String get reject {
    return Intl.message('Reject', name: 'reject', desc: '', args: []);
  }

  /// `Caller`
  String get callerLabel {
    return Intl.message('Caller', name: 'callerLabel', desc: '', args: []);
  }

  /// `Receiver`
  String get receiverLabel {
    return Intl.message('Receiver', name: 'receiverLabel', desc: '', args: []);
  }

  /// `Error: call ID not provided`
  String get callErrorMissingId {
    return Intl.message(
      'Error: call ID not provided',
      name: 'callErrorMissingId',
      desc: '',
      args: [],
    );
  }

  /// `Call Details`
  String get callDetails {
    return Intl.message(
      'Call Details',
      name: 'callDetails',
      desc: '',
      args: [],
    );
  }

  /// `Unknown name`
  String get unknownName {
    return Intl.message(
      'Unknown name',
      name: 'unknownName',
      desc: '',
      args: [],
    );
  }

  /// `Unknown`
  String get unknownValue {
    return Intl.message('Unknown', name: 'unknownValue', desc: '', args: []);
  }

  /// `Status`
  String get statusLabel {
    return Intl.message('Status', name: 'statusLabel', desc: '', args: []);
  }

  /// `min`
  String get minutesUnit {
    return Intl.message('min', name: 'minutesUnit', desc: '', args: []);
  }

  /// `sec`
  String get secondsUnit {
    return Intl.message('sec', name: 'secondsUnit', desc: '', args: []);
  }

  /// `Instant video call`
  String get instantVideoCall {
    return Intl.message(
      'Instant video call',
      name: 'instantVideoCall',
      desc: '',
      args: [],
    );
  }

  /// `Instant audio call`
  String get instantAudioCall {
    return Intl.message(
      'Instant audio call',
      name: 'instantAudioCall',
      desc: '',
      args: [],
    );
  }

  /// `Guest`
  String get guestLabel {
    return Intl.message('Guest', name: 'guestLabel', desc: '', args: []);
  }

  /// `Instant call`
  String get instantCallLabel {
    return Intl.message(
      'Instant call',
      name: 'instantCallLabel',
      desc: '',
      args: [],
    );
  }

  /// `Schedule`
  String get scheduleShort {
    return Intl.message('Schedule', name: 'scheduleShort', desc: '', args: []);
  }

  /// `Contact Details`
  String get contactDetailsTitle {
    return Intl.message(
      'Contact Details',
      name: 'contactDetailsTitle',
      desc: '',
      args: [],
    );
  }

  /// `Private chat`
  String get privateChatDescription {
    return Intl.message(
      'Private chat',
      name: 'privateChatDescription',
      desc: '',
      args: [],
    );
  }

  /// `No users found`
  String get noUsersFound {
    return Intl.message(
      'No users found',
      name: 'noUsersFound',
      desc: '',
      args: [],
    );
  }

  /// `No results found`
  String get noSearchResults {
    return Intl.message(
      'No results found',
      name: 'noSearchResults',
      desc: '',
      args: [],
    );
  }

  /// `Search by name or phone...`
  String get searchUsersHint {
    return Intl.message(
      'Search by name or phone...',
      name: 'searchUsersHint',
      desc: '',
      args: [],
    );
  }

  /// `Connecting...`
  String get connecting {
    return Intl.message(
      'Connecting...',
      name: 'connecting',
      desc: '',
      args: [],
    );
  }

  /// `Mute`
  String get muteAudio {
    return Intl.message('Mute', name: 'muteAudio', desc: '', args: []);
  }

  /// `Unmute`
  String get unmuteAudio {
    return Intl.message('Unmute', name: 'unmuteAudio', desc: '', args: []);
  }

  /// `Turn off camera`
  String get turnOffCamera {
    return Intl.message(
      'Turn off camera',
      name: 'turnOffCamera',
      desc: '',
      args: [],
    );
  }

  /// `Turn on camera`
  String get turnOnCamera {
    return Intl.message(
      'Turn on camera',
      name: 'turnOnCamera',
      desc: '',
      args: [],
    );
  }

  /// `Switch camera`
  String get switchCameraTooltip {
    return Intl.message(
      'Switch camera',
      name: 'switchCameraTooltip',
      desc: '',
      args: [],
    );
  }

  /// `Turn off speaker`
  String get turnOffSpeaker {
    return Intl.message(
      'Turn off speaker',
      name: 'turnOffSpeaker',
      desc: '',
      args: [],
    );
  }

  /// `Turn on speaker`
  String get turnOnSpeaker {
    return Intl.message(
      'Turn on speaker',
      name: 'turnOnSpeaker',
      desc: '',
      args: [],
    );
  }

  /// `End call`
  String get endCallTooltip {
    return Intl.message('End call', name: 'endCallTooltip', desc: '', args: []);
  }

  /// `No calls yet`
  String get noCallsYet {
    return Intl.message('No calls yet', name: 'noCallsYet', desc: '', args: []);
  }

  /// `New notification`
  String get newNotification {
    return Intl.message(
      'New notification',
      name: 'newNotification',
      desc: '',
      args: [],
    );
  }

  /// `You have a new notification`
  String get youHaveANewNotification {
    return Intl.message(
      'You have a new notification',
      name: 'youHaveANewNotification',
      desc: '',
      args: [],
    );
  }

  /// `Waiting for answer`
  String get waitingForAnswer {
    return Intl.message(
      'Waiting for answer',
      name: 'waitingForAnswer',
      desc: '',
      args: [],
    );
  }

  /// `Cancel call`
  String get cancelCall {
    return Intl.message('Cancel call', name: 'cancelCall', desc: '', args: []);
  }

  /// `Duration`
  String get durationShort {
    return Intl.message('Duration', name: 'durationShort', desc: '', args: []);
  }

  /// `Call ended. Duration: {duration}`
  String callEndedWithDuration(Object duration) {
    return Intl.message(
      'Call ended. Duration: $duration',
      name: 'callEndedWithDuration',
      desc: '',
      args: [duration],
    );
  }

  /// `Incoming call`
  String get incomingCallNotificationTitle {
    return Intl.message(
      'Incoming call',
      name: 'incomingCallNotificationTitle',
      desc: '',
      args: [],
    );
  }

  /// `{name} is calling you`
  String incomingCallNotificationBody(Object name) {
    return Intl.message(
      '$name is calling you',
      name: 'incomingCallNotificationBody',
      desc: '',
      args: [name],
    );
  }

  /// `Hasn't joined Snap Calls yet`
  String get contactNotRegisteredTitle {
    return Intl.message(
      'Hasn\'t joined Snap Calls yet',
      name: 'contactNotRegisteredTitle',
      desc: '',
      args: [],
    );
  }

  /// `Invite them to download the app and sign up so you can chat and call each other.`
  String get contactNotRegisteredMessage {
    return Intl.message(
      'Invite them to download the app and sign up so you can chat and call each other.',
      name: 'contactNotRegisteredMessage',
      desc: '',
      args: [],
    );
  }

  /// `Send Invitation`
  String get sendInvitation {
    return Intl.message(
      'Send Invitation',
      name: 'sendInvitation',
      desc: '',
      args: [],
    );
  }

  /// `Hi {name}! I'm using Snap Calls to chat and call - join me here: {link}`
  String inviteMessage(Object name, Object link) {
    return Intl.message(
      'Hi $name! I\'m using Snap Calls to chat and call - join me here: $link',
      name: 'inviteMessage',
      desc: '',
      args: [name, link],
    );
  }

  /// `Couldn't check if this contact has joined yet.`
  String get contactStatusCheckFailed {
    return Intl.message(
      'Couldn\'t check if this contact has joined yet.',
      name: 'contactStatusCheckFailed',
      desc: '',
      args: [],
    );
  }

  /// `Retry`
  String get retryLabel {
    return Intl.message('Retry', name: 'retryLabel', desc: '', args: []);
  }

  /// `You can't call yourself.`
  String get cannotCallYourself {
    return Intl.message(
      'You can\'t call yourself.',
      name: 'cannotCallYourself',
      desc: '',
      args: [],
    );
  }

  /// `Start Call`
  String get startCall {
    return Intl.message('Start Call', name: 'startCall', desc: '', args: []);
  }

  /// `Open`
  String get openEndedCall {
    return Intl.message('Open', name: 'openEndedCall', desc: '', args: []);
  }

  /// `Custom`
  String get customDuration {
    return Intl.message('Custom', name: 'customDuration', desc: '', args: []);
  }

  /// `Enter minutes`
  String get enterDurationMinutes {
    return Intl.message(
      'Enter minutes',
      name: 'enterDurationMinutes',
      desc: '',
      args: [],
    );
  }

  /// `Enter a valid duration in minutes.`
  String get enterValidDuration {
    return Intl.message(
      'Enter a valid duration in minutes.',
      name: 'enterValidDuration',
      desc: '',
      args: [],
    );
  }

  /// `Call {name}`
  String callWithName(Object name) {
    return Intl.message(
      'Call $name',
      name: 'callWithName',
      desc: '',
      args: [name],
    );
  }

  /// `Add New Group`
  String get groupAddNew {
    return Intl.message(
      'Add New Group',
      name: 'groupAddNew',
      desc: '',
      args: [],
    );
  }

  /// `Group Name`
  String get groupName {
    return Intl.message('Group Name', name: 'groupName', desc: '', args: []);
  }

  /// `Please enter group name`
  String get groupNameRequired {
    return Intl.message(
      'Please enter group name',
      name: 'groupNameRequired',
      desc: '',
      args: [],
    );
  }

  /// `Description`
  String get groupDescription {
    return Intl.message(
      'Description',
      name: 'groupDescription',
      desc: '',
      args: [],
    );
  }

  /// `Add`
  String get groupAdd {
    return Intl.message('Add', name: 'groupAdd', desc: '', args: []);
  }

  /// `Group added successfully`
  String get groupAddedSuccessfully {
    return Intl.message(
      'Group added successfully',
      name: 'groupAddedSuccessfully',
      desc: '',
      args: [],
    );
  }

  /// `Member added successfully`
  String get groupMemberAddedSuccessfully {
    return Intl.message(
      'Member added successfully',
      name: 'groupMemberAddedSuccessfully',
      desc: '',
      args: [],
    );
  }

  /// `Group call started`
  String get groupCallStarted {
    return Intl.message(
      'Group call started',
      name: 'groupCallStarted',
      desc: '',
      args: [],
    );
  }

  /// `Group call ended`
  String get groupCallEnded {
    return Intl.message(
      'Group call ended',
      name: 'groupCallEnded',
      desc: '',
      args: [],
    );
  }

  /// `No groups found`
  String get groupNoGroupsFound {
    return Intl.message(
      'No groups found',
      name: 'groupNoGroupsFound',
      desc: '',
      args: [],
    );
  }

  /// `Add Member`
  String get groupAddMember {
    return Intl.message(
      'Add Member',
      name: 'groupAddMember',
      desc: '',
      args: [],
    );
  }

  /// `Search for users...`
  String get groupSearchUsersHint {
    return Intl.message(
      'Search for users...',
      name: 'groupSearchUsersHint',
      desc: '',
      args: [],
    );
  }

  /// `You`
  String get groupYou {
    return Intl.message('You', name: 'groupYou', desc: '', args: []);
  }

  /// `Unknown`
  String get groupUnknownOwner {
    return Intl.message(
      'Unknown',
      name: 'groupUnknownOwner',
      desc: '',
      args: [],
    );
  }

  /// `Owner: {name}`
  String groupOwner(String name) {
    return Intl.message(
      'Owner: $name',
      name: 'groupOwner',
      desc: '',
      args: [name],
    );
  }

  /// `{count} Members`
  String groupMembersCount(int count) {
    return Intl.message(
      '$count Members',
      name: 'groupMembersCount',
      desc: '',
      args: [count],
    );
  }

  /// `Start`
  String get groupStartCall {
    return Intl.message('Start', name: 'groupStartCall', desc: '', args: []);
  }

  /// `End`
  String get groupEndCall {
    return Intl.message('End', name: 'groupEndCall', desc: '', args: []);
  }

  /// `Every call with a purpose,\nevery minute with value.`
  String get onboardingHeadline {
    return Intl.message(
      'Every call with a purpose,\nevery minute with value.',
      name: 'onboardingHeadline',
      desc: '',
      args: [],
    );
  }

  /// `Set the reason and length of your call, then start talking with clarity.`
  String get onboardingSubtitle {
    return Intl.message(
      'Set the reason and length of your call, then start talking with clarity.',
      name: 'onboardingSubtitle',
      desc: '',
      args: [],
    );
  }

  /// `New scheduled call`
  String get scheduleNewCall {
    return Intl.message(
      'New scheduled call',
      name: 'scheduleNewCall',
      desc: '',
      args: [],
    );
  }

  /// `Call type`
  String get scheduleCallType {
    return Intl.message(
      'Call type',
      name: 'scheduleCallType',
      desc: '',
      args: [],
    );
  }

  /// `Voice`
  String get scheduleVoice {
    return Intl.message('Voice', name: 'scheduleVoice', desc: '', args: []);
  }

  /// `minutes`
  String get scheduleMinutes {
    return Intl.message('minutes', name: 'scheduleMinutes', desc: '', args: []);
  }

  /// `Date & time`
  String get scheduleDateTime {
    return Intl.message(
      'Date & time',
      name: 'scheduleDateTime',
      desc: '',
      args: [],
    );
  }

  /// `Pick a date`
  String get schedulePickDate {
    return Intl.message(
      'Pick a date',
      name: 'schedulePickDate',
      desc: '',
      args: [],
    );
  }

  /// `Pick a time`
  String get schedulePickTime {
    return Intl.message(
      'Pick a time',
      name: 'schedulePickTime',
      desc: '',
      args: [],
    );
  }

  /// `Write the reason for the call`
  String get scheduleReasonHint {
    return Intl.message(
      'Write the reason for the call',
      name: 'scheduleReasonHint',
      desc: '',
      args: [],
    );
  }

  /// `The reason is shown to the other person before they answer`
  String get scheduleReasonShownBeforeAnswer {
    return Intl.message(
      'The reason is shown to the other person before they answer',
      name: 'scheduleReasonShownBeforeAnswer',
      desc: '',
      args: [],
    );
  }

  /// `Please choose a time in the future`
  String get scheduleTimeInPast {
    return Intl.message(
      'Please choose a time in the future',
      name: 'scheduleTimeInPast',
      desc: '',
      args: [],
    );
  }

  /// `Open duration`
  String get scheduleOpenDuration {
    return Intl.message(
      'Open duration',
      name: 'scheduleOpenDuration',
      desc: '',
      args: [],
    );
  }

  /// `No time limit — talk as long as you need`
  String get scheduleOpenDurationHint {
    return Intl.message(
      'No time limit — talk as long as you need',
      name: 'scheduleOpenDurationHint',
      desc: '',
      args: [],
    );
  }

  /// `Custom duration`
  String get scheduleCustomDurationTitle {
    return Intl.message(
      'Custom duration',
      name: 'scheduleCustomDurationTitle',
      desc: '',
      args: [],
    );
  }

  /// `Set the call length in minutes`
  String get scheduleCustomDurationSubtitle {
    return Intl.message(
      'Set the call length in minutes',
      name: 'scheduleCustomDurationSubtitle',
      desc: '',
      args: [],
    );
  }

  /// `Confirm duration`
  String get scheduleConfirmDuration {
    return Intl.message(
      'Confirm duration',
      name: 'scheduleConfirmDuration',
      desc: '',
      args: [],
    );
  }

  /// `Write another reason`
  String get scheduleWriteAnotherReason {
    return Intl.message(
      'Write another reason',
      name: 'scheduleWriteAnotherReason',
      desc: '',
      args: [],
    );
  }

  /// `Write the call reason`
  String get scheduleWriteReasonTitle {
    return Intl.message(
      'Write the call reason',
      name: 'scheduleWriteReasonTitle',
      desc: '',
      args: [],
    );
  }

  /// `Save reason`
  String get scheduleSaveReason {
    return Intl.message(
      'Save reason',
      name: 'scheduleSaveReason',
      desc: '',
      args: [],
    );
  }

  /// `Confirm reason`
  String get scheduleConfirmReason {
    return Intl.message(
      'Confirm reason',
      name: 'scheduleConfirmReason',
      desc: '',
      args: [],
    );
  }

  /// `Recent calls`
  String get profileRecentCalls {
    return Intl.message(
      'Recent calls',
      name: 'profileRecentCalls',
      desc: '',
      args: [],
    );
  }

  /// `Message`
  String get profileMessage {
    return Intl.message('Message', name: 'profileMessage', desc: '', args: []);
  }

  /// `Today`
  String get dateToday {
    return Intl.message('Today', name: 'dateToday', desc: '', args: []);
  }

  /// `Yesterday`
  String get dateYesterday {
    return Intl.message('Yesterday', name: 'dateYesterday', desc: '', args: []);
  }

  /// `Voice call`
  String get callTypeVoiceCall {
    return Intl.message(
      'Voice call',
      name: 'callTypeVoiceCall',
      desc: '',
      args: [],
    );
  }

  /// `Video call`
  String get callTypeVideoCall {
    return Intl.message(
      'Video call',
      name: 'callTypeVideoCall',
      desc: '',
      args: [],
    );
  }

  /// `Quick replies`
  String get chatQuickReplies {
    return Intl.message(
      'Quick replies',
      name: 'chatQuickReplies',
      desc: '',
      args: [],
    );
  }

  /// `I'm busy right now.`
  String get chatQuickReplyBusy {
    return Intl.message(
      'I\'m busy right now.',
      name: 'chatQuickReplyBusy',
      desc: '',
      args: [],
    );
  }

  /// `I'll call you shortly.`
  String get chatQuickReplyCallSoon {
    return Intl.message(
      'I\'ll call you shortly.',
      name: 'chatQuickReplyCallSoon',
      desc: '',
      args: [],
    );
  }

  /// `Let's schedule a time.`
  String get chatQuickReplySchedule {
    return Intl.message(
      'Let\'s schedule a time.',
      name: 'chatQuickReplySchedule',
      desc: '',
      args: [],
    );
  }

  /// `Contacts`
  String get homeContacts {
    return Intl.message('Contacts', name: 'homeContacts', desc: '', args: []);
  }

  /// `Show less`
  String get homeShowLess {
    return Intl.message('Show less', name: 'homeShowLess', desc: '', args: []);
  }

  /// `Load more`
  String get homeLoadMore {
    return Intl.message('Load more', name: 'homeLoadMore', desc: '', args: []);
  }

  /// `No contacts yet`
  String get homeNoContactsYet {
    return Intl.message(
      'No contacts yet',
      name: 'homeNoContactsYet',
      desc: '',
      args: [],
    );
  }

  /// `Choose who to schedule with`
  String get homeChooseContact {
    return Intl.message(
      'Choose who to schedule with',
      name: 'homeChooseContact',
      desc: '',
      args: [],
    );
  }

  /// `Tomorrow`
  String get dateTomorrow {
    return Intl.message('Tomorrow', name: 'dateTomorrow', desc: '', args: []);
  }

  /// `Details`
  String get scheduleDetails {
    return Intl.message('Details', name: 'scheduleDetails', desc: '', args: []);
  }

  /// `Reason for the call (optional)`
  String get callReasonOptionalLabel {
    return Intl.message(
      'Reason for the call (optional)',
      name: 'callReasonOptionalLabel',
      desc: '',
      args: [],
    );
  }

  /// `e.g. Review the new offer`
  String get callReasonHint {
    return Intl.message(
      'e.g. Review the new offer',
      name: 'callReasonHint',
      desc: '',
      args: [],
    );
  }

  /// `The call will end in 30 seconds`
  String get callEndsIn30Seconds {
    return Intl.message(
      'The call will end in 30 seconds',
      name: 'callEndsIn30Seconds',
      desc: '',
      args: [],
    );
  }

  /// `{time} left`
  String callTimeLeft(String time) {
    return Intl.message(
      '$time left',
      name: 'callTimeLeft',
      desc: '',
      args: [time],
    );
  }

  /// `Call time is over`
  String get callTimeIsUp {
    return Intl.message(
      'Call time is over',
      name: 'callTimeIsUp',
      desc: '',
      args: [],
    );
  }

  /// `I agree to the`
  String get termsAgreePrefix {
    return Intl.message(
      'I agree to the',
      name: 'termsAgreePrefix',
      desc: '',
      args: [],
    );
  }

  /// `Terms of Use`
  String get termsOfUseLink {
    return Intl.message(
      'Terms of Use',
      name: 'termsOfUseLink',
      desc: '',
      args: [],
    );
  }

  /// `and`
  String get termsAnd {
    return Intl.message('and', name: 'termsAnd', desc: '', args: []);
  }

  /// `Privacy Policy`
  String get privacyPolicyLink {
    return Intl.message(
      'Privacy Policy',
      name: 'privacyPolicyLink',
      desc: '',
      args: [],
    );
  }

  /// `Abusive or objectionable content and users are not tolerated.`
  String get termsZeroTolerance {
    return Intl.message(
      'Abusive or objectionable content and users are not tolerated.',
      name: 'termsZeroTolerance',
      desc: '',
      args: [],
    );
  }

  /// `Please accept the Terms of Use to continue`
  String get termsMustAccept {
    return Intl.message(
      'Please accept the Terms of Use to continue',
      name: 'termsMustAccept',
      desc: '',
      args: [],
    );
  }

  /// `Delete your account?`
  String get deleteAccountTitle {
    return Intl.message(
      'Delete your account?',
      name: 'deleteAccountTitle',
      desc: '',
      args: [],
    );
  }

  /// `This permanently deletes your account, profile, contacts, chats and call history. This can't be undone.`
  String get deleteAccountMessage {
    return Intl.message(
      'This permanently deletes your account, profile, contacts, chats and call history. This can\'t be undone.',
      name: 'deleteAccountMessage',
      desc: '',
      args: [],
    );
  }

  /// `Delete permanently`
  String get deleteAccountConfirm {
    return Intl.message(
      'Delete permanently',
      name: 'deleteAccountConfirm',
      desc: '',
      args: [],
    );
  }

  /// `Your account has been deleted`
  String get accountDeleted {
    return Intl.message(
      'Your account has been deleted',
      name: 'accountDeleted',
      desc: '',
      args: [],
    );
  }

  /// `Report user`
  String get reportUser {
    return Intl.message('Report user', name: 'reportUser', desc: '', args: []);
  }

  /// `Report message`
  String get reportMessage {
    return Intl.message(
      'Report message',
      name: 'reportMessage',
      desc: '',
      args: [],
    );
  }

  /// `Tell us what's wrong. Our team reviews every report within 24 hours.`
  String get reportSubtitle {
    return Intl.message(
      'Tell us what\'s wrong. Our team reviews every report within 24 hours.',
      name: 'reportSubtitle',
      desc: '',
      args: [],
    );
  }

  /// `Spam`
  String get reportReasonSpam {
    return Intl.message('Spam', name: 'reportReasonSpam', desc: '', args: []);
  }

  /// `Harassment or bullying`
  String get reportReasonHarassment {
    return Intl.message(
      'Harassment or bullying',
      name: 'reportReasonHarassment',
      desc: '',
      args: [],
    );
  }

  /// `Inappropriate or offensive content`
  String get reportReasonInappropriate {
    return Intl.message(
      'Inappropriate or offensive content',
      name: 'reportReasonInappropriate',
      desc: '',
      args: [],
    );
  }

  /// `Impersonation or fake account`
  String get reportReasonImpersonation {
    return Intl.message(
      'Impersonation or fake account',
      name: 'reportReasonImpersonation',
      desc: '',
      args: [],
    );
  }

  /// `Something else`
  String get reportReasonOther {
    return Intl.message(
      'Something else',
      name: 'reportReasonOther',
      desc: '',
      args: [],
    );
  }

  /// `Add details (optional)`
  String get reportDetailsHint {
    return Intl.message(
      'Add details (optional)',
      name: 'reportDetailsHint',
      desc: '',
      args: [],
    );
  }

  /// `Also block this user`
  String get reportAlsoBlock {
    return Intl.message(
      'Also block this user',
      name: 'reportAlsoBlock',
      desc: '',
      args: [],
    );
  }

  /// `Send report`
  String get reportSubmit {
    return Intl.message(
      'Send report',
      name: 'reportSubmit',
      desc: '',
      args: [],
    );
  }

  /// `Thanks. Our team will review your report.`
  String get reportSent {
    return Intl.message(
      'Thanks. Our team will review your report.',
      name: 'reportSent',
      desc: '',
      args: [],
    );
  }

  /// `Block user`
  String get blockUser {
    return Intl.message('Block user', name: 'blockUser', desc: '', args: []);
  }

  /// `Unblock`
  String get unblockUser {
    return Intl.message('Unblock', name: 'unblockUser', desc: '', args: []);
  }

  /// `Block {name}?`
  String blockConfirmTitle(String name) {
    return Intl.message(
      'Block $name?',
      name: 'blockConfirmTitle',
      desc: '',
      args: [name],
    );
  }

  /// `They won't be able to call or message you, and you won't see them in your lists. You can unblock them anytime in Settings.`
  String get blockConfirmMessage {
    return Intl.message(
      'They won\'t be able to call or message you, and you won\'t see them in your lists. You can unblock them anytime in Settings.',
      name: 'blockConfirmMessage',
      desc: '',
      args: [],
    );
  }

  /// `{name} has been blocked`
  String userBlocked(String name) {
    return Intl.message(
      '$name has been blocked',
      name: 'userBlocked',
      desc: '',
      args: [name],
    );
  }

  /// `{name} has been unblocked`
  String userUnblocked(String name) {
    return Intl.message(
      '$name has been unblocked',
      name: 'userUnblocked',
      desc: '',
      args: [name],
    );
  }

  /// `Blocked users`
  String get blockedUsers {
    return Intl.message(
      'Blocked users',
      name: 'blockedUsers',
      desc: '',
      args: [],
    );
  }

  /// `You haven't blocked anyone`
  String get noBlockedUsers {
    return Intl.message(
      'You haven\'t blocked anyone',
      name: 'noBlockedUsers',
      desc: '',
      args: [],
    );
  }

  /// `You blocked this user. Unblock them to call or message.`
  String get youBlockedThisUser {
    return Intl.message(
      'You blocked this user. Unblock them to call or message.',
      name: 'youBlockedThisUser',
      desc: '',
      args: [],
    );
  }

  /// `More options`
  String get moreOptions {
    return Intl.message(
      'More options',
      name: 'moreOptions',
      desc: '',
      args: [],
    );
  }

  /// `Demo Accounts (App Store Review)`
  String get demoAccountsTitle {
    return Intl.message(
      'Demo Accounts (App Store Review)',
      name: 'demoAccountsTitle',
      desc: '',
      args: [],
    );
  }

  /// `Reviewer A (+46700000001)`
  String get demoAccountA {
    return Intl.message(
      'Reviewer A (+46700000001)',
      name: 'demoAccountA',
      desc: '',
      args: [],
    );
  }

  /// `Reviewer B (+46700000002)`
  String get demoAccountB {
    return Intl.message(
      'Reviewer B (+46700000002)',
      name: 'demoAccountB',
      desc: '',
      args: [],
    );
  }

  /// `Tap to autofill demo credentials for instant testing`
  String get demoAccountSubtitle {
    return Intl.message(
      'Tap to autofill demo credentials for instant testing',
      name: 'demoAccountSubtitle',
      desc: '',
      args: [],
    );
  }

  /// `Quick Login`
  String get quickLogin {
    return Intl.message('Quick Login', name: 'quickLogin', desc: '', args: []);
  }

  /// `User Content & Zero-Tolerance Policy (Apple Guideline 1.2)`
  String get ugcPolicyTitle {
    return Intl.message(
      'User Content & Zero-Tolerance Policy (Apple Guideline 1.2)',
      name: 'ugcPolicyTitle',
      desc: '',
      args: [],
    );
  }

  /// `SnapCalls strictly enforces zero tolerance for objectionable, harmful, or abusive content and users. Abusive users will be immediately suspended and banned.`
  String get ugcPolicySummary {
    return Intl.message(
      'SnapCalls strictly enforces zero tolerance for objectionable, harmful, or abusive content and users. Abusive users will be immediately suspended and banned.',
      name: 'ugcPolicySummary',
      desc: '',
      args: [],
    );
  }

  /// `Terms of Use (EULA) & Content Guidelines`
  String get termsOfUseEulaSection {
    return Intl.message(
      'Terms of Use (EULA) & Content Guidelines',
      name: 'termsOfUseEulaSection',
      desc: '',
      args: [],
    );
  }

  /// `1. Zero Tolerance for Objectionable Content: Users may not upload, transmit, or share any content that is offensive, defamatory, harassing, sexually explicit, hateful, or abusive. Any account violating this rule will be terminated immediately.\n\n2. Content Moderation & Reporting: Users can report objectionable messages or users directly in the app. All reports are investigated within 24 hours, and offending content will be removed promptly.\n\n3. Blocking Abusive Users: Users can block any user at any time. Blocked users cannot call, message, or view your profile.\n\n4. Account Deletion: Users can permanently delete their account and all data anytime from Settings → Delete Account.`
  String get termsZeroToleranceRule {
    return Intl.message(
      '1. Zero Tolerance for Objectionable Content: Users may not upload, transmit, or share any content that is offensive, defamatory, harassing, sexually explicit, hateful, or abusive. Any account violating this rule will be terminated immediately.\n\n2. Content Moderation & Reporting: Users can report objectionable messages or users directly in the app. All reports are investigated within 24 hours, and offending content will be removed promptly.\n\n3. Blocking Abusive Users: Users can block any user at any time. Blocked users cannot call, message, or view your profile.\n\n4. Account Deletion: Users can permanently delete their account and all data anytime from Settings → Delete Account.',
      name: 'termsZeroToleranceRule',
      desc: '',
      args: [],
    );
  }

  /// `Session expired`
  String get sessionExpiredTitle {
    return Intl.message(
      'Session expired',
      name: 'sessionExpiredTitle',
      desc: '',
      args: [],
    );
  }

  /// `Your session has expired. Please log in again to continue.`
  String get sessionExpiredMessage {
    return Intl.message(
      'Your session has expired. Please log in again to continue.',
      name: 'sessionExpiredMessage',
      desc: '',
      args: [],
    );
  }

  /// `Please enter your phone number`
  String get phoneRequired {
    return Intl.message(
      'Please enter your phone number',
      name: 'phoneRequired',
      desc: '',
      args: [],
    );
  }

  /// `Please enter a valid phone number`
  String get phoneInvalid {
    return Intl.message(
      'Please enter a valid phone number',
      name: 'phoneInvalid',
      desc: '',
      args: [],
    );
  }

  /// `Invalid phone number for this country. Example: {example}`
  String phoneInvalidExample(String example) {
    return Intl.message(
      'Invalid phone number for this country. Example: $example',
      name: 'phoneInvalidExample',
      desc: '',
      args: [example],
    );
  }

  /// `Select country`
  String get selectCountry {
    return Intl.message(
      'Select country',
      name: 'selectCountry',
      desc: '',
      args: [],
    );
  }

  /// `Search country or code`
  String get searchCountry {
    return Intl.message(
      'Search country or code',
      name: 'searchCountry',
      desc: '',
      args: [],
    );
  }

  /// `No scheduled calls yet`
  String get emptyScheduledTitle {
    return Intl.message(
      'No scheduled calls yet',
      name: 'emptyScheduledTitle',
      desc: '',
      args: [],
    );
  }

  /// `Plan a call ahead: choose a person, pick a time and add a reason. You'll both be reminded when it's time.`
  String get emptyScheduledMessage {
    return Intl.message(
      'Plan a call ahead: choose a person, pick a time and add a reason. You\'ll both be reminded when it\'s time.',
      name: 'emptyScheduledMessage',
      desc: '',
      args: [],
    );
  }

  /// `Your contacts list is empty`
  String get emptyContactsTitle {
    return Intl.message(
      'Your contacts list is empty',
      name: 'emptyContactsTitle',
      desc: '',
      args: [],
    );
  }

  /// `Add the people you talk to most and call them with one tap.`
  String get emptyContactsMessage {
    return Intl.message(
      'Add the people you talk to most and call them with one tap.',
      name: 'emptyContactsMessage',
      desc: '',
      args: [],
    );
  }

  /// `No contacts in this category`
  String get emptyCategoryTitle {
    return Intl.message(
      'No contacts in this category',
      name: 'emptyCategoryTitle',
      desc: '',
      args: [],
    );
  }

  /// `Add a contact to this category or pick another one above.`
  String get emptyCategoryMessage {
    return Intl.message(
      'Add a contact to this category or pick another one above.',
      name: 'emptyCategoryMessage',
      desc: '',
      args: [],
    );
  }

  /// `No one here yet`
  String get emptyUsersTitle {
    return Intl.message(
      'No one here yet',
      name: 'emptyUsersTitle',
      desc: '',
      args: [],
    );
  }

  /// `When people join SnapCalls they'll appear here, ready for a voice or video call.`
  String get emptyUsersMessage {
    return Intl.message(
      'When people join SnapCalls they\'ll appear here, ready for a voice or video call.',
      name: 'emptyUsersMessage',
      desc: '',
      args: [],
    );
  }

  /// `Try a different name or phone number.`
  String get emptySearchMessage {
    return Intl.message(
      'Try a different name or phone number.',
      name: 'emptySearchMessage',
      desc: '',
      args: [],
    );
  }

  /// `No calls yet`
  String get emptyCallsTitle {
    return Intl.message(
      'No calls yet',
      name: 'emptyCallsTitle',
      desc: '',
      args: [],
    );
  }

  /// `Your call history will appear here. Start a voice or video call from Home.`
  String get emptyCallsMessage {
    return Intl.message(
      'Your call history will appear here. Start a voice or video call from Home.',
      name: 'emptyCallsMessage',
      desc: '',
      args: [],
    );
  }

  /// `No groups yet`
  String get emptyGroupsTitle {
    return Intl.message(
      'No groups yet',
      name: 'emptyGroupsTitle',
      desc: '',
      args: [],
    );
  }

  /// `Create a group to call several people at once.`
  String get emptyGroupsMessage {
    return Intl.message(
      'Create a group to call several people at once.',
      name: 'emptyGroupsMessage',
      desc: '',
      args: [],
    );
  }

  /// `Create a group`
  String get emptyGroupsAction {
    return Intl.message(
      'Create a group',
      name: 'emptyGroupsAction',
      desc: '',
      args: [],
    );
  }

  /// `No one left to add`
  String get emptyAddMembersTitle {
    return Intl.message(
      'No one left to add',
      name: 'emptyAddMembersTitle',
      desc: '',
      args: [],
    );
  }

  /// `Everyone available is already in this group.`
  String get emptyAddMembersMessage {
    return Intl.message(
      'Everyone available is already in this group.',
      name: 'emptyAddMembersMessage',
      desc: '',
      args: [],
    );
  }

  /// `You're all caught up`
  String get emptyNotificationsTitle {
    return Intl.message(
      'You\'re all caught up',
      name: 'emptyNotificationsTitle',
      desc: '',
      args: [],
    );
  }

  /// `Call reminders, missed calls and updates will show up here.`
  String get emptyNotificationsMessage {
    return Intl.message(
      'Call reminders, missed calls and updates will show up here.',
      name: 'emptyNotificationsMessage',
      desc: '',
      args: [],
    );
  }

  /// `No messages yet`
  String get emptyChatTitle {
    return Intl.message(
      'No messages yet',
      name: 'emptyChatTitle',
      desc: '',
      args: [],
    );
  }

  /// `Say hello to start the conversation, or schedule a call.`
  String get emptyChatMessage {
    return Intl.message(
      'Say hello to start the conversation, or schedule a call.',
      name: 'emptyChatMessage',
      desc: '',
      args: [],
    );
  }

  /// `People you block can't call or message you. You can block someone from their profile or chat.`
  String get emptyBlockedMessage {
    return Intl.message(
      'People you block can\'t call or message you. You can block someone from their profile or chat.',
      name: 'emptyBlockedMessage',
      desc: '',
      args: [],
    );
  }

  /// `Plans will be available soon. Pull down to refresh.`
  String get emptyPlansMessage {
    return Intl.message(
      'Plans will be available soon. Pull down to refresh.',
      name: 'emptyPlansMessage',
      desc: '',
      args: [],
    );
  }

  /// `No calls together yet`
  String get emptyProfileCallsTitle {
    return Intl.message(
      'No calls together yet',
      name: 'emptyProfileCallsTitle',
      desc: '',
      args: [],
    );
  }

  /// `Use the call buttons above to start a voice or video call.`
  String get emptyProfileCallsMessage {
    return Intl.message(
      'Use the call buttons above to start a voice or video call.',
      name: 'emptyProfileCallsMessage',
      desc: '',
      args: [],
    );
  }

  /// `Something went wrong`
  String get somethingWentWrong {
    return Intl.message(
      'Something went wrong',
      name: 'somethingWentWrong',
      desc: '',
      args: [],
    );
  }

  /// `Check your internet connection and try again.`
  String get checkConnectionAndRetry {
    return Intl.message(
      'Check your internet connection and try again.',
      name: 'checkConnectionAndRetry',
      desc: '',
      args: [],
    );
  }

  /// `Try again`
  String get tryAgain {
    return Intl.message('Try again', name: 'tryAgain', desc: '', args: []);
  }

  /// `Clear search`
  String get clearSearch {
    return Intl.message(
      'Clear search',
      name: 'clearSearch',
      desc: '',
      args: [],
    );
  }

  /// `Registration successful`
  String get registrationSuccessful {
    return Intl.message(
      'Registration successful',
      name: 'registrationSuccessful',
      desc: '',
      args: [],
    );
  }

  /// `Profile updated successfully`
  String get profileUpdatedSuccessfully {
    return Intl.message(
      'Profile updated successfully',
      name: 'profileUpdatedSuccessfully',
      desc: '',
      args: [],
    );
  }

  /// `Group call`
  String get groupCallTitle {
    return Intl.message(
      'Group call',
      name: 'groupCallTitle',
      desc: '',
      args: [],
    );
  }

  /// `Active members: {count}`
  String groupActiveMembers(int count) {
    return Intl.message(
      'Active members: $count',
      name: 'groupActiveMembers',
      desc: '',
      args: [count],
    );
  }

  /// `Message sent successfully`
  String get messageSentSuccessfully {
    return Intl.message(
      'Message sent successfully',
      name: 'messageSentSuccessfully',
      desc: '',
      args: [],
    );
  }

  /// `Incoming video call`
  String get incomingVideoCall {
    return Intl.message(
      'Incoming video call',
      name: 'incomingVideoCall',
      desc: '',
      args: [],
    );
  }

  /// `Incoming voice call`
  String get incomingVoiceCall {
    return Intl.message(
      'Incoming voice call',
      name: 'incomingVoiceCall',
      desc: '',
      args: [],
    );
  }

  /// `Decline`
  String get callDecline {
    return Intl.message('Decline', name: 'callDecline', desc: '', args: []);
  }

  /// `Missed call`
  String get missedCallTitle {
    return Intl.message(
      'Missed call',
      name: 'missedCallTitle',
      desc: '',
      args: [],
    );
  }

  /// `Allow call notifications`
  String get notificationPermissionTitle {
    return Intl.message(
      'Allow call notifications',
      name: 'notificationPermissionTitle',
      desc: '',
      args: [],
    );
  }

  /// `SnapCalls needs notifications to ring and show incoming calls when the app is closed.`
  String get callNotificationRationale {
    return Intl.message(
      'SnapCalls needs notifications to ring and show incoming calls when the app is closed.',
      name: 'callNotificationRationale',
      desc: '',
      args: [],
    );
  }
}

class AppLocalizationDelegate extends LocalizationsDelegate<S> {
  const AppLocalizationDelegate();

  List<Locale> get supportedLocales {
    return const <Locale>[
      Locale.fromSubtags(languageCode: 'en'),
      Locale.fromSubtags(languageCode: 'ar'),
      Locale.fromSubtags(languageCode: 'sv'),
    ];
  }

  @override
  bool isSupported(Locale locale) => _isSupported(locale);
  @override
  Future<S> load(Locale locale) => S.load(locale);
  @override
  bool shouldReload(AppLocalizationDelegate old) => false;

  bool _isSupported(Locale locale) {
    for (var supportedLocale in supportedLocales) {
      if (supportedLocale.languageCode == locale.languageCode) {
        return true;
      }
    }
    return false;
  }
}
