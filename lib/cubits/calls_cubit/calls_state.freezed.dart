// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'calls_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$CallsState {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CallsState);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'CallsState()';
}


}

/// @nodoc
class $CallsStateCopyWith<$Res>  {
$CallsStateCopyWith(CallsState _, $Res Function(CallsState) __);
}


/// Adds pattern-matching-related methods to [CallsState].
extension CallsStatePatterns on CallsState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( _Initial value)?  initial,TResult Function( _Loading value)?  loading,TResult Function( _Loaded value)?  loaded,TResult Function( _Error value)?  error,TResult Function( _StartCallLoading value)?  startCallLoading,TResult Function( _StartCallSuccess value)?  startCallSuccess,TResult Function( _StartCallError value)?  startCallError,TResult Function( _EndCallLoading value)?  endCallLoading,TResult Function( _EndCallSuccess value)?  endCallSuccess,TResult Function( _EndCallError value)?  endCallError,TResult Function( _AnswerCallLoading value)?  answerCallLoading,TResult Function( _AnswerCallSuccess value)?  answerCallSuccess,TResult Function( _AnswerCallError value)?  answerCallError,TResult Function( _IncomingCall value)?  incomingCall,TResult Function( _RemoteCallEnded value)?  remoteCallEnded,TResult Function( _CallDetailsLoading value)?  callDetailsLoading,TResult Function( _CallDetailsSuccess value)?  callDetailsSuccess,TResult Function( _CallDetailsError value)?  callDetailsError,required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Initial() when initial != null:
return initial(_that);case _Loading() when loading != null:
return loading(_that);case _Loaded() when loaded != null:
return loaded(_that);case _Error() when error != null:
return error(_that);case _StartCallLoading() when startCallLoading != null:
return startCallLoading(_that);case _StartCallSuccess() when startCallSuccess != null:
return startCallSuccess(_that);case _StartCallError() when startCallError != null:
return startCallError(_that);case _EndCallLoading() when endCallLoading != null:
return endCallLoading(_that);case _EndCallSuccess() when endCallSuccess != null:
return endCallSuccess(_that);case _EndCallError() when endCallError != null:
return endCallError(_that);case _AnswerCallLoading() when answerCallLoading != null:
return answerCallLoading(_that);case _AnswerCallSuccess() when answerCallSuccess != null:
return answerCallSuccess(_that);case _AnswerCallError() when answerCallError != null:
return answerCallError(_that);case _IncomingCall() when incomingCall != null:
return incomingCall(_that);case _RemoteCallEnded() when remoteCallEnded != null:
return remoteCallEnded(_that);case _CallDetailsLoading() when callDetailsLoading != null:
return callDetailsLoading(_that);case _CallDetailsSuccess() when callDetailsSuccess != null:
return callDetailsSuccess(_that);case _CallDetailsError() when callDetailsError != null:
return callDetailsError(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( _Initial value)  initial,required TResult Function( _Loading value)  loading,required TResult Function( _Loaded value)  loaded,required TResult Function( _Error value)  error,required TResult Function( _StartCallLoading value)  startCallLoading,required TResult Function( _StartCallSuccess value)  startCallSuccess,required TResult Function( _StartCallError value)  startCallError,required TResult Function( _EndCallLoading value)  endCallLoading,required TResult Function( _EndCallSuccess value)  endCallSuccess,required TResult Function( _EndCallError value)  endCallError,required TResult Function( _AnswerCallLoading value)  answerCallLoading,required TResult Function( _AnswerCallSuccess value)  answerCallSuccess,required TResult Function( _AnswerCallError value)  answerCallError,required TResult Function( _IncomingCall value)  incomingCall,required TResult Function( _RemoteCallEnded value)  remoteCallEnded,required TResult Function( _CallDetailsLoading value)  callDetailsLoading,required TResult Function( _CallDetailsSuccess value)  callDetailsSuccess,required TResult Function( _CallDetailsError value)  callDetailsError,}){
final _that = this;
switch (_that) {
case _Initial():
return initial(_that);case _Loading():
return loading(_that);case _Loaded():
return loaded(_that);case _Error():
return error(_that);case _StartCallLoading():
return startCallLoading(_that);case _StartCallSuccess():
return startCallSuccess(_that);case _StartCallError():
return startCallError(_that);case _EndCallLoading():
return endCallLoading(_that);case _EndCallSuccess():
return endCallSuccess(_that);case _EndCallError():
return endCallError(_that);case _AnswerCallLoading():
return answerCallLoading(_that);case _AnswerCallSuccess():
return answerCallSuccess(_that);case _AnswerCallError():
return answerCallError(_that);case _IncomingCall():
return incomingCall(_that);case _RemoteCallEnded():
return remoteCallEnded(_that);case _CallDetailsLoading():
return callDetailsLoading(_that);case _CallDetailsSuccess():
return callDetailsSuccess(_that);case _CallDetailsError():
return callDetailsError(_that);case _:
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( _Initial value)?  initial,TResult? Function( _Loading value)?  loading,TResult? Function( _Loaded value)?  loaded,TResult? Function( _Error value)?  error,TResult? Function( _StartCallLoading value)?  startCallLoading,TResult? Function( _StartCallSuccess value)?  startCallSuccess,TResult? Function( _StartCallError value)?  startCallError,TResult? Function( _EndCallLoading value)?  endCallLoading,TResult? Function( _EndCallSuccess value)?  endCallSuccess,TResult? Function( _EndCallError value)?  endCallError,TResult? Function( _AnswerCallLoading value)?  answerCallLoading,TResult? Function( _AnswerCallSuccess value)?  answerCallSuccess,TResult? Function( _AnswerCallError value)?  answerCallError,TResult? Function( _IncomingCall value)?  incomingCall,TResult? Function( _RemoteCallEnded value)?  remoteCallEnded,TResult? Function( _CallDetailsLoading value)?  callDetailsLoading,TResult? Function( _CallDetailsSuccess value)?  callDetailsSuccess,TResult? Function( _CallDetailsError value)?  callDetailsError,}){
final _that = this;
switch (_that) {
case _Initial() when initial != null:
return initial(_that);case _Loading() when loading != null:
return loading(_that);case _Loaded() when loaded != null:
return loaded(_that);case _Error() when error != null:
return error(_that);case _StartCallLoading() when startCallLoading != null:
return startCallLoading(_that);case _StartCallSuccess() when startCallSuccess != null:
return startCallSuccess(_that);case _StartCallError() when startCallError != null:
return startCallError(_that);case _EndCallLoading() when endCallLoading != null:
return endCallLoading(_that);case _EndCallSuccess() when endCallSuccess != null:
return endCallSuccess(_that);case _EndCallError() when endCallError != null:
return endCallError(_that);case _AnswerCallLoading() when answerCallLoading != null:
return answerCallLoading(_that);case _AnswerCallSuccess() when answerCallSuccess != null:
return answerCallSuccess(_that);case _AnswerCallError() when answerCallError != null:
return answerCallError(_that);case _IncomingCall() when incomingCall != null:
return incomingCall(_that);case _RemoteCallEnded() when remoteCallEnded != null:
return remoteCallEnded(_that);case _CallDetailsLoading() when callDetailsLoading != null:
return callDetailsLoading(_that);case _CallDetailsSuccess() when callDetailsSuccess != null:
return callDetailsSuccess(_that);case _CallDetailsError() when callDetailsError != null:
return callDetailsError(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  initial,TResult Function()?  loading,TResult Function( List<CallSessionResponseModel> calls)?  loaded,TResult Function( String message)?  error,TResult Function()?  startCallLoading,TResult Function( CallSessionResponseModel callSession)?  startCallSuccess,TResult Function( String message)?  startCallError,TResult Function()?  endCallLoading,TResult Function( CallSessionResponseModel? callSession)?  endCallSuccess,TResult Function( String message)?  endCallError,TResult Function()?  answerCallLoading,TResult Function( CallSessionResponseModel callSession)?  answerCallSuccess,TResult Function( String message)?  answerCallError,TResult Function( CallSessionResponseModel callSession)?  incomingCall,TResult Function( int sessionId)?  remoteCallEnded,TResult Function()?  callDetailsLoading,TResult Function( CallSessionResponseModel callSession)?  callDetailsSuccess,TResult Function( String message)?  callDetailsError,required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Initial() when initial != null:
return initial();case _Loading() when loading != null:
return loading();case _Loaded() when loaded != null:
return loaded(_that.calls);case _Error() when error != null:
return error(_that.message);case _StartCallLoading() when startCallLoading != null:
return startCallLoading();case _StartCallSuccess() when startCallSuccess != null:
return startCallSuccess(_that.callSession);case _StartCallError() when startCallError != null:
return startCallError(_that.message);case _EndCallLoading() when endCallLoading != null:
return endCallLoading();case _EndCallSuccess() when endCallSuccess != null:
return endCallSuccess(_that.callSession);case _EndCallError() when endCallError != null:
return endCallError(_that.message);case _AnswerCallLoading() when answerCallLoading != null:
return answerCallLoading();case _AnswerCallSuccess() when answerCallSuccess != null:
return answerCallSuccess(_that.callSession);case _AnswerCallError() when answerCallError != null:
return answerCallError(_that.message);case _IncomingCall() when incomingCall != null:
return incomingCall(_that.callSession);case _RemoteCallEnded() when remoteCallEnded != null:
return remoteCallEnded(_that.sessionId);case _CallDetailsLoading() when callDetailsLoading != null:
return callDetailsLoading();case _CallDetailsSuccess() when callDetailsSuccess != null:
return callDetailsSuccess(_that.callSession);case _CallDetailsError() when callDetailsError != null:
return callDetailsError(_that.message);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  initial,required TResult Function()  loading,required TResult Function( List<CallSessionResponseModel> calls)  loaded,required TResult Function( String message)  error,required TResult Function()  startCallLoading,required TResult Function( CallSessionResponseModel callSession)  startCallSuccess,required TResult Function( String message)  startCallError,required TResult Function()  endCallLoading,required TResult Function( CallSessionResponseModel? callSession)  endCallSuccess,required TResult Function( String message)  endCallError,required TResult Function()  answerCallLoading,required TResult Function( CallSessionResponseModel callSession)  answerCallSuccess,required TResult Function( String message)  answerCallError,required TResult Function( CallSessionResponseModel callSession)  incomingCall,required TResult Function( int sessionId)  remoteCallEnded,required TResult Function()  callDetailsLoading,required TResult Function( CallSessionResponseModel callSession)  callDetailsSuccess,required TResult Function( String message)  callDetailsError,}) {final _that = this;
switch (_that) {
case _Initial():
return initial();case _Loading():
return loading();case _Loaded():
return loaded(_that.calls);case _Error():
return error(_that.message);case _StartCallLoading():
return startCallLoading();case _StartCallSuccess():
return startCallSuccess(_that.callSession);case _StartCallError():
return startCallError(_that.message);case _EndCallLoading():
return endCallLoading();case _EndCallSuccess():
return endCallSuccess(_that.callSession);case _EndCallError():
return endCallError(_that.message);case _AnswerCallLoading():
return answerCallLoading();case _AnswerCallSuccess():
return answerCallSuccess(_that.callSession);case _AnswerCallError():
return answerCallError(_that.message);case _IncomingCall():
return incomingCall(_that.callSession);case _RemoteCallEnded():
return remoteCallEnded(_that.sessionId);case _CallDetailsLoading():
return callDetailsLoading();case _CallDetailsSuccess():
return callDetailsSuccess(_that.callSession);case _CallDetailsError():
return callDetailsError(_that.message);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  initial,TResult? Function()?  loading,TResult? Function( List<CallSessionResponseModel> calls)?  loaded,TResult? Function( String message)?  error,TResult? Function()?  startCallLoading,TResult? Function( CallSessionResponseModel callSession)?  startCallSuccess,TResult? Function( String message)?  startCallError,TResult? Function()?  endCallLoading,TResult? Function( CallSessionResponseModel? callSession)?  endCallSuccess,TResult? Function( String message)?  endCallError,TResult? Function()?  answerCallLoading,TResult? Function( CallSessionResponseModel callSession)?  answerCallSuccess,TResult? Function( String message)?  answerCallError,TResult? Function( CallSessionResponseModel callSession)?  incomingCall,TResult? Function( int sessionId)?  remoteCallEnded,TResult? Function()?  callDetailsLoading,TResult? Function( CallSessionResponseModel callSession)?  callDetailsSuccess,TResult? Function( String message)?  callDetailsError,}) {final _that = this;
switch (_that) {
case _Initial() when initial != null:
return initial();case _Loading() when loading != null:
return loading();case _Loaded() when loaded != null:
return loaded(_that.calls);case _Error() when error != null:
return error(_that.message);case _StartCallLoading() when startCallLoading != null:
return startCallLoading();case _StartCallSuccess() when startCallSuccess != null:
return startCallSuccess(_that.callSession);case _StartCallError() when startCallError != null:
return startCallError(_that.message);case _EndCallLoading() when endCallLoading != null:
return endCallLoading();case _EndCallSuccess() when endCallSuccess != null:
return endCallSuccess(_that.callSession);case _EndCallError() when endCallError != null:
return endCallError(_that.message);case _AnswerCallLoading() when answerCallLoading != null:
return answerCallLoading();case _AnswerCallSuccess() when answerCallSuccess != null:
return answerCallSuccess(_that.callSession);case _AnswerCallError() when answerCallError != null:
return answerCallError(_that.message);case _IncomingCall() when incomingCall != null:
return incomingCall(_that.callSession);case _RemoteCallEnded() when remoteCallEnded != null:
return remoteCallEnded(_that.sessionId);case _CallDetailsLoading() when callDetailsLoading != null:
return callDetailsLoading();case _CallDetailsSuccess() when callDetailsSuccess != null:
return callDetailsSuccess(_that.callSession);case _CallDetailsError() when callDetailsError != null:
return callDetailsError(_that.message);case _:
  return null;

}
}

}

