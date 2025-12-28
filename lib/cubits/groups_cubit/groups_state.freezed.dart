// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'groups_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$GroupsState {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is GroupsState);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'GroupsState()';
}


}

/// @nodoc
class $GroupsStateCopyWith<$Res>  {
$GroupsStateCopyWith(GroupsState _, $Res Function(GroupsState) __);
}


/// Adds pattern-matching-related methods to [GroupsState].
extension GroupsStatePatterns on GroupsState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( Initial value)?  initial,TResult Function( Loading value)?  loading,TResult Function( Loaded value)?  loaded,TResult Function( Error value)?  error,TResult Function( AddGroupLoading value)?  addGroupLoading,TResult Function( AddGroupSuccess value)?  addGroupSuccess,TResult Function( AddGroupError value)?  addGroupError,TResult Function( GetGroupLoading value)?  getGroupLoading,TResult Function( GetGroupSuccess value)?  getGroupSuccess,TResult Function( GetGroupError value)?  getGroupError,TResult Function( DeleteGroupLoading value)?  deleteGroupLoading,TResult Function( DeleteGroupSuccess value)?  deleteGroupSuccess,TResult Function( DeleteGroupError value)?  deleteGroupError,TResult Function( AddMemberLoading value)?  addMemberLoading,TResult Function( AddMemberSuccess value)?  addMemberSuccess,TResult Function( AddMemberError value)?  addMemberError,TResult Function( RemoveMemberLoading value)?  removeMemberLoading,TResult Function( RemoveMemberSuccess value)?  removeMemberSuccess,TResult Function( RemoveMemberError value)?  removeMemberError,required TResult orElse(),}){
final _that = this;
switch (_that) {
case Initial() when initial != null:
return initial(_that);case Loading() when loading != null:
return loading(_that);case Loaded() when loaded != null:
return loaded(_that);case Error() when error != null:
return error(_that);case AddGroupLoading() when addGroupLoading != null:
return addGroupLoading(_that);case AddGroupSuccess() when addGroupSuccess != null:
return addGroupSuccess(_that);case AddGroupError() when addGroupError != null:
return addGroupError(_that);case GetGroupLoading() when getGroupLoading != null:
return getGroupLoading(_that);case GetGroupSuccess() when getGroupSuccess != null:
return getGroupSuccess(_that);case GetGroupError() when getGroupError != null:
return getGroupError(_that);case DeleteGroupLoading() when deleteGroupLoading != null:
return deleteGroupLoading(_that);case DeleteGroupSuccess() when deleteGroupSuccess != null:
return deleteGroupSuccess(_that);case DeleteGroupError() when deleteGroupError != null:
return deleteGroupError(_that);case AddMemberLoading() when addMemberLoading != null:
return addMemberLoading(_that);case AddMemberSuccess() when addMemberSuccess != null:
return addMemberSuccess(_that);case AddMemberError() when addMemberError != null:
return addMemberError(_that);case RemoveMemberLoading() when removeMemberLoading != null:
return removeMemberLoading(_that);case RemoveMemberSuccess() when removeMemberSuccess != null:
return removeMemberSuccess(_that);case RemoveMemberError() when removeMemberError != null:
return removeMemberError(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( Initial value)  initial,required TResult Function( Loading value)  loading,required TResult Function( Loaded value)  loaded,required TResult Function( Error value)  error,required TResult Function( AddGroupLoading value)  addGroupLoading,required TResult Function( AddGroupSuccess value)  addGroupSuccess,required TResult Function( AddGroupError value)  addGroupError,required TResult Function( GetGroupLoading value)  getGroupLoading,required TResult Function( GetGroupSuccess value)  getGroupSuccess,required TResult Function( GetGroupError value)  getGroupError,required TResult Function( DeleteGroupLoading value)  deleteGroupLoading,required TResult Function( DeleteGroupSuccess value)  deleteGroupSuccess,required TResult Function( DeleteGroupError value)  deleteGroupError,required TResult Function( AddMemberLoading value)  addMemberLoading,required TResult Function( AddMemberSuccess value)  addMemberSuccess,required TResult Function( AddMemberError value)  addMemberError,required TResult Function( RemoveMemberLoading value)  removeMemberLoading,required TResult Function( RemoveMemberSuccess value)  removeMemberSuccess,required TResult Function( RemoveMemberError value)  removeMemberError,}){
final _that = this;
switch (_that) {
case Initial():
return initial(_that);case Loading():
return loading(_that);case Loaded():
return loaded(_that);case Error():
return error(_that);case AddGroupLoading():
return addGroupLoading(_that);case AddGroupSuccess():
return addGroupSuccess(_that);case AddGroupError():
return addGroupError(_that);case GetGroupLoading():
return getGroupLoading(_that);case GetGroupSuccess():
return getGroupSuccess(_that);case GetGroupError():
return getGroupError(_that);case DeleteGroupLoading():
return deleteGroupLoading(_that);case DeleteGroupSuccess():
return deleteGroupSuccess(_that);case DeleteGroupError():
return deleteGroupError(_that);case AddMemberLoading():
return addMemberLoading(_that);case AddMemberSuccess():
return addMemberSuccess(_that);case AddMemberError():
return addMemberError(_that);case RemoveMemberLoading():
return removeMemberLoading(_that);case RemoveMemberSuccess():
return removeMemberSuccess(_that);case RemoveMemberError():
return removeMemberError(_that);case _:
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( Initial value)?  initial,TResult? Function( Loading value)?  loading,TResult? Function( Loaded value)?  loaded,TResult? Function( Error value)?  error,TResult? Function( AddGroupLoading value)?  addGroupLoading,TResult? Function( AddGroupSuccess value)?  addGroupSuccess,TResult? Function( AddGroupError value)?  addGroupError,TResult? Function( GetGroupLoading value)?  getGroupLoading,TResult? Function( GetGroupSuccess value)?  getGroupSuccess,TResult? Function( GetGroupError value)?  getGroupError,TResult? Function( DeleteGroupLoading value)?  deleteGroupLoading,TResult? Function( DeleteGroupSuccess value)?  deleteGroupSuccess,TResult? Function( DeleteGroupError value)?  deleteGroupError,TResult? Function( AddMemberLoading value)?  addMemberLoading,TResult? Function( AddMemberSuccess value)?  addMemberSuccess,TResult? Function( AddMemberError value)?  addMemberError,TResult? Function( RemoveMemberLoading value)?  removeMemberLoading,TResult? Function( RemoveMemberSuccess value)?  removeMemberSuccess,TResult? Function( RemoveMemberError value)?  removeMemberError,}){
final _that = this;
switch (_that) {
case Initial() when initial != null:
return initial(_that);case Loading() when loading != null:
return loading(_that);case Loaded() when loaded != null:
return loaded(_that);case Error() when error != null:
return error(_that);case AddGroupLoading() when addGroupLoading != null:
return addGroupLoading(_that);case AddGroupSuccess() when addGroupSuccess != null:
return addGroupSuccess(_that);case AddGroupError() when addGroupError != null:
return addGroupError(_that);case GetGroupLoading() when getGroupLoading != null:
return getGroupLoading(_that);case GetGroupSuccess() when getGroupSuccess != null:
return getGroupSuccess(_that);case GetGroupError() when getGroupError != null:
return getGroupError(_that);case DeleteGroupLoading() when deleteGroupLoading != null:
return deleteGroupLoading(_that);case DeleteGroupSuccess() when deleteGroupSuccess != null:
return deleteGroupSuccess(_that);case DeleteGroupError() when deleteGroupError != null:
return deleteGroupError(_that);case AddMemberLoading() when addMemberLoading != null:
return addMemberLoading(_that);case AddMemberSuccess() when addMemberSuccess != null:
return addMemberSuccess(_that);case AddMemberError() when addMemberError != null:
return addMemberError(_that);case RemoveMemberLoading() when removeMemberLoading != null:
return removeMemberLoading(_that);case RemoveMemberSuccess() when removeMemberSuccess != null:
return removeMemberSuccess(_that);case RemoveMemberError() when removeMemberError != null:
return removeMemberError(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  initial,TResult Function()?  loading,TResult Function( List<GroupModel> groups)?  loaded,TResult Function( String message)?  error,TResult Function()?  addGroupLoading,TResult Function( GroupModel group)?  addGroupSuccess,TResult Function( String message)?  addGroupError,TResult Function()?  getGroupLoading,TResult Function( GroupModel group)?  getGroupSuccess,TResult Function( String message)?  getGroupError,TResult Function()?  deleteGroupLoading,TResult Function()?  deleteGroupSuccess,TResult Function( String message)?  deleteGroupError,TResult Function()?  addMemberLoading,TResult Function( GroupModel group)?  addMemberSuccess,TResult Function( String message)?  addMemberError,TResult Function()?  removeMemberLoading,TResult Function()?  removeMemberSuccess,TResult Function( String message)?  removeMemberError,required TResult orElse(),}) {final _that = this;
switch (_that) {
case Initial() when initial != null:
return initial();case Loading() when loading != null:
return loading();case Loaded() when loaded != null:
return loaded(_that.groups);case Error() when error != null:
return error(_that.message);case AddGroupLoading() when addGroupLoading != null:
return addGroupLoading();case AddGroupSuccess() when addGroupSuccess != null:
return addGroupSuccess(_that.group);case AddGroupError() when addGroupError != null:
return addGroupError(_that.message);case GetGroupLoading() when getGroupLoading != null:
return getGroupLoading();case GetGroupSuccess() when getGroupSuccess != null:
return getGroupSuccess(_that.group);case GetGroupError() when getGroupError != null:
return getGroupError(_that.message);case DeleteGroupLoading() when deleteGroupLoading != null:
return deleteGroupLoading();case DeleteGroupSuccess() when deleteGroupSuccess != null:
return deleteGroupSuccess();case DeleteGroupError() when deleteGroupError != null:
return deleteGroupError(_that.message);case AddMemberLoading() when addMemberLoading != null:
return addMemberLoading();case AddMemberSuccess() when addMemberSuccess != null:
return addMemberSuccess(_that.group);case AddMemberError() when addMemberError != null:
return addMemberError(_that.message);case RemoveMemberLoading() when removeMemberLoading != null:
return removeMemberLoading();case RemoveMemberSuccess() when removeMemberSuccess != null:
return removeMemberSuccess();case RemoveMemberError() when removeMemberError != null:
return removeMemberError(_that.message);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  initial,required TResult Function()  loading,required TResult Function( List<GroupModel> groups)  loaded,required TResult Function( String message)  error,required TResult Function()  addGroupLoading,required TResult Function( GroupModel group)  addGroupSuccess,required TResult Function( String message)  addGroupError,required TResult Function()  getGroupLoading,required TResult Function( GroupModel group)  getGroupSuccess,required TResult Function( String message)  getGroupError,required TResult Function()  deleteGroupLoading,required TResult Function()  deleteGroupSuccess,required TResult Function( String message)  deleteGroupError,required TResult Function()  addMemberLoading,required TResult Function( GroupModel group)  addMemberSuccess,required TResult Function( String message)  addMemberError,required TResult Function()  removeMemberLoading,required TResult Function()  removeMemberSuccess,required TResult Function( String message)  removeMemberError,}) {final _that = this;
switch (_that) {
case Initial():
return initial();case Loading():
return loading();case Loaded():
return loaded(_that.groups);case Error():
return error(_that.message);case AddGroupLoading():
return addGroupLoading();case AddGroupSuccess():
return addGroupSuccess(_that.group);case AddGroupError():
return addGroupError(_that.message);case GetGroupLoading():
return getGroupLoading();case GetGroupSuccess():
return getGroupSuccess(_that.group);case GetGroupError():
return getGroupError(_that.message);case DeleteGroupLoading():
return deleteGroupLoading();case DeleteGroupSuccess():
return deleteGroupSuccess();case DeleteGroupError():
return deleteGroupError(_that.message);case AddMemberLoading():
return addMemberLoading();case AddMemberSuccess():
return addMemberSuccess(_that.group);case AddMemberError():
return addMemberError(_that.message);case RemoveMemberLoading():
return removeMemberLoading();case RemoveMemberSuccess():
return removeMemberSuccess();case RemoveMemberError():
return removeMemberError(_that.message);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  initial,TResult? Function()?  loading,TResult? Function( List<GroupModel> groups)?  loaded,TResult? Function( String message)?  error,TResult? Function()?  addGroupLoading,TResult? Function( GroupModel group)?  addGroupSuccess,TResult? Function( String message)?  addGroupError,TResult? Function()?  getGroupLoading,TResult? Function( GroupModel group)?  getGroupSuccess,TResult? Function( String message)?  getGroupError,TResult? Function()?  deleteGroupLoading,TResult? Function()?  deleteGroupSuccess,TResult? Function( String message)?  deleteGroupError,TResult? Function()?  addMemberLoading,TResult? Function( GroupModel group)?  addMemberSuccess,TResult? Function( String message)?  addMemberError,TResult? Function()?  removeMemberLoading,TResult? Function()?  removeMemberSuccess,TResult? Function( String message)?  removeMemberError,}) {final _that = this;
switch (_that) {
case Initial() when initial != null:
return initial();case Loading() when loading != null:
return loading();case Loaded() when loaded != null:
return loaded(_that.groups);case Error() when error != null:
return error(_that.message);case AddGroupLoading() when addGroupLoading != null:
return addGroupLoading();case AddGroupSuccess() when addGroupSuccess != null:
return addGroupSuccess(_that.group);case AddGroupError() when addGroupError != null:
return addGroupError(_that.message);case GetGroupLoading() when getGroupLoading != null:
return getGroupLoading();case GetGroupSuccess() when getGroupSuccess != null:
return getGroupSuccess(_that.group);case GetGroupError() when getGroupError != null:
return getGroupError(_that.message);case DeleteGroupLoading() when deleteGroupLoading != null:
return deleteGroupLoading();case DeleteGroupSuccess() when deleteGroupSuccess != null:
return deleteGroupSuccess();case DeleteGroupError() when deleteGroupError != null:
return deleteGroupError(_that.message);case AddMemberLoading() when addMemberLoading != null:
return addMemberLoading();case AddMemberSuccess() when addMemberSuccess != null:
return addMemberSuccess(_that.group);case AddMemberError() when addMemberError != null:
return addMemberError(_that.message);case RemoveMemberLoading() when removeMemberLoading != null:
return removeMemberLoading();case RemoveMemberSuccess() when removeMemberSuccess != null:
return removeMemberSuccess();case RemoveMemberError() when removeMemberError != null:
return removeMemberError(_that.message);case _:
  return null;

}
}

}

/// @nodoc


class Initial implements GroupsState {
  const Initial();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Initial);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'GroupsState.initial()';
}


}




