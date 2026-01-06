// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'chat_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$ChatState {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ChatState);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'ChatState()';
}


}

/// @nodoc
class $ChatStateCopyWith<$Res>  {
$ChatStateCopyWith(ChatState _, $Res Function(ChatState) __);
}


/// Adds pattern-matching-related methods to [ChatState].
extension ChatStatePatterns on ChatState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( _Initial value)?  initial,TResult Function( _CreateChatLoading value)?  createChatLoading,TResult Function( _CreateChatSuccess value)?  createChatSuccess,TResult Function( _CreateChatError value)?  createChatError,TResult Function( _GetMessagesLoading value)?  getMessagesLoading,TResult Function( _GetMessagesSuccess value)?  getMessagesSuccess,TResult Function( _GetMessagesError value)?  getMessagesError,TResult Function( _SendMessageLoading value)?  sendMessageLoading,TResult Function( _SendMessageSuccess value)?  sendMessageSuccess,TResult Function( _SendMessageError value)?  sendMessageError,TResult Function( _NewMessageReceived value)?  newMessageReceived,required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Initial() when initial != null:
return initial(_that);case _CreateChatLoading() when createChatLoading != null:
return createChatLoading(_that);case _CreateChatSuccess() when createChatSuccess != null:
return createChatSuccess(_that);case _CreateChatError() when createChatError != null:
return createChatError(_that);case _GetMessagesLoading() when getMessagesLoading != null:
return getMessagesLoading(_that);case _GetMessagesSuccess() when getMessagesSuccess != null:
return getMessagesSuccess(_that);case _GetMessagesError() when getMessagesError != null:
return getMessagesError(_that);case _SendMessageLoading() when sendMessageLoading != null:
return sendMessageLoading(_that);case _SendMessageSuccess() when sendMessageSuccess != null:
return sendMessageSuccess(_that);case _SendMessageError() when sendMessageError != null:
return sendMessageError(_that);case _NewMessageReceived() when newMessageReceived != null:
return newMessageReceived(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( _Initial value)  initial,required TResult Function( _CreateChatLoading value)  createChatLoading,required TResult Function( _CreateChatSuccess value)  createChatSuccess,required TResult Function( _CreateChatError value)  createChatError,required TResult Function( _GetMessagesLoading value)  getMessagesLoading,required TResult Function( _GetMessagesSuccess value)  getMessagesSuccess,required TResult Function( _GetMessagesError value)  getMessagesError,required TResult Function( _SendMessageLoading value)  sendMessageLoading,required TResult Function( _SendMessageSuccess value)  sendMessageSuccess,required TResult Function( _SendMessageError value)  sendMessageError,required TResult Function( _NewMessageReceived value)  newMessageReceived,}){
final _that = this;
switch (_that) {
case _Initial():
return initial(_that);case _CreateChatLoading():
return createChatLoading(_that);case _CreateChatSuccess():
return createChatSuccess(_that);case _CreateChatError():
return createChatError(_that);case _GetMessagesLoading():
return getMessagesLoading(_that);case _GetMessagesSuccess():
return getMessagesSuccess(_that);case _GetMessagesError():
return getMessagesError(_that);case _SendMessageLoading():
return sendMessageLoading(_that);case _SendMessageSuccess():
return sendMessageSuccess(_that);case _SendMessageError():
return sendMessageError(_that);case _NewMessageReceived():
return newMessageReceived(_that);case _:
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( _Initial value)?  initial,TResult? Function( _CreateChatLoading value)?  createChatLoading,TResult? Function( _CreateChatSuccess value)?  createChatSuccess,TResult? Function( _CreateChatError value)?  createChatError,TResult? Function( _GetMessagesLoading value)?  getMessagesLoading,TResult? Function( _GetMessagesSuccess value)?  getMessagesSuccess,TResult? Function( _GetMessagesError value)?  getMessagesError,TResult? Function( _SendMessageLoading value)?  sendMessageLoading,TResult? Function( _SendMessageSuccess value)?  sendMessageSuccess,TResult? Function( _SendMessageError value)?  sendMessageError,TResult? Function( _NewMessageReceived value)?  newMessageReceived,}){
final _that = this;
switch (_that) {
case _Initial() when initial != null:
return initial(_that);case _CreateChatLoading() when createChatLoading != null:
return createChatLoading(_that);case _CreateChatSuccess() when createChatSuccess != null:
return createChatSuccess(_that);case _CreateChatError() when createChatError != null:
return createChatError(_that);case _GetMessagesLoading() when getMessagesLoading != null:
return getMessagesLoading(_that);case _GetMessagesSuccess() when getMessagesSuccess != null:
return getMessagesSuccess(_that);case _GetMessagesError() when getMessagesError != null:
return getMessagesError(_that);case _SendMessageLoading() when sendMessageLoading != null:
return sendMessageLoading(_that);case _SendMessageSuccess() when sendMessageSuccess != null:
return sendMessageSuccess(_that);case _SendMessageError() when sendMessageError != null:
return sendMessageError(_that);case _NewMessageReceived() when newMessageReceived != null:
return newMessageReceived(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  initial,TResult Function()?  createChatLoading,TResult Function( ChatModel chat)?  createChatSuccess,TResult Function( String message)?  createChatError,TResult Function()?  getMessagesLoading,TResult Function( List<MessageModel> messages,  bool hasReachedMax)?  getMessagesSuccess,TResult Function( String message)?  getMessagesError,TResult Function()?  sendMessageLoading,TResult Function( MessageModel message)?  sendMessageSuccess,TResult Function( String message)?  sendMessageError,TResult Function( MessageModel message)?  newMessageReceived,required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Initial() when initial != null:
return initial();case _CreateChatLoading() when createChatLoading != null:
return createChatLoading();case _CreateChatSuccess() when createChatSuccess != null:
return createChatSuccess(_that.chat);case _CreateChatError() when createChatError != null:
return createChatError(_that.message);case _GetMessagesLoading() when getMessagesLoading != null:
return getMessagesLoading();case _GetMessagesSuccess() when getMessagesSuccess != null:
return getMessagesSuccess(_that.messages,_that.hasReachedMax);case _GetMessagesError() when getMessagesError != null:
return getMessagesError(_that.message);case _SendMessageLoading() when sendMessageLoading != null:
return sendMessageLoading();case _SendMessageSuccess() when sendMessageSuccess != null:
return sendMessageSuccess(_that.message);case _SendMessageError() when sendMessageError != null:
return sendMessageError(_that.message);case _NewMessageReceived() when newMessageReceived != null:
return newMessageReceived(_that.message);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  initial,required TResult Function()  createChatLoading,required TResult Function( ChatModel chat)  createChatSuccess,required TResult Function( String message)  createChatError,required TResult Function()  getMessagesLoading,required TResult Function( List<MessageModel> messages,  bool hasReachedMax)  getMessagesSuccess,required TResult Function( String message)  getMessagesError,required TResult Function()  sendMessageLoading,required TResult Function( MessageModel message)  sendMessageSuccess,required TResult Function( String message)  sendMessageError,required TResult Function( MessageModel message)  newMessageReceived,}) {final _that = this;
switch (_that) {
case _Initial():
return initial();case _CreateChatLoading():
return createChatLoading();case _CreateChatSuccess():
return createChatSuccess(_that.chat);case _CreateChatError():
return createChatError(_that.message);case _GetMessagesLoading():
return getMessagesLoading();case _GetMessagesSuccess():
return getMessagesSuccess(_that.messages,_that.hasReachedMax);case _GetMessagesError():
return getMessagesError(_that.message);case _SendMessageLoading():
return sendMessageLoading();case _SendMessageSuccess():
return sendMessageSuccess(_that.message);case _SendMessageError():
return sendMessageError(_that.message);case _NewMessageReceived():
return newMessageReceived(_that.message);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  initial,TResult? Function()?  createChatLoading,TResult? Function( ChatModel chat)?  createChatSuccess,TResult? Function( String message)?  createChatError,TResult? Function()?  getMessagesLoading,TResult? Function( List<MessageModel> messages,  bool hasReachedMax)?  getMessagesSuccess,TResult? Function( String message)?  getMessagesError,TResult? Function()?  sendMessageLoading,TResult? Function( MessageModel message)?  sendMessageSuccess,TResult? Function( String message)?  sendMessageError,TResult? Function( MessageModel message)?  newMessageReceived,}) {final _that = this;
switch (_that) {
case _Initial() when initial != null:
return initial();case _CreateChatLoading() when createChatLoading != null:
return createChatLoading();case _CreateChatSuccess() when createChatSuccess != null:
return createChatSuccess(_that.chat);case _CreateChatError() when createChatError != null:
return createChatError(_that.message);case _GetMessagesLoading() when getMessagesLoading != null:
return getMessagesLoading();case _GetMessagesSuccess() when getMessagesSuccess != null:
return getMessagesSuccess(_that.messages,_that.hasReachedMax);case _GetMessagesError() when getMessagesError != null:
return getMessagesError(_that.message);case _SendMessageLoading() when sendMessageLoading != null:
return sendMessageLoading();case _SendMessageSuccess() when sendMessageSuccess != null:
return sendMessageSuccess(_that.message);case _SendMessageError() when sendMessageError != null:
return sendMessageError(_that.message);case _NewMessageReceived() when newMessageReceived != null:
return newMessageReceived(_that.message);case _:
  return null;

}
}

}