/// @nodoc


class _Initial implements CallsState {
  const _Initial();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Initial);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'CallsState.initial()';
}


}




/// @nodoc


class _Loading implements CallsState {
  const _Loading();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Loading);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'CallsState.loading()';
}


}




/// @nodoc


class _Loaded implements CallsState {
  const _Loaded({required final  List<CallSessionResponseModel> calls}): _calls = calls;
  

 final  List<CallSessionResponseModel> _calls;
 List<CallSessionResponseModel> get calls {
  if (_calls is EqualUnmodifiableListView) return _calls;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_calls);
}


/// Create a copy of CallsState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$LoadedCopyWith<_Loaded> get copyWith => __$LoadedCopyWithImpl<_Loaded>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Loaded&&const DeepCollectionEquality().equals(other._calls, _calls));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_calls));

@override
String toString() {
  return 'CallsState.loaded(calls: $calls)';
}


}

/// @nodoc
abstract mixin class _$LoadedCopyWith<$Res> implements $CallsStateCopyWith<$Res> {
  factory _$LoadedCopyWith(_Loaded value, $Res Function(_Loaded) _then) = __$LoadedCopyWithImpl;
@useResult
$Res call({
 List<CallSessionResponseModel> calls
});




}
/// @nodoc
class __$LoadedCopyWithImpl<$Res>
    implements _$LoadedCopyWith<$Res> {
  __$LoadedCopyWithImpl(this._self, this._then);

  final _Loaded _self;
  final $Res Function(_Loaded) _then;

/// Create a copy of CallsState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? calls = null,}) {
  return _then(_Loaded(
calls: null == calls ? _self._calls : calls // ignore: cast_nullable_to_non_nullable
as List<CallSessionResponseModel>,
  ));
}


}