/// @nodoc


class Loading implements GroupsState {
  const Loading();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Loading);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'GroupsState.loading()';
}


}




/// @nodoc


class Loaded implements GroupsState {
  const Loaded({required final  List<GroupModel> groups}): _groups = groups;
  

 final  List<GroupModel> _groups;
 List<GroupModel> get groups {
  if (_groups is EqualUnmodifiableListView) return _groups;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_groups);
}


/// Create a copy of GroupsState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$LoadedCopyWith<Loaded> get copyWith => _$LoadedCopyWithImpl<Loaded>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Loaded&&const DeepCollectionEquality().equals(other._groups, _groups));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_groups));

@override
String toString() {
  return 'GroupsState.loaded(groups: $groups)';
}


}

/// @nodoc
abstract mixin class $LoadedCopyWith<$Res> implements $GroupsStateCopyWith<$Res> {
  factory $LoadedCopyWith(Loaded value, $Res Function(Loaded) _then) = _$LoadedCopyWithImpl;
@useResult
$Res call({
 List<GroupModel> groups
});




}
/// @nodoc
class _$LoadedCopyWithImpl<$Res>
    implements $LoadedCopyWith<$Res> {
  _$LoadedCopyWithImpl(this._self, this._then);

  final Loaded _self;
  final $Res Function(Loaded) _then;

/// Create a copy of GroupsState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? groups = null,}) {
  return _then(Loaded(
groups: null == groups ? _self._groups : groups // ignore: cast_nullable_to_non_nullable
as List<GroupModel>,
  ));
}


}

