// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'technical_support_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$TechnicalSupportState {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TechnicalSupportState);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'TechnicalSupportState()';
}


}

/// @nodoc
class $TechnicalSupportStateCopyWith<$Res>  {
$TechnicalSupportStateCopyWith(TechnicalSupportState _, $Res Function(TechnicalSupportState) __);
}


/// Adds pattern-matching-related methods to [TechnicalSupportState].
extension TechnicalSupportStatePatterns on TechnicalSupportState {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( _Initial value)?  initial,TResult Function( _Loading value)?  loading,TResult Function( _Success value)?  success,TResult Function( _Error value)?  error,TResult Function( _ContactUsLoading value)?  contactUsLoading,TResult Function( _ContactUsSuccess value)?  contactUsSuccess,TResult Function( _ContactUsError value)?  contactUsError,required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Initial() when initial != null:
return initial(_that);case _Loading() when loading != null:
return loading(_that);case _Success() when success != null:
return success(_that);case _Error() when error != null:
return error(_that);case _ContactUsLoading() when contactUsLoading != null:
return contactUsLoading(_that);case _ContactUsSuccess() when contactUsSuccess != null:
return contactUsSuccess(_that);case _ContactUsError() when contactUsError != null:
return contactUsError(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( _Initial value)  initial,required TResult Function( _Loading value)  loading,required TResult Function( _Success value)  success,required TResult Function( _Error value)  error,required TResult Function( _ContactUsLoading value)  contactUsLoading,required TResult Function( _ContactUsSuccess value)  contactUsSuccess,required TResult Function( _ContactUsError value)  contactUsError,}){
final _that = this;
switch (_that) {
case _Initial():
return initial(_that);case _Loading():
return loading(_that);case _Success():
return success(_that);case _Error():
return error(_that);case _ContactUsLoading():
return contactUsLoading(_that);case _ContactUsSuccess():
return contactUsSuccess(_that);case _ContactUsError():
return contactUsError(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( _Initial value)?  initial,TResult? Function( _Loading value)?  loading,TResult? Function( _Success value)?  success,TResult? Function( _Error value)?  error,TResult? Function( _ContactUsLoading value)?  contactUsLoading,TResult? Function( _ContactUsSuccess value)?  contactUsSuccess,TResult? Function( _ContactUsError value)?  contactUsError,}){
final _that = this;
switch (_that) {
case _Initial() when initial != null:
return initial(_that);case _Loading() when loading != null:
return loading(_that);case _Success() when success != null:
return success(_that);case _Error() when error != null:
return error(_that);case _ContactUsLoading() when contactUsLoading != null:
return contactUsLoading(_that);case _ContactUsSuccess() when contactUsSuccess != null:
return contactUsSuccess(_that);case _ContactUsError() when contactUsError != null:
return contactUsError(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  initial,TResult Function()?  loading,TResult Function( TechnicalSupportData data)?  success,TResult Function( String message)?  error,TResult Function()?  contactUsLoading,TResult Function( String message)?  contactUsSuccess,TResult Function( String message)?  contactUsError,required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Initial() when initial != null:
return initial();case _Loading() when loading != null:
return loading();case _Success() when success != null:
return success(_that.data);case _Error() when error != null:
return error(_that.message);case _ContactUsLoading() when contactUsLoading != null:
return contactUsLoading();case _ContactUsSuccess() when contactUsSuccess != null:
return contactUsSuccess(_that.message);case _ContactUsError() when contactUsError != null:
return contactUsError(_that.message);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  initial,required TResult Function()  loading,required TResult Function( TechnicalSupportData data)  success,required TResult Function( String message)  error,required TResult Function()  contactUsLoading,required TResult Function( String message)  contactUsSuccess,required TResult Function( String message)  contactUsError,}) {final _that = this;
switch (_that) {
case _Initial():
return initial();case _Loading():
return loading();case _Success():
return success(_that.data);case _Error():
return error(_that.message);case _ContactUsLoading():
return contactUsLoading();case _ContactUsSuccess():
return contactUsSuccess(_that.message);case _ContactUsError():
return contactUsError(_that.message);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  initial,TResult? Function()?  loading,TResult? Function( TechnicalSupportData data)?  success,TResult? Function( String message)?  error,TResult? Function()?  contactUsLoading,TResult? Function( String message)?  contactUsSuccess,TResult? Function( String message)?  contactUsError,}) {final _that = this;
switch (_that) {
case _Initial() when initial != null:
return initial();case _Loading() when loading != null:
return loading();case _Success() when success != null:
return success(_that.data);case _Error() when error != null:
return error(_that.message);case _ContactUsLoading() when contactUsLoading != null:
return contactUsLoading();case _ContactUsSuccess() when contactUsSuccess != null:
return contactUsSuccess(_that.message);case _ContactUsError() when contactUsError != null:
return contactUsError(_that.message);case _:
  return null;

}
}

}

/// @nodoc


class _Initial implements TechnicalSupportState {
  const _Initial();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Initial);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'TechnicalSupportState.initial()';
}


}




/// @nodoc


class _Loading implements TechnicalSupportState {
  const _Loading();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Loading);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'TechnicalSupportState.loading()';
}


}




/// @nodoc


class _Success implements TechnicalSupportState {
  const _Success(this.data);
  