/// @nodoc


class _Error implements CallsState {
  const _Error({required this.message});
  

 final  String message;

/// Create a copy of CallsState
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
  return 'CallsState.error(message: $message)';
}


}

/// @nodoc
abstract mixin class _$ErrorCopyWith<$Res> implements $CallsStateCopyWith<$Res> {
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

/// Create a copy of CallsState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? message = null,}) {
  return _then(_Error(
message: null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class _StartCallLoading implements CallsState {
  const _StartCallLoading();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _StartCallLoading);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'CallsState.startCallLoading()';
}


}




/// @nodoc


class _StartCallSuccess implements CallsState {
  const _StartCallSuccess({required this.callSession});
  

 final  CallSessionResponseModel callSession;

/// Create a copy of CallsState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$StartCallSuccessCopyWith<_StartCallSuccess> get copyWith => __$StartCallSuccessCopyWithImpl<_StartCallSuccess>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _StartCallSuccess&&(identical(other.callSession, callSession) || other.callSession == callSession));
}


@override
int get hashCode => Object.hash(runtimeType,callSession);

@override
String toString() {
  return 'CallsState.startCallSuccess(callSession: $callSession)';
}


}

/// @nodoc
abstract mixin class _$StartCallSuccessCopyWith<$Res> implements $CallsStateCopyWith<$Res> {
  factory _$StartCallSuccessCopyWith(_StartCallSuccess value, $Res Function(_StartCallSuccess) _then) = __$StartCallSuccessCopyWithImpl;
@useResult
$Res call({
 CallSessionResponseModel callSession
});




}
/// @nodoc
class __$StartCallSuccessCopyWithImpl<$Res>
    implements _$StartCallSuccessCopyWith<$Res> {
  __$StartCallSuccessCopyWithImpl(this._self, this._then);

  final _StartCallSuccess _self;
  final $Res Function(_StartCallSuccess) _then;

/// Create a copy of CallsState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? callSession = null,}) {
  return _then(_StartCallSuccess(
callSession: null == callSession ? _self.callSession : callSession // ignore: cast_nullable_to_non_nullable
as CallSessionResponseModel,
  ));
}


}