/// @nodoc


class Error implements GroupsState {
  const Error({required this.message});
  

 final  String message;

/// Create a copy of GroupsState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ErrorCopyWith<Error> get copyWith => _$ErrorCopyWithImpl<Error>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Error&&(identical(other.message, message) || other.message == message));
}


@override
int get hashCode => Object.hash(runtimeType,message);

@override
String toString() {
  return 'GroupsState.error(message: $message)';
}


}

/// @nodoc
abstract mixin class $ErrorCopyWith<$Res> implements $GroupsStateCopyWith<$Res> {
  factory $ErrorCopyWith(Error value, $Res Function(Error) _then) = _$ErrorCopyWithImpl;
@useResult
$Res call({
 String message
});




}
/// @nodoc
class _$ErrorCopyWithImpl<$Res>
    implements $ErrorCopyWith<$Res> {
  _$ErrorCopyWithImpl(this._self, this._then);

  final Error _self;
  final $Res Function(Error) _then;

/// Create a copy of GroupsState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? message = null,}) {
  return _then(Error(
message: null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class AddGroupLoading implements GroupsState {
  const AddGroupLoading();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AddGroupLoading);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'GroupsState.addGroupLoading()';
}


}




/// @nodoc


class AddGroupSuccess implements GroupsState {
  const AddGroupSuccess({required this.group});
  

 final  GroupModel group;

/// Create a copy of GroupsState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AddGroupSuccessCopyWith<AddGroupSuccess> get copyWith => _$AddGroupSuccessCopyWithImpl<AddGroupSuccess>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AddGroupSuccess&&(identical(other.group, group) || other.group == group));
}


@override
int get hashCode => Object.hash(runtimeType,group);

@override
String toString() {
  return 'GroupsState.addGroupSuccess(group: $group)';
}


}