/// @nodoc


class _Initial implements ChatState {
  const _Initial();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Initial);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'ChatState.initial()';
}


}




/// @nodoc


class _CreateChatLoading implements ChatState {
  const _CreateChatLoading();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _CreateChatLoading);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'ChatState.createChatLoading()';
}


}




/// @nodoc


class _CreateChatSuccess implements ChatState {
  const _CreateChatSuccess({required this.chat});
  

 final  ChatModel chat;

/// Create a copy of ChatState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CreateChatSuccessCopyWith<_CreateChatSuccess> get copyWith => __$CreateChatSuccessCopyWithImpl<_CreateChatSuccess>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _CreateChatSuccess&&(identical(other.chat, chat) || other.chat == chat));
}


@override
int get hashCode => Object.hash(runtimeType,chat);

@override
String toString() {
  return 'ChatState.createChatSuccess(chat: $chat)';
}


}

/// @nodoc
abstract mixin class _$CreateChatSuccessCopyWith<$Res> implements $ChatStateCopyWith<$Res> {
  factory _$CreateChatSuccessCopyWith(_CreateChatSuccess value, $Res Function(_CreateChatSuccess) _then) = __$CreateChatSuccessCopyWithImpl;
@useResult
$Res call({
 ChatModel chat
});




}
/// @nodoc
class __$CreateChatSuccessCopyWithImpl<$Res>
    implements _$CreateChatSuccessCopyWith<$Res> {
  __$CreateChatSuccessCopyWithImpl(this._self, this._then);

  final _CreateChatSuccess _self;
  final $Res Function(_CreateChatSuccess) _then;

/// Create a copy of ChatState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? chat = null,}) {
  return _then(_CreateChatSuccess(
chat: null == chat ? _self.chat : chat // ignore: cast_nullable_to_non_nullable
as ChatModel,
  ));
}


}