/// @nodoc


class _StartCallError implements CallsState {
  const _StartCallError({required this.message});
  

 final  String message;

/// Create a copy of CallsState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$StartCallErrorCopyWith<_StartCallError> get copyWith => __$StartCallErrorCopyWithImpl<_StartCallError>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _StartCallError&&(identical(other.message, message) || other.message == message));
}


@override
int get hashCode => Object.hash(runtimeType,message);

@override
String toString() {
  return 'CallsState.startCallError(message: $message)';
}


}

/// @nodoc
abstract mixin class _$StartCallErrorCopyWith<$Res> implements $CallsStateCopyWith<$Res> {
  factory _$StartCallErrorCopyWith(_StartCallError value, $Res Function(_StartCallError) _then) = __$StartCallErrorCopyWithImpl;
@useResult
$Res call({
 String message
});




}
/// @nodoc
class __$StartCallErrorCopyWithImpl<$Res>
    implements _$StartCallErrorCopyWith<$Res> {
  __$StartCallErrorCopyWithImpl(this._self, this._then);

  final _StartCallError _self;
  final $Res Function(_StartCallError) _then;

/// Create a copy of CallsState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? message = null,}) {
  return _then(_StartCallError(
message: null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class _EndCallLoading implements CallsState {
  const _EndCallLoading();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _EndCallLoading);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'CallsState.endCallLoading()';
}


}




/// @nodoc


class _EndCallSuccess implements CallsState {
  const _EndCallSuccess({this.callSession});
  

 final  CallSessionResponseModel? callSession;

/// Create a copy of CallsState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$EndCallSuccessCopyWith<_EndCallSuccess> get copyWith => __$EndCallSuccessCopyWithImpl<_EndCallSuccess>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _EndCallSuccess&&(identical(other.callSession, callSession) || other.callSession == callSession));
}


@override
int get hashCode => Object.hash(runtimeType,callSession);

@override
String toString() {
  return 'CallsState.endCallSuccess(callSession: $callSession)';
}


}

