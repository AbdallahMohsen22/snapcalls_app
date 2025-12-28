// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'agora_call_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$AgoraCallState {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AgoraCallState);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'AgoraCallState()';
}


}

/// @nodoc
class $AgoraCallStateCopyWith<$Res>  {
$AgoraCallStateCopyWith(AgoraCallState _, $Res Function(AgoraCallState) __);
}


/// Adds pattern-matching-related methods to [AgoraCallState].
extension AgoraCallStatePatterns on AgoraCallState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( _Initial value)?  initial,TResult Function( _Initializing value)?  initializing,TResult Function( _Joining value)?  joining,TResult Function( _Joined value)?  joined,TResult Function( _Leaving value)?  leaving,TResult Function( _Left value)?  left,TResult Function( _Error value)?  error,TResult Function( _Muted value)?  muted,TResult Function( _VideoToggled value)?  videoToggled,TResult Function( _SpeakerToggled value)?  speakerToggled,TResult Function( _CameraSwitched value)?  cameraSwitched,TResult Function( _RemoteUserJoined value)?  remoteUserJoined,TResult Function( _RemoteUserLeft value)?  remoteUserLeft,required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Initial() when initial != null:
return initial(_that);case _Initializing() when initializing != null:
return initializing(_that);case _Joining() when joining != null:
return joining(_that);case _Joined() when joined != null:
return joined(_that);case _Leaving() when leaving != null:
return leaving(_that);case _Left() when left != null:
return left(_that);case _Error() when error != null:
return error(_that);case _Muted() when muted != null:
return muted(_that);case _VideoToggled() when videoToggled != null:
return videoToggled(_that);case _SpeakerToggled() when speakerToggled != null:
return speakerToggled(_that);case _CameraSwitched() when cameraSwitched != null:
return cameraSwitched(_that);case _RemoteUserJoined() when remoteUserJoined != null:
return remoteUserJoined(_that);case _RemoteUserLeft() when remoteUserLeft != null:
return remoteUserLeft(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( _Initial value)  initial,required TResult Function( _Initializing value)  initializing,required TResult Function( _Joining value)  joining,required TResult Function( _Joined value)  joined,required TResult Function( _Leaving value)  leaving,required TResult Function( _Left value)  left,required TResult Function( _Error value)  error,required TResult Function( _Muted value)  muted,required TResult Function( _VideoToggled value)  videoToggled,required TResult Function( _SpeakerToggled value)  speakerToggled,required TResult Function( _CameraSwitched value)  cameraSwitched,required TResult Function( _RemoteUserJoined value)  remoteUserJoined,required TResult Function( _RemoteUserLeft value)  remoteUserLeft,}){
final _that = this;
switch (_that) {
case _Initial():
return initial(_that);case _Initializing():
return initializing(_that);case _Joining():
return joining(_that);case _Joined():
return joined(_that);case _Leaving():
return leaving(_that);case _Left():
return left(_that);case _Error():
return error(_that);case _Muted():
return muted(_that);case _VideoToggled():
return videoToggled(_that);case _SpeakerToggled():
return speakerToggled(_that);case _CameraSwitched():
return cameraSwitched(_that);case _RemoteUserJoined():
return remoteUserJoined(_that);case _RemoteUserLeft():
return remoteUserLeft(_that);case _:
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( _Initial value)?  initial,TResult? Function( _Initializing value)?  initializing,TResult? Function( _Joining value)?  joining,TResult? Function( _Joined value)?  joined,TResult? Function( _Leaving value)?  leaving,TResult? Function( _Left value)?  left,TResult? Function( _Error value)?  error,TResult? Function( _Muted value)?  muted,TResult? Function( _VideoToggled value)?  videoToggled,TResult? Function( _SpeakerToggled value)?  speakerToggled,TResult? Function( _CameraSwitched value)?  cameraSwitched,TResult? Function( _RemoteUserJoined value)?  remoteUserJoined,TResult? Function( _RemoteUserLeft value)?  remoteUserLeft,}){
final _that = this;
switch (_that) {
case _Initial() when initial != null:
return initial(_that);case _Initializing() when initializing != null:
return initializing(_that);case _Joining() when joining != null:
return joining(_that);case _Joined() when joined != null:
return joined(_that);case _Leaving() when leaving != null:
return leaving(_that);case _Left() when left != null:
return left(_that);case _Error() when error != null:
return error(_that);case _Muted() when muted != null:
return muted(_that);case _VideoToggled() when videoToggled != null:
return videoToggled(_that);case _SpeakerToggled() when speakerToggled != null:
return speakerToggled(_that);case _CameraSwitched() when cameraSwitched != null:
return cameraSwitched(_that);case _RemoteUserJoined() when remoteUserJoined != null:
return remoteUserJoined(_that);case _RemoteUserLeft() when remoteUserLeft != null:
return remoteUserLeft(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  initial,TResult Function()?  initializing,TResult Function()?  joining,TResult Function( String channelName,  int localUid)?  joined,TResult Function()?  leaving,TResult Function()?  left,TResult Function( String message)?  error,TResult Function( bool isMuted)?  muted,TResult Function( bool isVideoEnabled)?  videoToggled,TResult Function( bool isSpeakerEnabled)?  speakerToggled,TResult Function()?  cameraSwitched,TResult Function( int remoteUid)?  remoteUserJoined,TResult Function( int remoteUid)?  remoteUserLeft,required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Initial() when initial != null:
return initial();case _Initializing() when initializing != null:
return initializing();case _Joining() when joining != null:
return joining();case _Joined() when joined != null:
return joined(_that.channelName,_that.localUid);case _Leaving() when leaving != null:
return leaving();case _Left() when left != null:
return left();case _Error() when error != null:
return error(_that.message);case _Muted() when muted != null:
return muted(_that.isMuted);case _VideoToggled() when videoToggled != null:
return videoToggled(_that.isVideoEnabled);case _SpeakerToggled() when speakerToggled != null:
return speakerToggled(_that.isSpeakerEnabled);case _CameraSwitched() when cameraSwitched != null:
return cameraSwitched();case _RemoteUserJoined() when remoteUserJoined != null:
return remoteUserJoined(_that.remoteUid);case _RemoteUserLeft() when remoteUserLeft != null:
return remoteUserLeft(_that.remoteUid);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  initial,required TResult Function()  initializing,required TResult Function()  joining,required TResult Function( String channelName,  int localUid)  joined,required TResult Function()  leaving,required TResult Function()  left,required TResult Function( String message)  error,required TResult Function( bool isMuted)  muted,required TResult Function( bool isVideoEnabled)  videoToggled,required TResult Function( bool isSpeakerEnabled)  speakerToggled,required TResult Function()  cameraSwitched,required TResult Function( int remoteUid)  remoteUserJoined,required TResult Function( int remoteUid)  remoteUserLeft,}) {final _that = this;
switch (_that) {
case _Initial():
return initial();case _Initializing():
return initializing();case _Joining():
return joining();case _Joined():
return joined(_that.channelName,_that.localUid);case _Leaving():
return leaving();case _Left():
return left();case _Error():
return error(_that.message);case _Muted():
return muted(_that.isMuted);case _VideoToggled():
return videoToggled(_that.isVideoEnabled);case _SpeakerToggled():
return speakerToggled(_that.isSpeakerEnabled);case _CameraSwitched():
return cameraSwitched();case _RemoteUserJoined():
return remoteUserJoined(_that.remoteUid);case _RemoteUserLeft():
return remoteUserLeft(_that.remoteUid);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  initial,TResult? Function()?  initializing,TResult? Function()?  joining,TResult? Function( String channelName,  int localUid)?  joined,TResult? Function()?  leaving,TResult? Function()?  left,TResult? Function( String message)?  error,TResult? Function( bool isMuted)?  muted,TResult? Function( bool isVideoEnabled)?  videoToggled,TResult? Function( bool isSpeakerEnabled)?  speakerToggled,TResult? Function()?  cameraSwitched,TResult? Function( int remoteUid)?  remoteUserJoined,TResult? Function( int remoteUid)?  remoteUserLeft,}) {final _that = this;
switch (_that) {
case _Initial() when initial != null:
return initial();case _Initializing() when initializing != null:
return initializing();case _Joining() when joining != null:
return joining();case _Joined() when joined != null:
return joined(_that.channelName,_that.localUid);case _Leaving() when leaving != null:
return leaving();case _Left() when left != null:
return left();case _Error() when error != null:
return error(_that.message);case _Muted() when muted != null:
return muted(_that.isMuted);case _VideoToggled() when videoToggled != null:
return videoToggled(_that.isVideoEnabled);case _SpeakerToggled() when speakerToggled != null:
return speakerToggled(_that.isSpeakerEnabled);case _CameraSwitched() when cameraSwitched != null:
return cameraSwitched();case _RemoteUserJoined() when remoteUserJoined != null:
return remoteUserJoined(_that.remoteUid);case _RemoteUserLeft() when remoteUserLeft != null:
return remoteUserLeft(_that.remoteUid);case _:
  return null;

}
}

}