/// @nodoc
abstract mixin class $AddGroupSuccessCopyWith<$Res> implements $GroupsStateCopyWith<$Res> {
  factory $AddGroupSuccessCopyWith(AddGroupSuccess value, $Res Function(AddGroupSuccess) _then) = _$AddGroupSuccessCopyWithImpl;
@useResult
$Res call({
 GroupModel group
});




}
/// @nodoc
class _$AddGroupSuccessCopyWithImpl<$Res>
    implements $AddGroupSuccessCopyWith<$Res> {
  _$AddGroupSuccessCopyWithImpl(this._self, this._then);

  final AddGroupSuccess _self;
  final $Res Function(AddGroupSuccess) _then;

/// Create a copy of GroupsState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? group = null,}) {
  return _then(AddGroupSuccess(
group: null == group ? _self.group : group // ignore: cast_nullable_to_non_nullable
as GroupModel,
  ));
}


}

/// @nodoc


class AddGroupError implements GroupsState {
  const AddGroupError({required this.message});
  

 final  String message;

/// Create a copy of GroupsState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AddGroupErrorCopyWith<AddGroupError> get copyWith => _$AddGroupErrorCopyWithImpl<AddGroupError>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AddGroupError&&(identical(other.message, message) || other.message == message));
}


@override
int get hashCode => Object.hash(runtimeType,message);