/// @nodoc


class _CreateChatError implements ChatState {
  const _CreateChatError({required this.message});
  

 final  String message;

/// Create a copy of ChatState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CreateChatErrorCopyWith<_CreateChatError> get copyWith => __$CreateChatErrorCopyWithImpl<_CreateChatError>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _CreateChatError&&(identical(other.message, message) || other.message == message));
}


@override
int get hashCode => Object.hash(runtimeType,message);

@override
String toString() {
  return 'ChatState.createChatError(message: $message)';
}


}

/// @nodoc
abstract mixin class _$CreateChatErrorCopyWith<$Res> implements $ChatStateCopyWith<$Res> {
  factory _$CreateChatErrorCopyWith(_CreateChatError value, $Res Function(_CreateChatError) _then) = __$CreateChatErrorCopyWithImpl;
@useResult
$Res call({
 String message
});




}
/// @nodoc
class __$CreateChatErrorCopyWithImpl<$Res>
    implements _$CreateChatErrorCopyWith<$Res> {
  __$CreateChatErrorCopyWithImpl(this._self, this._then);

  final _CreateChatError _self;
  final $Res Function(_CreateChatError) _then;

/// Create a copy of ChatState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? message = null,}) {
  return _then(_CreateChatError(
message: null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class _GetMessagesLoading implements ChatState {
  const _GetMessagesLoading();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _GetMessagesLoading);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'ChatState.getMessagesLoading()';
}


}




/// @nodoc


class _GetMessagesSuccess implements ChatState {
  const _GetMessagesSuccess({required final  List<MessageModel> messages, required this.hasReachedMax}): _messages = messages;
  

 final  List<MessageModel> _messages;
 List<MessageModel> get messages {
  if (_messages is EqualUnmodifiableListView) return _messages;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_messages);
}

 final  bool hasReachedMax;

/// Create a copy of ChatState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$GetMessagesSuccessCopyWith<_GetMessagesSuccess> get copyWith => __$GetMessagesSuccessCopyWithImpl<_GetMessagesSuccess>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _GetMessagesSuccess&&const DeepCollectionEquality().equals(other._messages, _messages)&&(identical(other.hasReachedMax, hasReachedMax) || other.hasReachedMax == hasReachedMax));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_messages),hasReachedMax);

@override
String toString() {
  return 'ChatState.getMessagesSuccess(messages: $messages, hasReachedMax: $hasReachedMax)';
}


}