/// @nodoc
abstract mixin class _$EndCallSuccessCopyWith<$Res> implements $CallsStateCopyWith<$Res> {
  factory _$EndCallSuccessCopyWith(_EndCallSuccess value, $Res Function(_EndCallSuccess) _then) = __$EndCallSuccessCopyWithImpl;
@useResult
$Res call({
 CallSessionResponseModel? callSession
});




}
/// @nodoc
class __$EndCallSuccessCopyWithImpl<$Res>
    implements _$EndCallSuccessCopyWith<$Res> {
  __$EndCallSuccessCopyWithImpl(this._self, this._then);

  final _EndCallSuccess _self;
  final $Res Function(_EndCallSuccess) _then;

/// Create a copy of CallsState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? callSession = freezed,}) {
  return _then(_EndCallSuccess(
callSession: freezed == callSession ? _self.callSession : callSession // ignore: cast_nullable_to_non_nullable
as CallSessionResponseModel?,
  ));
}


}

/// @nodoc


class _EndCallError implements CallsState {
  const _EndCallError({required this.message});
  

 final  String message;

/// Create a copy of CallsState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$EndCallErrorCopyWith<_EndCallError> get copyWith => __$EndCallErrorCopyWithImpl<_EndCallError>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _EndCallError&&(identical(other.message, message) || other.message == message));
}