@override
String toString() {
  return 'GroupsState.addGroupError(message: $message)';
}


}

/// @nodoc
abstract mixin class $AddGroupErrorCopyWith<$Res> implements $GroupsStateCopyWith<$Res> {
  factory $AddGroupErrorCopyWith(AddGroupError value, $Res Function(AddGroupError) _then) = _$AddGroupErrorCopyWithImpl;
@useResult
$Res call({
 String message
});




}
/// @nodoc
class _$AddGroupErrorCopyWithImpl<$Res>
    implements $AddGroupErrorCopyWith<$Res> {
  _$AddGroupErrorCopyWithImpl(this._self, this._then);

  final AddGroupError _self;
  final $Res Function(AddGroupError) _then;

/// Create a copy of GroupsState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? message = null,}) {
  return _then(AddGroupError(
message: null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class GetGroupLoading implements GroupsState {
  const GetGroupLoading();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is GetGroupLoading);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'GroupsState.getGroupLoading()';
}


}




/// @nodoc


class GetGroupSuccess implements GroupsState {
  const GetGroupSuccess({required this.group});
  

 final  GroupModel group;

/// Create a copy of GroupsState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$GetGroupSuccessCopyWith<GetGroupSuccess> get copyWith => _$GetGroupSuccessCopyWithImpl<GetGroupSuccess>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is GetGroupSuccess&&(identical(other.group, group) || other.group == group));
}


@override
int get hashCode => Object.hash(runtimeType,group);

@override
String toString() {
  return 'GroupsState.getGroupSuccess(group: $group)';
}


}