 final  TechnicalSupportData data;

/// Create a copy of TechnicalSupportState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SuccessCopyWith<_Success> get copyWith => __$SuccessCopyWithImpl<_Success>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Success&&(identical(other.data, data) || other.data == data));
}


@override
int get hashCode => Object.hash(runtimeType,data);

@override
String toString() {
  return 'TechnicalSupportState.success(data: $data)';
}


}

/// @nodoc
abstract mixin class _$SuccessCopyWith<$Res> implements $TechnicalSupportStateCopyWith<$Res> {
  factory _$SuccessCopyWith(_Success value, $Res Function(_Success) _then) = __$SuccessCopyWithImpl;
@useResult
$Res call({
 TechnicalSupportData data
});




}
/// @nodoc
class __$SuccessCopyWithImpl<$Res>
    implements _$SuccessCopyWith<$Res> {
  __$SuccessCopyWithImpl(this._self, this._then);

  final _Success _self;
  final $Res Function(_Success) _then;

/// Create a copy of TechnicalSupportState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? data = null,}) {
  return _then(_Success(
null == data ? _self.data : data // ignore: cast_nullable_to_non_nullable
as TechnicalSupportData,
  ));
}


}

/// @nodoc


class _Error implements TechnicalSupportState {
  const _Error(this.message);
  

 final  String message;

/// Create a copy of TechnicalSupportState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ErrorCopyWith<_Error> get copyWith => __$ErrorCopyWithImpl<_Error>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Error&&(identical(other.message, message) || other.message == message));
}


@override
int get hashCode => Object.hash(runtimeType,message);

@override
String toString() {
  return 'TechnicalSupportState.error(message: $message)';
}


}

/// @nodoc
abstract mixin class _$ErrorCopyWith<$Res> implements $TechnicalSupportStateCopyWith<$Res> {
  factory _$ErrorCopyWith(_Error value, $Res Function(_Error) _then) = __$ErrorCopyWithImpl;
@useResult
$Res call({
 String message
});




}
/// @nodoc
class __$ErrorCopyWithImpl<$Res>
    implements _$ErrorCopyWith<$Res> {
  __$ErrorCopyWithImpl(this._self, this._then);

  final _Error _self;
  final $Res Function(_Error) _then;

/// Create a copy of TechnicalSupportState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? message = null,}) {
  return _then(_Error(
null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class _ContactUsLoading implements TechnicalSupportState {
  const _ContactUsLoading();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ContactUsLoading);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'TechnicalSupportState.contactUsLoading()';
}


}




/// @nodoc


class _ContactUsSuccess implements TechnicalSupportState {
  const _ContactUsSuccess(this.message);
  

 final  String message;

/// Create a copy of TechnicalSupportState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ContactUsSuccessCopyWith<_ContactUsSuccess> get copyWith => __$ContactUsSuccessCopyWithImpl<_ContactUsSuccess>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ContactUsSuccess&&(identical(other.message, message) || other.message == message));
}


@override
int get hashCode => Object.hash(runtimeType,message);

@override
String toString() {
  return 'TechnicalSupportState.contactUsSuccess(message: $message)';
}


}

/// @nodoc
abstract mixin class _$ContactUsSuccessCopyWith<$Res> implements $TechnicalSupportStateCopyWith<$Res> {
  factory _$ContactUsSuccessCopyWith(_ContactUsSuccess value, $Res Function(_ContactUsSuccess) _then) = __$ContactUsSuccessCopyWithImpl;
@useResult
$Res call({
 String message
});




}
/// @nodoc
class __$ContactUsSuccessCopyWithImpl<$Res>
    implements _$ContactUsSuccessCopyWith<$Res> {
  __$ContactUsSuccessCopyWithImpl(this._self, this._then);

  final _ContactUsSuccess _self;
  final $Res Function(_ContactUsSuccess) _then;

/// Create a copy of TechnicalSupportState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? message = null,}) {
  return _then(_ContactUsSuccess(
null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class _ContactUsError implements TechnicalSupportState {
  const _ContactUsError(this.message);
  

 final  String message;

/// Create a copy of TechnicalSupportState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ContactUsErrorCopyWith<_ContactUsError> get copyWith => __$ContactUsErrorCopyWithImpl<_ContactUsError>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ContactUsError&&(identical(other.message, message) || other.message == message));
}


@override
int get hashCode => Object.hash(runtimeType,message);

@override
String toString() {
  return 'TechnicalSupportState.contactUsError(message: $message)';
}


}

/// @nodoc
abstract mixin class _$ContactUsErrorCopyWith<$Res> implements $TechnicalSupportStateCopyWith<$Res> {
  factory _$ContactUsErrorCopyWith(_ContactUsError value, $Res Function(_ContactUsError) _then) = __$ContactUsErrorCopyWithImpl;
@useResult
$Res call({
 String message
});




}
/// @nodoc
class __$ContactUsErrorCopyWithImpl<$Res>
    implements _$ContactUsErrorCopyWith<$Res> {
  __$ContactUsErrorCopyWithImpl(this._self, this._then);

  final _ContactUsError _self;
  final $Res Function(_ContactUsError) _then;

/// Create a copy of TechnicalSupportState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? message = null,}) {
  return _then(_ContactUsError(
null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