@override
int get hashCode => Object.hash(runtimeType,message);

@override
String toString() {
  return 'CallsState.endCallError(message: $message)';
}


}

/// @nodoc
abstract mixin class _$EndCallErrorCopyWith<$Res> implements $CallsStateCopyWith<$Res> {
  factory _$EndCallErrorCopyWith(_EndCallError value, $Res Function(_EndCallError) _then) = __$EndCallErrorCopyWithImpl;
@useResult
$Res call({
 String message
});




}
/// @nodoc
class __$EndCallErrorCopyWithImpl<$Res>
    implements _$EndCallErrorCopyWith<$Res> {
  __$EndCallErrorCopyWithImpl(this._self, this._then);

  final _EndCallError _self;
  final $Res Function(_EndCallError) _then;

/// Create a copy of CallsState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? message = null,}) {
  return _then(_EndCallError(
message: null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class _AnswerCallLoading implements CallsState {
  const _AnswerCallLoading();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _AnswerCallLoading);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'CallsState.answerCallLoading()';
}


}




/// @nodoc


class _AnswerCallSuccess implements CallsState {
  const _AnswerCallSuccess({required this.callSession});
  

 final  CallSessionResponseModel callSession;

/// Create a copy of CallsState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AnswerCallSuccessCopyWith<_AnswerCallSuccess> get copyWith => __$AnswerCallSuccessCopyWithImpl<_AnswerCallSuccess>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _AnswerCallSuccess&&(identical(other.callSession, callSession) || other.callSession == callSession));
}


@override
int get hashCode => Object.hash(runtimeType,callSession);

@override
String toString() {
  return 'CallsState.answerCallSuccess(callSession: $callSession)';
}


}

/// @nodoc
abstract mixin class _$AnswerCallSuccessCopyWith<$Res> implements $CallsStateCopyWith<$Res> {
  factory _$AnswerCallSuccessCopyWith(_AnswerCallSuccess value, $Res Function(_AnswerCallSuccess) _then) = __$AnswerCallSuccessCopyWithImpl;
@useResult
$Res call({
 CallSessionResponseModel callSession
});




}
/// @nodoc
class __$AnswerCallSuccessCopyWithImpl<$Res>
    implements _$AnswerCallSuccessCopyWith<$Res> {
  __$AnswerCallSuccessCopyWithImpl(this._self, this._then);

  final _AnswerCallSuccess _self;
  final $Res Function(_AnswerCallSuccess) _then;

/// Create a copy of CallsState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? callSession = null,}) {
  return _then(_AnswerCallSuccess(
callSession: null == callSession ? _self.callSession : callSession // ignore: cast_nullable_to_non_nullable
as CallSessionResponseModel,
  ));
}


}