/// @nodoc


class _Initial implements AgoraCallState {
  const _Initial();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Initial);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'AgoraCallState.initial()';
}


}




/// @nodoc


class _Initializing implements AgoraCallState {
  const _Initializing();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Initializing);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'AgoraCallState.initializing()';
}


}




/// @nodoc


class _Joining implements AgoraCallState {
  const _Joining();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Joining);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'AgoraCallState.joining()';
}


}




/// @nodoc


class _Joined implements AgoraCallState {
  const _Joined({required this.channelName, required this.localUid});
  

 final  String channelName;
 final  int localUid;

/// Create a copy of AgoraCallState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$JoinedCopyWith<_Joined> get copyWith => __$JoinedCopyWithImpl<_Joined>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Joined&&(identical(other.channelName, channelName) || other.channelName == channelName)&&(identical(other.localUid, localUid) || other.localUid == localUid));
}


@override
int get hashCode => Object.hash(runtimeType,channelName,localUid);

@override
String toString() {
  return 'AgoraCallState.joined(channelName: $channelName, localUid: $localUid)';
}


}

/// @nodoc
abstract mixin class _$JoinedCopyWith<$Res> implements $AgoraCallStateCopyWith<$Res> {
  factory _$JoinedCopyWith(_Joined value, $Res Function(_Joined) _then) = __$JoinedCopyWithImpl;
@useResult
$Res call({
 String channelName, int localUid
});




}
/// @nodoc
class __$JoinedCopyWithImpl<$Res>
    implements _$JoinedCopyWith<$Res> {
  __$JoinedCopyWithImpl(this._self, this._then);

  final _Joined _self;
  final $Res Function(_Joined) _then;

/// Create a copy of AgoraCallState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? channelName = null,Object? localUid = null,}) {
  return _then(_Joined(
channelName: null == channelName ? _self.channelName : channelName // ignore: cast_nullable_to_non_nullable
as String,localUid: null == localUid ? _self.localUid : localUid // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

/// @nodoc


class _Leaving implements AgoraCallState {
  const _Leaving();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Leaving);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'AgoraCallState.leaving()';
}


}




/// @nodoc


class _Left implements AgoraCallState {
  const _Left();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Left);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'AgoraCallState.left()';
}


}