/// @nodoc
abstract mixin class $GetGroupSuccessCopyWith<$Res> implements $GroupsStateCopyWith<$Res> {
  factory $GetGroupSuccessCopyWith(GetGroupSuccess value, $Res Function(GetGroupSuccess) _then) = _$GetGroupSuccessCopyWithImpl;
@useResult
$Res call({
 GroupModel group
});




}
/// @nodoc
class _$GetGroupSuccessCopyWithImpl<$Res>
    implements $GetGroupSuccessCopyWith<$Res> {
  _$GetGroupSuccessCopyWithImpl(this._self, this._then);

  final GetGroupSuccess _self;
  final $Res Function(GetGroupSuccess) _then;

/// Create a copy of GroupsState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? group = null,}) {
  return _then(GetGroupSuccess(
group: null == group ? _self.group : group // ignore: cast_nullable_to_non_nullable
as GroupModel,
  ));
}


}

/// @nodoc


class GetGroupError implements GroupsState {
  const GetGroupError({required this.message});
  

 final  String message;

/// Create a copy of GroupsState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$GetGroupErrorCopyWith<GetGroupError> get copyWith => _$GetGroupErrorCopyWithImpl<GetGroupError>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is GetGroupError&&(identical(other.message, message) || other.message == message));
}


@override
int get hashCode => Object.hash(runtimeType,message);

@override
String toString() {
  return 'GroupsState.getGroupError(message: $message)';
}


}

/// @nodoc
abstract mixin class $GetGroupErrorCopyWith<$Res> implements $GroupsStateCopyWith<$Res> {
  factory $GetGroupErrorCopyWith(GetGroupError value, $Res Function(GetGroupError) _then) = _$GetGroupErrorCopyWithImpl;
@useResult
$Res call({
 String message
});




}
/// @nodoc
class _$GetGroupErrorCopyWithImpl<$Res>
    implements $GetGroupErrorCopyWith<$Res> {
  _$GetGroupErrorCopyWithImpl(this._self, this._then);

  final GetGroupError _self;
  final $Res Function(GetGroupError) _then;

/// Create a copy of GroupsState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? message = null,}) {
  return _then(GetGroupError(
message: null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class DeleteGroupLoading implements GroupsState {
  const DeleteGroupLoading();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DeleteGroupLoading);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'GroupsState.deleteGroupLoading()';
}


}




/// @nodoc


class DeleteGroupSuccess implements GroupsState {
  const DeleteGroupSuccess();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DeleteGroupSuccess);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'GroupsState.deleteGroupSuccess()';
}


}




/// @nodoc


class DeleteGroupError implements GroupsState {
  const DeleteGroupError({required this.message});
  

 final  String message;

/// Create a copy of GroupsState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DeleteGroupErrorCopyWith<DeleteGroupError> get copyWith => _$DeleteGroupErrorCopyWithImpl<DeleteGroupError>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DeleteGroupError&&(identical(other.message, message) || other.message == message));
}


@override
int get hashCode => Object.hash(runtimeType,message);

@override
String toString() {
  return 'GroupsState.deleteGroupError(message: $message)';
}


}

/// @nodoc
abstract mixin class $DeleteGroupErrorCopyWith<$Res> implements $GroupsStateCopyWith<$Res> {
  factory $DeleteGroupErrorCopyWith(DeleteGroupError value, $Res Function(DeleteGroupError) _then) = _$DeleteGroupErrorCopyWithImpl;
@useResult
$Res call({
 String message
});




}
/// @nodoc
class _$DeleteGroupErrorCopyWithImpl<$Res>
    implements $DeleteGroupErrorCopyWith<$Res> {
  _$DeleteGroupErrorCopyWithImpl(this._self, this._then);

  final DeleteGroupError _self;
  final $Res Function(DeleteGroupError) _then;

/// Create a copy of GroupsState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? message = null,}) {
  return _then(DeleteGroupError(
message: null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class AddMemberLoading implements GroupsState {
  const AddMemberLoading();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AddMemberLoading);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'GroupsState.addMemberLoading()';
}


}




/// @nodoc


class AddMemberSuccess implements GroupsState {
  const AddMemberSuccess({required this.group});
  

 final  GroupModel group;

/// Create a copy of GroupsState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AddMemberSuccessCopyWith<AddMemberSuccess> get copyWith => _$AddMemberSuccessCopyWithImpl<AddMemberSuccess>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AddMemberSuccess&&(identical(other.group, group) || other.group == group));
}


@override
int get hashCode => Object.hash(runtimeType,group);

@override
String toString() {
  return 'GroupsState.addMemberSuccess(group: $group)';
}


}