/// @nodoc


class _AnswerCallError implements CallsState {
  const _AnswerCallError({required this.message});
  

 final  String message;

/// Create a copy of CallsState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AnswerCallErrorCopyWith<_AnswerCallError> get copyWith => __$AnswerCallErrorCopyWithImpl<_AnswerCallError>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _AnswerCallError&&(identical(other.message, message) || other.message == message));
}


@override
int get hashCode => Object.hash(runtimeType,message);

@override
String toString() {
  return 'CallsState.answerCallError(message: $message)';
}


}

/// @nodoc
abstract mixin class _$AnswerCallErrorCopyWith<$Res> implements $CallsStateCopyWith<$Res> {
  factory _$AnswerCallErrorCopyWith(_AnswerCallError value, $Res Function(_AnswerCallError) _then) = __$AnswerCallErrorCopyWithImpl;
@useResult
$Res call({
 String message
});




}
/// @nodoc
class __$AnswerCallErrorCopyWithImpl<$Res>
    implements _$AnswerCallErrorCopyWith<$Res> {
  __$AnswerCallErrorCopyWithImpl(this._self, this._then);

  final _AnswerCallError _self;
  final $Res Function(_AnswerCallError) _then;

/// Create a copy of CallsState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? message = null,}) {
  return _then(_AnswerCallError(
message: null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class _IncomingCall implements CallsState {
  const _IncomingCall({required this.callSession});
  

 final  CallSessionResponseModel callSession;

/// Create a copy of CallsState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$IncomingCallCopyWith<_IncomingCall> get copyWith => __$IncomingCallCopyWithImpl<_IncomingCall>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _IncomingCall&&(identical(other.callSession, callSession) || other.callSession == callSession));
}


@override
int get hashCode => Object.hash(runtimeType,callSession);

@override
String toString() {
  return 'CallsState.incomingCall(callSession: $callSession)';
}


}

/// @nodoc
abstract mixin class _$IncomingCallCopyWith<$Res> implements $CallsStateCopyWith<$Res> {
  factory _$IncomingCallCopyWith(_IncomingCall value, $Res Function(_IncomingCall) _then) = __$IncomingCallCopyWithImpl;
@useResult
$Res call({
 CallSessionResponseModel callSession
});




}
/// @nodoc
class __$IncomingCallCopyWithImpl<$Res>
    implements _$IncomingCallCopyWith<$Res> {
  __$IncomingCallCopyWithImpl(this._self, this._then);

  final _IncomingCall _self;
  final $Res Function(_IncomingCall) _then;

/// Create a copy of CallsState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? callSession = null,}) {
  return _then(_IncomingCall(
callSession: null == callSession ? _self.callSession : callSession // ignore: cast_nullable_to_non_nullable
as CallSessionResponseModel,
  ));
}


}

/// @nodoc


class _RemoteCallEnded implements CallsState {
  const _RemoteCallEnded({required this.sessionId});
  

 final  int sessionId;

/// Create a copy of CallsState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$RemoteCallEndedCopyWith<_RemoteCallEnded> get copyWith => __$RemoteCallEndedCopyWithImpl<_RemoteCallEnded>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _RemoteCallEnded&&(identical(other.sessionId, sessionId) || other.sessionId == sessionId));
}


@override
int get hashCode => Object.hash(runtimeType,sessionId);

@override
String toString() {
  return 'CallsState.remoteCallEnded(sessionId: $sessionId)';
}


}