/// @nodoc


class _Error implements AgoraCallState {
  const _Error({required this.message});
  

 final  String message;

/// Create a copy of AgoraCallState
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
  return 'AgoraCallState.error(message: $message)';
}


}

/// @nodoc
abstract mixin class _$ErrorCopyWith<$Res> implements $AgoraCallStateCopyWith<$Res> {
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

/// Create a copy of AgoraCallState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? message = null,}) {
  return _then(_Error(
message: null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class _Muted implements AgoraCallState {
  const _Muted(this.isMuted);
  

 final  bool isMuted;

/// Create a copy of AgoraCallState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$MutedCopyWith<_Muted> get copyWith => __$MutedCopyWithImpl<_Muted>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Muted&&(identical(other.isMuted, isMuted) || other.isMuted == isMuted));
}


@override
int get hashCode => Object.hash(runtimeType,isMuted);

@override
String toString() {
  return 'AgoraCallState.muted(isMuted: $isMuted)';
}


}

/// @nodoc
abstract mixin class _$MutedCopyWith<$Res> implements $AgoraCallStateCopyWith<$Res> {
  factory _$MutedCopyWith(_Muted value, $Res Function(_Muted) _then) = __$MutedCopyWithImpl;
@useResult
$Res call({
 bool isMuted
});




}
/// @nodoc
class __$MutedCopyWithImpl<$Res>
    implements _$MutedCopyWith<$Res> {
  __$MutedCopyWithImpl(this._self, this._then);

  final _Muted _self;
  final $Res Function(_Muted) _then;

/// Create a copy of AgoraCallState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? isMuted = null,}) {
  return _then(_Muted(
null == isMuted ? _self.isMuted : isMuted // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

/// @nodoc


class _VideoToggled implements AgoraCallState {
  const _VideoToggled(this.isVideoEnabled);
  

 final  bool isVideoEnabled;

/// Create a copy of AgoraCallState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$VideoToggledCopyWith<_VideoToggled> get copyWith => __$VideoToggledCopyWithImpl<_VideoToggled>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _VideoToggled&&(identical(other.isVideoEnabled, isVideoEnabled) || other.isVideoEnabled == isVideoEnabled));
}


@override
int get hashCode => Object.hash(runtimeType,isVideoEnabled);

@override
String toString() {
  return 'AgoraCallState.videoToggled(isVideoEnabled: $isVideoEnabled)';
}


}

/// @nodoc
abstract mixin class _$VideoToggledCopyWith<$Res> implements $AgoraCallStateCopyWith<$Res> {
  factory _$VideoToggledCopyWith(_VideoToggled value, $Res Function(_VideoToggled) _then) = __$VideoToggledCopyWithImpl;
@useResult
$Res call({
 bool isVideoEnabled
});




}
/// @nodoc
class __$VideoToggledCopyWithImpl<$Res>
    implements _$VideoToggledCopyWith<$Res> {
  __$VideoToggledCopyWithImpl(this._self, this._then);

  final _VideoToggled _self;
  final $Res Function(_VideoToggled) _then;

/// Create a copy of AgoraCallState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? isVideoEnabled = null,}) {
  return _then(_VideoToggled(
null == isVideoEnabled ? _self.isVideoEnabled : isVideoEnabled // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

/// @nodoc


class _SpeakerToggled implements AgoraCallState {
  const _SpeakerToggled(this.isSpeakerEnabled);
  

 final  bool isSpeakerEnabled;

/// Create a copy of AgoraCallState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SpeakerToggledCopyWith<_SpeakerToggled> get copyWith => __$SpeakerToggledCopyWithImpl<_SpeakerToggled>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _SpeakerToggled&&(identical(other.isSpeakerEnabled, isSpeakerEnabled) || other.isSpeakerEnabled == isSpeakerEnabled));
}


@override
int get hashCode => Object.hash(runtimeType,isSpeakerEnabled);

@override
String toString() {
  return 'AgoraCallState.speakerToggled(isSpeakerEnabled: $isSpeakerEnabled)';
}


}

/// @nodoc
abstract mixin class _$SpeakerToggledCopyWith<$Res> implements $AgoraCallStateCopyWith<$Res> {
  factory _$SpeakerToggledCopyWith(_SpeakerToggled value, $Res Function(_SpeakerToggled) _then) = __$SpeakerToggledCopyWithImpl;
@useResult
$Res call({
 bool isSpeakerEnabled
});




}
/// @nodoc
class __$SpeakerToggledCopyWithImpl<$Res>
    implements _$SpeakerToggledCopyWith<$Res> {
  __$SpeakerToggledCopyWithImpl(this._self, this._then);

  final _SpeakerToggled _self;
  final $Res Function(_SpeakerToggled) _then;

/// Create a copy of AgoraCallState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? isSpeakerEnabled = null,}) {
  return _then(_SpeakerToggled(
null == isSpeakerEnabled ? _self.isSpeakerEnabled : isSpeakerEnabled // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

/// @nodoc


class _CameraSwitched implements AgoraCallState {
  const _CameraSwitched();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _CameraSwitched);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'AgoraCallState.cameraSwitched()';
}


}




/// @nodoc


class _RemoteUserJoined implements AgoraCallState {
  const _RemoteUserJoined(this.remoteUid);
  

 final  int remoteUid;

/// Create a copy of AgoraCallState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$RemoteUserJoinedCopyWith<_RemoteUserJoined> get copyWith => __$RemoteUserJoinedCopyWithImpl<_RemoteUserJoined>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _RemoteUserJoined&&(identical(other.remoteUid, remoteUid) || other.remoteUid == remoteUid));
}


@override
int get hashCode => Object.hash(runtimeType,remoteUid);

@override
String toString() {
  return 'AgoraCallState.remoteUserJoined(remoteUid: $remoteUid)';
}


}

/// @nodoc
abstract mixin class _$RemoteUserJoinedCopyWith<$Res> implements $AgoraCallStateCopyWith<$Res> {
  factory _$RemoteUserJoinedCopyWith(_RemoteUserJoined value, $Res Function(_RemoteUserJoined) _then) = __$RemoteUserJoinedCopyWithImpl;
@useResult
$Res call({
 int remoteUid
});




}
/// @nodoc
class __$RemoteUserJoinedCopyWithImpl<$Res>
    implements _$RemoteUserJoinedCopyWith<$Res> {
  __$RemoteUserJoinedCopyWithImpl(this._self, this._then);

  final _RemoteUserJoined _self;
  final $Res Function(_RemoteUserJoined) _then;

/// Create a copy of AgoraCallState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? remoteUid = null,}) {
  return _then(_RemoteUserJoined(
null == remoteUid ? _self.remoteUid : remoteUid // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

/// @nodoc


class _RemoteUserLeft implements AgoraCallState {
  const _RemoteUserLeft(this.remoteUid);
  

 final  int remoteUid;

/// Create a copy of AgoraCallState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$RemoteUserLeftCopyWith<_RemoteUserLeft> get copyWith => __$RemoteUserLeftCopyWithImpl<_RemoteUserLeft>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _RemoteUserLeft&&(identical(other.remoteUid, remoteUid) || other.remoteUid == remoteUid));
}


@override
int get hashCode => Object.hash(runtimeType,remoteUid);

@override
String toString() {
  return 'AgoraCallState.remoteUserLeft(remoteUid: $remoteUid)';
}


}

/// @nodoc
abstract mixin class _$RemoteUserLeftCopyWith<$Res> implements $AgoraCallStateCopyWith<$Res> {
  factory _$RemoteUserLeftCopyWith(_RemoteUserLeft value, $Res Function(_RemoteUserLeft) _then) = __$RemoteUserLeftCopyWithImpl;
@useResult
$Res call({
 int remoteUid
});




}
/// @nodoc
class __$RemoteUserLeftCopyWithImpl<$Res>
    implements _$RemoteUserLeftCopyWith<$Res> {
  __$RemoteUserLeftCopyWithImpl(this._self, this._then);

  final _RemoteUserLeft _self;
  final $Res Function(_RemoteUserLeft) _then;

/// Create a copy of AgoraCallState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? remoteUid = null,}) {
  return _then(_RemoteUserLeft(
null == remoteUid ? _self.remoteUid : remoteUid // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

// dart format on