/// @nodoc
abstract mixin class $AddMemberSuccessCopyWith<$Res> implements $GroupsStateCopyWith<$Res> {
  factory $AddMemberSuccessCopyWith(AddMemberSuccess value, $Res Function(AddMemberSuccess) _then) = _$AddMemberSuccessCopyWithImpl;
@useResult
$Res call({
 GroupModel group
});




}
/// @nodoc
class _$AddMemberSuccessCopyWithImpl<$Res>
    implements $AddMemberSuccessCopyWith<$Res> {
  _$AddMemberSuccessCopyWithImpl(this._self, this._then);

  final AddMemberSuccess _self;
  final $Res Function(AddMemberSuccess) _then;

/// Create a copy of GroupsState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? group = null,}) {
  return _then(AddMemberSuccess(
group: null == group ? _self.group : group // ignore: cast_nullable_to_non_nullable
as GroupModel,
  ));
}


}

/// @nodoc


class AddMemberError implements GroupsState {
  const AddMemberError({required this.message});
  

 final  String message;

/// Create a copy of GroupsState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AddMemberErrorCopyWith<AddMemberError> get copyWith => _$AddMemberErrorCopyWithImpl<AddMemberError>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AddMemberError&&(identical(other.message, message) || other.message == message));
}


@override
int get hashCode => Object.hash(runtimeType,message);

@override
String toString() {
  return 'GroupsState.addMemberError(message: $message)';
}


}

/// @nodoc
abstract mixin class $AddMemberErrorCopyWith<$Res> implements $GroupsStateCopyWith<$Res> {
  factory $AddMemberErrorCopyWith(AddMemberError value, $Res Function(AddMemberError) _then) = _$AddMemberErrorCopyWithImpl;
@useResult
$Res call({
 String message
});




}
/// @nodoc
class _$AddMemberErrorCopyWithImpl<$Res>
    implements $AddMemberErrorCopyWith<$Res> {
  _$AddMemberErrorCopyWithImpl(this._self, this._then);

  final AddMemberError _self;
  final $Res Function(AddMemberError) _then;

/// Create a copy of GroupsState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? message = null,}) {
  return _then(AddMemberError(
message: null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class RemoveMemberLoading implements GroupsState {
  const RemoveMemberLoading();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is RemoveMemberLoading);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'GroupsState.removeMemberLoading()';
}


}




/// @nodoc


class RemoveMemberSuccess implements GroupsState {
  const RemoveMemberSuccess();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is RemoveMemberSuccess);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'GroupsState.removeMemberSuccess()';
}


}




/// @nodoc


class RemoveMemberError implements GroupsState {
  const RemoveMemberError({required this.message});
  

 final  String message;

/// Create a copy of GroupsState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$RemoveMemberErrorCopyWith<RemoveMemberError> get copyWith => _$RemoveMemberErrorCopyWithImpl<RemoveMemberError>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is RemoveMemberError&&(identical(other.message, message) || other.message == message));
}


@override
int get hashCode => Object.hash(runtimeType,message);

@override
String toString() {
  return 'GroupsState.removeMemberError(message: $message)';
}


}

/// @nodoc
abstract mixin class $RemoveMemberErrorCopyWith<$Res> implements $GroupsStateCopyWith<$Res> {
  factory $RemoveMemberErrorCopyWith(RemoveMemberError value, $Res Function(RemoveMemberError) _then) = _$RemoveMemberErrorCopyWithImpl;
@useResult
$Res call({
 String message
});




}
/// @nodoc
class _$RemoveMemberErrorCopyWithImpl<$Res>
    implements $RemoveMemberErrorCopyWith<$Res> {
  _$RemoveMemberErrorCopyWithImpl(this._self, this._then);

  final RemoveMemberError _self;
  final $Res Function(RemoveMemberError) _then;

/// Create a copy of GroupsState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? message = null,}) {
  return _then(RemoveMemberError(
message: null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