/// @nodoc
abstract mixin class _$GetMessagesSuccessCopyWith<$Res> implements $ChatStateCopyWith<$Res> {
  factory _$GetMessagesSuccessCopyWith(_GetMessagesSuccess value, $Res Function(_GetMessagesSuccess) _then) = __$GetMessagesSuccessCopyWithImpl;
@useResult
$Res call({
 List<MessageModel> messages, bool hasReachedMax
});




}
/// @nodoc
class __$GetMessagesSuccessCopyWithImpl<$Res>
    implements _$GetMessagesSuccessCopyWith<$Res> {
  __$GetMessagesSuccessCopyWithImpl(this._self, this._then);

  final _GetMessagesSuccess _self;
  final $Res Function(_GetMessagesSuccess) _then;

/// Create a copy of ChatState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? messages = null,Object? hasReachedMax = null,}) {
  return _then(_GetMessagesSuccess(
messages: null == messages ? _self._messages : messages // ignore: cast_nullable_to_non_nullable
as List<MessageModel>,hasReachedMax: null == hasReachedMax ? _self.hasReachedMax : hasReachedMax // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

/// @nodoc


class _GetMessagesError implements ChatState {
  const _GetMessagesError({required this.message});
  

 final  String message;

/// Create a copy of ChatState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$GetMessagesErrorCopyWith<_GetMessagesError> get copyWith => __$GetMessagesErrorCopyWithImpl<_GetMessagesError>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _GetMessagesError&&(identical(other.message, message) || other.message == message));
}


@override
int get hashCode => Object.hash(runtimeType,message);

@override
String toString() {
  return 'ChatState.getMessagesError(message: $message)';
}


}

/// @nodoc
abstract mixin class _$GetMessagesErrorCopyWith<$Res> implements $ChatStateCopyWith<$Res> {
  factory _$GetMessagesErrorCopyWith(_GetMessagesError value, $Res Function(_GetMessagesError) _then) = __$GetMessagesErrorCopyWithImpl;
@useResult
$Res call({
 String message
});




}
/// @nodoc
class __$GetMessagesErrorCopyWithImpl<$Res>
    implements _$GetMessagesErrorCopyWith<$Res> {
  __$GetMessagesErrorCopyWithImpl(this._self, this._then);

  final _GetMessagesError _self;
  final $Res Function(_GetMessagesError) _then;

/// Create a copy of ChatState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? message = null,}) {
  return _then(_GetMessagesError(
message: null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class _SendMessageLoading implements ChatState {
  const _SendMessageLoading();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _SendMessageLoading);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'ChatState.sendMessageLoading()';
}


}




/// @nodoc


class _SendMessageSuccess implements ChatState {
  const _SendMessageSuccess({required this.message});
  

 final  MessageModel message;

/// Create a copy of ChatState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SendMessageSuccessCopyWith<_SendMessageSuccess> get copyWith => __$SendMessageSuccessCopyWithImpl<_SendMessageSuccess>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _SendMessageSuccess&&(identical(other.message, message) || other.message == message));
}


@override
int get hashCode => Object.hash(runtimeType,message);

@override
String toString() {
  return 'ChatState.sendMessageSuccess(message: $message)';
}


}

/// @nodoc
abstract mixin class _$SendMessageSuccessCopyWith<$Res> implements $ChatStateCopyWith<$Res> {
  factory _$SendMessageSuccessCopyWith(_SendMessageSuccess value, $Res Function(_SendMessageSuccess) _then) = __$SendMessageSuccessCopyWithImpl;
@useResult
$Res call({
 MessageModel message
});




}
/// @nodoc
class __$SendMessageSuccessCopyWithImpl<$Res>
    implements _$SendMessageSuccessCopyWith<$Res> {
  __$SendMessageSuccessCopyWithImpl(this._self, this._then);

  final _SendMessageSuccess _self;
  final $Res Function(_SendMessageSuccess) _then;

/// Create a copy of ChatState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? message = null,}) {
  return _then(_SendMessageSuccess(
message: null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as MessageModel,
  ));
}


}

/// @nodoc


class _SendMessageError implements ChatState {
  const _SendMessageError({required this.message});
  

 final  String message;

/// Create a copy of ChatState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SendMessageErrorCopyWith<_SendMessageError> get copyWith => __$SendMessageErrorCopyWithImpl<_SendMessageError>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _SendMessageError&&(identical(other.message, message) || other.message == message));
}


@override
int get hashCode => Object.hash(runtimeType,message);

@override
String toString() {
  return 'ChatState.sendMessageError(message: $message)';
}


}