/// @nodoc
abstract mixin class _$RemoteCallEndedCopyWith<$Res> implements $CallsStateCopyWith<$Res> {
  factory _$RemoteCallEndedCopyWith(_RemoteCallEnded value, $Res Function(_RemoteCallEnded) _then) = __$RemoteCallEndedCopyWithImpl;
@useResult
$Res call({
 int sessionId
});




}
/// @nodoc
class __$RemoteCallEndedCopyWithImpl<$Res>
    implements _$RemoteCallEndedCopyWith<$Res> {
  __$RemoteCallEndedCopyWithImpl(this._self, this._then);

  final _RemoteCallEnded _self;
  final $Res Function(_RemoteCallEnded) _then;

/// Create a copy of CallsState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? sessionId = null,}) {
  return _then(_RemoteCallEnded(
sessionId: null == sessionId ? _self.sessionId : sessionId // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

/// @nodoc


class _CallDetailsLoading implements CallsState {
  const _CallDetailsLoading();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _CallDetailsLoading);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'CallsState.callDetailsLoading()';
}


}




/// @nodoc


class _CallDetailsSuccess implements CallsState {
  const _CallDetailsSuccess({required this.callSession});
  

 final  CallSessionResponseModel callSession;

/// Create a copy of CallsState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CallDetailsSuccessCopyWith<_CallDetailsSuccess> get copyWith => __$CallDetailsSuccessCopyWithImpl<_CallDetailsSuccess>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _CallDetailsSuccess&&(identical(other.callSession, callSession) || other.callSession == callSession));
}


@override
int get hashCode => Object.hash(runtimeType,callSession);

@override
String toString() {
  return 'CallsState.callDetailsSuccess(callSession: $callSession)';
}


}

/// @nodoc
abstract mixin class _$CallDetailsSuccessCopyWith<$Res> implements $CallsStateCopyWith<$Res> {
  factory _$CallDetailsSuccessCopyWith(_CallDetailsSuccess value, $Res Function(_CallDetailsSuccess) _then) = __$CallDetailsSuccessCopyWithImpl;
@useResult
$Res call({
 CallSessionResponseModel callSession
});




}
/// @nodoc
class __$CallDetailsSuccessCopyWithImpl<$Res>
    implements _$CallDetailsSuccessCopyWith<$Res> {
  __$CallDetailsSuccessCopyWithImpl(this._self, this._then);

  final _CallDetailsSuccess _self;
  final $Res Function(_CallDetailsSuccess) _then;

/// Create a copy of CallsState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? callSession = null,}) {
  return _then(_CallDetailsSuccess(
callSession: null == callSession ? _self.callSession : callSession // ignore: cast_nullable_to_non_nullable
as CallSessionResponseModel,
  ));
}


}

/// @nodoc


class _CallDetailsError implements CallsState {
  const _CallDetailsError({required this.message});
  

 final  String message;

/// Create a copy of CallsState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CallDetailsErrorCopyWith<_CallDetailsError> get copyWith => __$CallDetailsErrorCopyWithImpl<_CallDetailsError>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _CallDetailsError&&(identical(other.message, message) || other.message == message));
}


@override
int get hashCode => Object.hash(runtimeType,message);

@override
String toString() {
  return 'CallsState.callDetailsError(message: $message)';
}


}

/// @nodoc
abstract mixin class _$CallDetailsErrorCopyWith<$Res> implements $CallsStateCopyWith<$Res> {
  factory _$CallDetailsErrorCopyWith(_CallDetailsError value, $Res Function(_CallDetailsError) _then) = __$CallDetailsErrorCopyWithImpl;
@useResult
$Res call({
 String message
});




}
/// @nodoc
class __$CallDetailsErrorCopyWithImpl<$Res>
    implements _$CallDetailsErrorCopyWith<$Res> {
  __$CallDetailsErrorCopyWithImpl(this._self, this._then);

  final _CallDetailsError _self;
  final $Res Function(_CallDetailsError) _then;

/// Create a copy of CallsState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? message = null,}) {
  return _then(_CallDetailsError(
message: null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