/// @nodoc
abstract mixin class _$SendMessageErrorCopyWith<$Res> implements $ChatStateCopyWith<$Res> {
  factory _$SendMessageErrorCopyWith(_SendMessageError value, $Res Function(_SendMessageError) _then) = __$SendMessageErrorCopyWithImpl;
@useResult
$Res call({
 String message
});




}
/// @nodoc
class __$SendMessageErrorCopyWithImpl<$Res>
    implements _$SendMessageErrorCopyWith<$Res> {
  __$SendMessageErrorCopyWithImpl(this._self, this._then);

  final _SendMessageError _self;
  final $Res Function(_SendMessageError) _then;

/// Create a copy of ChatState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? message = null,}) {
  return _then(_SendMessageError(
message: null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class _NewMessageReceived implements ChatState {
  const _NewMessageReceived({required this.message});
  

 final  MessageModel message;

/// Create a copy of ChatState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$NewMessageReceivedCopyWith<_NewMessageReceived> get copyWith => __$NewMessageReceivedCopyWithImpl<_NewMessageReceived>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _NewMessageReceived&&(identical(other.message, message) || other.message == message));
}


@override
int get hashCode => Object.hash(runtimeType,message);

@override
String toString() {
  return 'ChatState.newMessageReceived(message: $message)';
}


}

/// @nodoc
abstract mixin class _$NewMessageReceivedCopyWith<$Res> implements $ChatStateCopyWith<$Res> {
  factory _$NewMessageReceivedCopyWith(_NewMessageReceived value, $Res Function(_NewMessageReceived) _then) = __$NewMessageReceivedCopyWithImpl;
@useResult
$Res call({
 MessageModel message
});




}
/// @nodoc
class __$NewMessageReceivedCopyWithImpl<$Res>
    implements _$NewMessageReceivedCopyWith<$Res> {
  __$NewMessageReceivedCopyWithImpl(this._self, this._then);

  final _NewMessageReceived _self;
  final $Res Function(_NewMessageReceived) _then;

/// Create a copy of ChatState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? message = null,}) {
  return _then(_NewMessageReceived(
message: null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as MessageModel,
  ));
}


}

// dart format on
