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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( GroupsInitial value)?  initial,TResult Function( GroupsLoading value)?  loading,TResult Function( GroupsLoaded value)?  loaded,TResult Function( GroupsError value)?  error,TResult Function( GroupsAddGroupLoading value)?  addGroupLoading,TResult Function( GroupsAddGroupSuccess value)?  addGroupSuccess,TResult Function( GroupsAddGroupError value)?  addGroupError,TResult Function( GroupsGetGroupLoading value)?  getGroupLoading,TResult Function( GroupsGetGroupSuccess value)?  getGroupSuccess,TResult Function( GroupsGetGroupError value)?  getGroupError,TResult Function( GroupsDeleteGroupLoading value)?  deleteGroupLoading,TResult Function( GroupsDeleteGroupSuccess value)?  deleteGroupSuccess,TResult Function( GroupsDeleteGroupError value)?  deleteGroupError,TResult Function( GroupsAddMemberLoading value)?  addMemberLoading,TResult Function( GroupsAddMemberSuccess value)?  addMemberSuccess,TResult Function( GroupsAddMemberError value)?  addMemberError,TResult Function( GroupsRemoveMemberLoading value)?  removeMemberLoading,TResult Function( GroupsRemoveMemberSuccess value)?  removeMemberSuccess,TResult Function( GroupsRemoveMemberError value)?  removeMemberError,TResult Function( GroupsStartGroupCallLoading value)?  startGroupCallLoading,TResult Function( GroupsStartGroupCallSuccess value)?  startGroupCallSuccess,TResult Function( GroupsStartGroupCallError value)?  startGroupCallError,TResult Function( GroupsEndGroupCallLoading value)?  endGroupCallLoading,TResult Function( GroupsEndGroupCallSuccess value)?  endGroupCallSuccess,TResult Function( GroupsEndGroupCallError value)?  endGroupCallError,required TResult orElse(),}){
final _that = this;
switch (_that) {
case GroupsInitial() when initial != null:
return initial(_that);case GroupsLoading() when loading != null:
return loading(_that);case GroupsLoaded() when loaded != null:
return loaded(_that);case GroupsError() when error != null:
return error(_that);case GroupsAddGroupLoading() when addGroupLoading != null:
return addGroupLoading(_that);case GroupsAddGroupSuccess() when addGroupSuccess != null:
return addGroupSuccess(_that);case GroupsAddGroupError() when addGroupError != null:
return addGroupError(_that);case GroupsGetGroupLoading() when getGroupLoading != null:
return getGroupLoading(_that);case GroupsGetGroupSuccess() when getGroupSuccess != null:
return getGroupSuccess(_that);case GroupsGetGroupError() when getGroupError != null:
return getGroupError(_that);case GroupsDeleteGroupLoading() when deleteGroupLoading != null:
return deleteGroupLoading(_that);case GroupsDeleteGroupSuccess() when deleteGroupSuccess != null:
return deleteGroupSuccess(_that);case GroupsDeleteGroupError() when deleteGroupError != null:
return deleteGroupError(_that);case GroupsAddMemberLoading() when addMemberLoading != null:
return addMemberLoading(_that);case GroupsAddMemberSuccess() when addMemberSuccess != null:
return addMemberSuccess(_that);case GroupsAddMemberError() when addMemberError != null:
return addMemberError(_that);case GroupsRemoveMemberLoading() when removeMemberLoading != null:
return removeMemberLoading(_that);case GroupsRemoveMemberSuccess() when removeMemberSuccess != null:
return removeMemberSuccess(_that);case GroupsRemoveMemberError() when removeMemberError != null:
return removeMemberError(_that);case GroupsStartGroupCallLoading() when startGroupCallLoading != null:
return startGroupCallLoading(_that);case GroupsStartGroupCallSuccess() when startGroupCallSuccess != null:
return startGroupCallSuccess(_that);case GroupsStartGroupCallError() when startGroupCallError != null:
return startGroupCallError(_that);case GroupsEndGroupCallLoading() when endGroupCallLoading != null:
return endGroupCallLoading(_that);case GroupsEndGroupCallSuccess() when endGroupCallSuccess != null:
return endGroupCallSuccess(_that);case GroupsEndGroupCallError() when endGroupCallError != null:
return endGroupCallError(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( GroupsInitial value)  initial,required TResult Function( GroupsLoading value)  loading,required TResult Function( GroupsLoaded value)  loaded,required TResult Function( GroupsError value)  error,required TResult Function( GroupsAddGroupLoading value)  addGroupLoading,required TResult Function( GroupsAddGroupSuccess value)  addGroupSuccess,required TResult Function( GroupsAddGroupError value)  addGroupError,required TResult Function( GroupsGetGroupLoading value)  getGroupLoading,required TResult Function( GroupsGetGroupSuccess value)  getGroupSuccess,required TResult Function( GroupsGetGroupError value)  getGroupError,required TResult Function( GroupsDeleteGroupLoading value)  deleteGroupLoading,required TResult Function( GroupsDeleteGroupSuccess value)  deleteGroupSuccess,required TResult Function( GroupsDeleteGroupError value)  deleteGroupError,required TResult Function( GroupsAddMemberLoading value)  addMemberLoading,required TResult Function( GroupsAddMemberSuccess value)  addMemberSuccess,required TResult Function( GroupsAddMemberError value)  addMemberError,required TResult Function( GroupsRemoveMemberLoading value)  removeMemberLoading,required TResult Function( GroupsRemoveMemberSuccess value)  removeMemberSuccess,required TResult Function( GroupsRemoveMemberError value)  removeMemberError,required TResult Function( GroupsStartGroupCallLoading value)  startGroupCallLoading,required TResult Function( GroupsStartGroupCallSuccess value)  startGroupCallSuccess,required TResult Function( GroupsStartGroupCallError value)  startGroupCallError,required TResult Function( GroupsEndGroupCallLoading value)  endGroupCallLoading,required TResult Function( GroupsEndGroupCallSuccess value)  endGroupCallSuccess,required TResult Function( GroupsEndGroupCallError value)  endGroupCallError,}){
final _that = this;
switch (_that) {
case GroupsInitial():
return initial(_that);case GroupsLoading():
return loading(_that);case GroupsLoaded():
return loaded(_that);case GroupsError():
return error(_that);case GroupsAddGroupLoading():
return addGroupLoading(_that);case GroupsAddGroupSuccess():
return addGroupSuccess(_that);case GroupsAddGroupError():
return addGroupError(_that);case GroupsGetGroupLoading():
return getGroupLoading(_that);case GroupsGetGroupSuccess():
return getGroupSuccess(_that);case GroupsGetGroupError():
return getGroupError(_that);case GroupsDeleteGroupLoading():
return deleteGroupLoading(_that);case GroupsDeleteGroupSuccess():
return deleteGroupSuccess(_that);case GroupsDeleteGroupError():
return deleteGroupError(_that);case GroupsAddMemberLoading():
return addMemberLoading(_that);case GroupsAddMemberSuccess():
return addMemberSuccess(_that);case GroupsAddMemberError():
return addMemberError(_that);case GroupsRemoveMemberLoading():
return removeMemberLoading(_that);case GroupsRemoveMemberSuccess():
return removeMemberSuccess(_that);case GroupsRemoveMemberError():
return removeMemberError(_that);case GroupsStartGroupCallLoading():
return startGroupCallLoading(_that);case GroupsStartGroupCallSuccess():
return startGroupCallSuccess(_that);case GroupsStartGroupCallError():
return startGroupCallError(_that);case GroupsEndGroupCallLoading():
return endGroupCallLoading(_that);case GroupsEndGroupCallSuccess():
return endGroupCallSuccess(_that);case GroupsEndGroupCallError():
return endGroupCallError(_that);case _:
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( GroupsInitial value)?  initial,TResult? Function( GroupsLoading value)?  loading,TResult? Function( GroupsLoaded value)?  loaded,TResult? Function( GroupsError value)?  error,TResult? Function( GroupsAddGroupLoading value)?  addGroupLoading,TResult? Function( GroupsAddGroupSuccess value)?  addGroupSuccess,TResult? Function( GroupsAddGroupError value)?  addGroupError,TResult? Function( GroupsGetGroupLoading value)?  getGroupLoading,TResult? Function( GroupsGetGroupSuccess value)?  getGroupSuccess,TResult? Function( GroupsGetGroupError value)?  getGroupError,TResult? Function( GroupsDeleteGroupLoading value)?  deleteGroupLoading,TResult? Function( GroupsDeleteGroupSuccess value)?  deleteGroupSuccess,TResult? Function( GroupsDeleteGroupError value)?  deleteGroupError,TResult? Function( GroupsAddMemberLoading value)?  addMemberLoading,TResult? Function( GroupsAddMemberSuccess value)?  addMemberSuccess,TResult? Function( GroupsAddMemberError value)?  addMemberError,TResult? Function( GroupsRemoveMemberLoading value)?  removeMemberLoading,TResult? Function( GroupsRemoveMemberSuccess value)?  removeMemberSuccess,TResult? Function( GroupsRemoveMemberError value)?  removeMemberError,TResult? Function( GroupsStartGroupCallLoading value)?  startGroupCallLoading,TResult? Function( GroupsStartGroupCallSuccess value)?  startGroupCallSuccess,TResult? Function( GroupsStartGroupCallError value)?  startGroupCallError,TResult? Function( GroupsEndGroupCallLoading value)?  endGroupCallLoading,TResult? Function( GroupsEndGroupCallSuccess value)?  endGroupCallSuccess,TResult? Function( GroupsEndGroupCallError value)?  endGroupCallError,}){
final _that = this;
switch (_that) {
case GroupsInitial() when initial != null:
return initial(_that);case GroupsLoading() when loading != null:
return loading(_that);case GroupsLoaded() when loaded != null:
return loaded(_that);case GroupsError() when error != null:
return error(_that);case GroupsAddGroupLoading() when addGroupLoading != null:
return addGroupLoading(_that);case GroupsAddGroupSuccess() when addGroupSuccess != null:
return addGroupSuccess(_that);case GroupsAddGroupError() when addGroupError != null:
return addGroupError(_that);case GroupsGetGroupLoading() when getGroupLoading != null:
return getGroupLoading(_that);case GroupsGetGroupSuccess() when getGroupSuccess != null:
return getGroupSuccess(_that);case GroupsGetGroupError() when getGroupError != null:
return getGroupError(_that);case GroupsDeleteGroupLoading() when deleteGroupLoading != null:
return deleteGroupLoading(_that);case GroupsDeleteGroupSuccess() when deleteGroupSuccess != null:
return deleteGroupSuccess(_that);case GroupsDeleteGroupError() when deleteGroupError != null:
return deleteGroupError(_that);case GroupsAddMemberLoading() when addMemberLoading != null:
return addMemberLoading(_that);case GroupsAddMemberSuccess() when addMemberSuccess != null:
return addMemberSuccess(_that);case GroupsAddMemberError() when addMemberError != null:
return addMemberError(_that);case GroupsRemoveMemberLoading() when removeMemberLoading != null:
return removeMemberLoading(_that);case GroupsRemoveMemberSuccess() when removeMemberSuccess != null:
return removeMemberSuccess(_that);case GroupsRemoveMemberError() when removeMemberError != null:
return removeMemberError(_that);case GroupsStartGroupCallLoading() when startGroupCallLoading != null:
return startGroupCallLoading(_that);case GroupsStartGroupCallSuccess() when startGroupCallSuccess != null:
return startGroupCallSuccess(_that);case GroupsStartGroupCallError() when startGroupCallError != null:
return startGroupCallError(_that);case GroupsEndGroupCallLoading() when endGroupCallLoading != null:
return endGroupCallLoading(_that);case GroupsEndGroupCallSuccess() when endGroupCallSuccess != null:
return endGroupCallSuccess(_that);case GroupsEndGroupCallError() when endGroupCallError != null:
return endGroupCallError(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  initial,TResult Function()?  loading,TResult Function( List<GroupModel> groups,  int? currentUserId)?  loaded,TResult Function( String message)?  error,TResult Function()?  addGroupLoading,TResult Function( GroupModel group)?  addGroupSuccess,TResult Function( String message)?  addGroupError,TResult Function()?  getGroupLoading,TResult Function( GroupModel group)?  getGroupSuccess,TResult Function( String message)?  getGroupError,TResult Function()?  deleteGroupLoading,TResult Function()?  deleteGroupSuccess,TResult Function( String message)?  deleteGroupError,TResult Function()?  addMemberLoading,TResult Function( GroupMemberModel member)?  addMemberSuccess,TResult Function( String message)?  addMemberError,TResult Function()?  removeMemberLoading,TResult Function()?  removeMemberSuccess,TResult Function( String message)?  removeMemberError,TResult Function()?  startGroupCallLoading,TResult Function( StartGroupCallResponseModel response)?  startGroupCallSuccess,TResult Function( String message)?  startGroupCallError,TResult Function()?  endGroupCallLoading,TResult Function()?  endGroupCallSuccess,TResult Function( String message)?  endGroupCallError,required TResult orElse(),}) {final _that = this;
switch (_that) {
case GroupsInitial() when initial != null:
return initial();case GroupsLoading() when loading != null:
return loading();case GroupsLoaded() when loaded != null:
return loaded(_that.groups,_that.currentUserId);case GroupsError() when error != null:
return error(_that.message);case GroupsAddGroupLoading() when addGroupLoading != null:
return addGroupLoading();case GroupsAddGroupSuccess() when addGroupSuccess != null:
return addGroupSuccess(_that.group);case GroupsAddGroupError() when addGroupError != null:
return addGroupError(_that.message);case GroupsGetGroupLoading() when getGroupLoading != null:
return getGroupLoading();case GroupsGetGroupSuccess() when getGroupSuccess != null:
return getGroupSuccess(_that.group);case GroupsGetGroupError() when getGroupError != null:
return getGroupError(_that.message);case GroupsDeleteGroupLoading() when deleteGroupLoading != null:
return deleteGroupLoading();case GroupsDeleteGroupSuccess() when deleteGroupSuccess != null:
return deleteGroupSuccess();case GroupsDeleteGroupError() when deleteGroupError != null:
return deleteGroupError(_that.message);case GroupsAddMemberLoading() when addMemberLoading != null:
return addMemberLoading();case GroupsAddMemberSuccess() when addMemberSuccess != null:
return addMemberSuccess(_that.member);case GroupsAddMemberError() when addMemberError != null:
return addMemberError(_that.message);case GroupsRemoveMemberLoading() when removeMemberLoading != null:
return removeMemberLoading();case GroupsRemoveMemberSuccess() when removeMemberSuccess != null:
return removeMemberSuccess();case GroupsRemoveMemberError() when removeMemberError != null:
return removeMemberError(_that.message);case GroupsStartGroupCallLoading() when startGroupCallLoading != null:
return startGroupCallLoading();case GroupsStartGroupCallSuccess() when startGroupCallSuccess != null:
return startGroupCallSuccess(_that.response);case GroupsStartGroupCallError() when startGroupCallError != null:
return startGroupCallError(_that.message);case GroupsEndGroupCallLoading() when endGroupCallLoading != null:
return endGroupCallLoading();case GroupsEndGroupCallSuccess() when endGroupCallSuccess != null:
return endGroupCallSuccess();case GroupsEndGroupCallError() when endGroupCallError != null:
return endGroupCallError(_that.message);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  initial,required TResult Function()  loading,required TResult Function( List<GroupModel> groups,  int? currentUserId)  loaded,required TResult Function( String message)  error,required TResult Function()  addGroupLoading,required TResult Function( GroupModel group)  addGroupSuccess,required TResult Function( String message)  addGroupError,required TResult Function()  getGroupLoading,required TResult Function( GroupModel group)  getGroupSuccess,required TResult Function( String message)  getGroupError,required TResult Function()  deleteGroupLoading,required TResult Function()  deleteGroupSuccess,required TResult Function( String message)  deleteGroupError,required TResult Function()  addMemberLoading,required TResult Function( GroupMemberModel member)  addMemberSuccess,required TResult Function( String message)  addMemberError,required TResult Function()  removeMemberLoading,required TResult Function()  removeMemberSuccess,required TResult Function( String message)  removeMemberError,required TResult Function()  startGroupCallLoading,required TResult Function( StartGroupCallResponseModel response)  startGroupCallSuccess,required TResult Function( String message)  startGroupCallError,required TResult Function()  endGroupCallLoading,required TResult Function()  endGroupCallSuccess,required TResult Function( String message)  endGroupCallError,}) {final _that = this;
switch (_that) {
case GroupsInitial():
return initial();case GroupsLoading():
return loading();case GroupsLoaded():
return loaded(_that.groups,_that.currentUserId);case GroupsError():
return error(_that.message);case GroupsAddGroupLoading():
return addGroupLoading();case GroupsAddGroupSuccess():
return addGroupSuccess(_that.group);case GroupsAddGroupError():
return addGroupError(_that.message);case GroupsGetGroupLoading():
return getGroupLoading();case GroupsGetGroupSuccess():
return getGroupSuccess(_that.group);case GroupsGetGroupError():
return getGroupError(_that.message);case GroupsDeleteGroupLoading():
return deleteGroupLoading();case GroupsDeleteGroupSuccess():
return deleteGroupSuccess();case GroupsDeleteGroupError():
return deleteGroupError(_that.message);case GroupsAddMemberLoading():
return addMemberLoading();case GroupsAddMemberSuccess():
return addMemberSuccess(_that.member);case GroupsAddMemberError():
return addMemberError(_that.message);case GroupsRemoveMemberLoading():
return removeMemberLoading();case GroupsRemoveMemberSuccess():
return removeMemberSuccess();case GroupsRemoveMemberError():
return removeMemberError(_that.message);case GroupsStartGroupCallLoading():
return startGroupCallLoading();case GroupsStartGroupCallSuccess():
return startGroupCallSuccess(_that.response);case GroupsStartGroupCallError():
return startGroupCallError(_that.message);case GroupsEndGroupCallLoading():
return endGroupCallLoading();case GroupsEndGroupCallSuccess():
return endGroupCallSuccess();case GroupsEndGroupCallError():
return endGroupCallError(_that.message);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  initial,TResult? Function()?  loading,TResult? Function( List<GroupModel> groups,  int? currentUserId)?  loaded,TResult? Function( String message)?  error,TResult? Function()?  addGroupLoading,TResult? Function( GroupModel group)?  addGroupSuccess,TResult? Function( String message)?  addGroupError,TResult? Function()?  getGroupLoading,TResult? Function( GroupModel group)?  getGroupSuccess,TResult? Function( String message)?  getGroupError,TResult? Function()?  deleteGroupLoading,TResult? Function()?  deleteGroupSuccess,TResult? Function( String message)?  deleteGroupError,TResult? Function()?  addMemberLoading,TResult? Function( GroupMemberModel member)?  addMemberSuccess,TResult? Function( String message)?  addMemberError,TResult? Function()?  removeMemberLoading,TResult? Function()?  removeMemberSuccess,TResult? Function( String message)?  removeMemberError,TResult? Function()?  startGroupCallLoading,TResult? Function( StartGroupCallResponseModel response)?  startGroupCallSuccess,TResult? Function( String message)?  startGroupCallError,TResult? Function()?  endGroupCallLoading,TResult? Function()?  endGroupCallSuccess,TResult? Function( String message)?  endGroupCallError,}) {final _that = this;
switch (_that) {
case GroupsInitial() when initial != null:
return initial();case GroupsLoading() when loading != null:
return loading();case GroupsLoaded() when loaded != null:
return loaded(_that.groups,_that.currentUserId);case GroupsError() when error != null:
return error(_that.message);case GroupsAddGroupLoading() when addGroupLoading != null:
return addGroupLoading();case GroupsAddGroupSuccess() when addGroupSuccess != null:
return addGroupSuccess(_that.group);case GroupsAddGroupError() when addGroupError != null:
return addGroupError(_that.message);case GroupsGetGroupLoading() when getGroupLoading != null:
return getGroupLoading();case GroupsGetGroupSuccess() when getGroupSuccess != null:
return getGroupSuccess(_that.group);case GroupsGetGroupError() when getGroupError != null:
return getGroupError(_that.message);case GroupsDeleteGroupLoading() when deleteGroupLoading != null:
return deleteGroupLoading();case GroupsDeleteGroupSuccess() when deleteGroupSuccess != null:
return deleteGroupSuccess();case GroupsDeleteGroupError() when deleteGroupError != null:
return deleteGroupError(_that.message);case GroupsAddMemberLoading() when addMemberLoading != null:
return addMemberLoading();case GroupsAddMemberSuccess() when addMemberSuccess != null:
return addMemberSuccess(_that.member);case GroupsAddMemberError() when addMemberError != null:
return addMemberError(_that.message);case GroupsRemoveMemberLoading() when removeMemberLoading != null:
return removeMemberLoading();case GroupsRemoveMemberSuccess() when removeMemberSuccess != null:
return removeMemberSuccess();case GroupsRemoveMemberError() when removeMemberError != null:
return removeMemberError(_that.message);case GroupsStartGroupCallLoading() when startGroupCallLoading != null:
return startGroupCallLoading();case GroupsStartGroupCallSuccess() when startGroupCallSuccess != null:
return startGroupCallSuccess(_that.response);case GroupsStartGroupCallError() when startGroupCallError != null:
return startGroupCallError(_that.message);case GroupsEndGroupCallLoading() when endGroupCallLoading != null:
return endGroupCallLoading();case GroupsEndGroupCallSuccess() when endGroupCallSuccess != null:
return endGroupCallSuccess();case GroupsEndGroupCallError() when endGroupCallError != null:
return endGroupCallError(_that.message);case _:
  return null;

}
}

}

/// @nodoc


class GroupsInitial implements GroupsState {
  const GroupsInitial();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is GroupsInitial);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'GroupsState.initial()';
}


}




/// @nodoc


class GroupsLoading implements GroupsState {
  const GroupsLoading();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is GroupsLoading);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'GroupsState.loading()';
}


}




/// @nodoc


class GroupsLoaded implements GroupsState {
  const GroupsLoaded({required final  List<GroupModel> groups, this.currentUserId}): _groups = groups;
  

 final  List<GroupModel> _groups;
 List<GroupModel> get groups {
  if (_groups is EqualUnmodifiableListView) return _groups;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_groups);
}

 final  int? currentUserId;

/// Create a copy of GroupsState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$GroupsLoadedCopyWith<GroupsLoaded> get copyWith => _$GroupsLoadedCopyWithImpl<GroupsLoaded>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is GroupsLoaded&&const DeepCollectionEquality().equals(other._groups, _groups)&&(identical(other.currentUserId, currentUserId) || other.currentUserId == currentUserId));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_groups),currentUserId);

@override
String toString() {
  return 'GroupsState.loaded(groups: $groups, currentUserId: $currentUserId)';
}


}

/// @nodoc
abstract mixin class $GroupsLoadedCopyWith<$Res> implements $GroupsStateCopyWith<$Res> {
  factory $GroupsLoadedCopyWith(GroupsLoaded value, $Res Function(GroupsLoaded) _then) = _$GroupsLoadedCopyWithImpl;
@useResult
$Res call({
 List<GroupModel> groups, int? currentUserId
});




}
/// @nodoc
class _$GroupsLoadedCopyWithImpl<$Res>
    implements $GroupsLoadedCopyWith<$Res> {
  _$GroupsLoadedCopyWithImpl(this._self, this._then);

  final GroupsLoaded _self;
  final $Res Function(GroupsLoaded) _then;

/// Create a copy of GroupsState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? groups = null,Object? currentUserId = freezed,}) {
  return _then(GroupsLoaded(
groups: null == groups ? _self._groups : groups // ignore: cast_nullable_to_non_nullable
as List<GroupModel>,currentUserId: freezed == currentUserId ? _self.currentUserId : currentUserId // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}


}

/// @nodoc


class GroupsError implements GroupsState {
  const GroupsError({required this.message});
  

 final  String message;

/// Create a copy of GroupsState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$GroupsErrorCopyWith<GroupsError> get copyWith => _$GroupsErrorCopyWithImpl<GroupsError>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is GroupsError&&(identical(other.message, message) || other.message == message));
}


@override
int get hashCode => Object.hash(runtimeType,message);

@override
String toString() {
  return 'GroupsState.error(message: $message)';
}


}

/// @nodoc
abstract mixin class $GroupsErrorCopyWith<$Res> implements $GroupsStateCopyWith<$Res> {
  factory $GroupsErrorCopyWith(GroupsError value, $Res Function(GroupsError) _then) = _$GroupsErrorCopyWithImpl;
@useResult
$Res call({
 String message
});




}
/// @nodoc
class _$GroupsErrorCopyWithImpl<$Res>
    implements $GroupsErrorCopyWith<$Res> {
  _$GroupsErrorCopyWithImpl(this._self, this._then);

  final GroupsError _self;
  final $Res Function(GroupsError) _then;

/// Create a copy of GroupsState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? message = null,}) {
  return _then(GroupsError(
message: null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class GroupsAddGroupLoading implements GroupsState {
  const GroupsAddGroupLoading();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is GroupsAddGroupLoading);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'GroupsState.addGroupLoading()';
}


}




/// @nodoc


class GroupsAddGroupSuccess implements GroupsState {
  const GroupsAddGroupSuccess({required this.group});
  

 final  GroupModel group;

/// Create a copy of GroupsState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$GroupsAddGroupSuccessCopyWith<GroupsAddGroupSuccess> get copyWith => _$GroupsAddGroupSuccessCopyWithImpl<GroupsAddGroupSuccess>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is GroupsAddGroupSuccess&&(identical(other.group, group) || other.group == group));
}


@override
int get hashCode => Object.hash(runtimeType,group);

@override
String toString() {
  return 'GroupsState.addGroupSuccess(group: $group)';
}


}

/// @nodoc
abstract mixin class $GroupsAddGroupSuccessCopyWith<$Res> implements $GroupsStateCopyWith<$Res> {
  factory $GroupsAddGroupSuccessCopyWith(GroupsAddGroupSuccess value, $Res Function(GroupsAddGroupSuccess) _then) = _$GroupsAddGroupSuccessCopyWithImpl;
@useResult
$Res call({
 GroupModel group
});




}
/// @nodoc
class _$GroupsAddGroupSuccessCopyWithImpl<$Res>
    implements $GroupsAddGroupSuccessCopyWith<$Res> {
  _$GroupsAddGroupSuccessCopyWithImpl(this._self, this._then);

  final GroupsAddGroupSuccess _self;
  final $Res Function(GroupsAddGroupSuccess) _then;

/// Create a copy of GroupsState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? group = null,}) {
  return _then(GroupsAddGroupSuccess(
group: null == group ? _self.group : group // ignore: cast_nullable_to_non_nullable
as GroupModel,
  ));
}


}

/// @nodoc


class GroupsAddGroupError implements GroupsState {
  const GroupsAddGroupError({required this.message});
  

 final  String message;

/// Create a copy of GroupsState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$GroupsAddGroupErrorCopyWith<GroupsAddGroupError> get copyWith => _$GroupsAddGroupErrorCopyWithImpl<GroupsAddGroupError>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is GroupsAddGroupError&&(identical(other.message, message) || other.message == message));
}


@override
int get hashCode => Object.hash(runtimeType,message);

@override
String toString() {
  return 'GroupsState.addGroupError(message: $message)';
}


}

/// @nodoc
abstract mixin class $GroupsAddGroupErrorCopyWith<$Res> implements $GroupsStateCopyWith<$Res> {
  factory $GroupsAddGroupErrorCopyWith(GroupsAddGroupError value, $Res Function(GroupsAddGroupError) _then) = _$GroupsAddGroupErrorCopyWithImpl;
@useResult
$Res call({
 String message
});




}
/// @nodoc
class _$GroupsAddGroupErrorCopyWithImpl<$Res>
    implements $GroupsAddGroupErrorCopyWith<$Res> {
  _$GroupsAddGroupErrorCopyWithImpl(this._self, this._then);

  final GroupsAddGroupError _self;
  final $Res Function(GroupsAddGroupError) _then;

/// Create a copy of GroupsState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? message = null,}) {
  return _then(GroupsAddGroupError(
message: null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class GroupsGetGroupLoading implements GroupsState {
  const GroupsGetGroupLoading();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is GroupsGetGroupLoading);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'GroupsState.getGroupLoading()';
}


}




/// @nodoc


class GroupsGetGroupSuccess implements GroupsState {
  const GroupsGetGroupSuccess({required this.group});
  

 final  GroupModel group;

/// Create a copy of GroupsState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$GroupsGetGroupSuccessCopyWith<GroupsGetGroupSuccess> get copyWith => _$GroupsGetGroupSuccessCopyWithImpl<GroupsGetGroupSuccess>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is GroupsGetGroupSuccess&&(identical(other.group, group) || other.group == group));
}


@override
int get hashCode => Object.hash(runtimeType,group);

@override
String toString() {
  return 'GroupsState.getGroupSuccess(group: $group)';
}


}

/// @nodoc
abstract mixin class $GroupsGetGroupSuccessCopyWith<$Res> implements $GroupsStateCopyWith<$Res> {
  factory $GroupsGetGroupSuccessCopyWith(GroupsGetGroupSuccess value, $Res Function(GroupsGetGroupSuccess) _then) = _$GroupsGetGroupSuccessCopyWithImpl;
@useResult
$Res call({
 GroupModel group
});




}
/// @nodoc
class _$GroupsGetGroupSuccessCopyWithImpl<$Res>
    implements $GroupsGetGroupSuccessCopyWith<$Res> {
  _$GroupsGetGroupSuccessCopyWithImpl(this._self, this._then);

  final GroupsGetGroupSuccess _self;
  final $Res Function(GroupsGetGroupSuccess) _then;

/// Create a copy of GroupsState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? group = null,}) {
  return _then(GroupsGetGroupSuccess(
group: null == group ? _self.group : group // ignore: cast_nullable_to_non_nullable
as GroupModel,
  ));
}


}

/// @nodoc


class GroupsGetGroupError implements GroupsState {
  const GroupsGetGroupError({required this.message});
  

 final  String message;

/// Create a copy of GroupsState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$GroupsGetGroupErrorCopyWith<GroupsGetGroupError> get copyWith => _$GroupsGetGroupErrorCopyWithImpl<GroupsGetGroupError>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is GroupsGetGroupError&&(identical(other.message, message) || other.message == message));
}


@override
int get hashCode => Object.hash(runtimeType,message);

@override
String toString() {
  return 'GroupsState.getGroupError(message: $message)';
}


}

/// @nodoc
abstract mixin class $GroupsGetGroupErrorCopyWith<$Res> implements $GroupsStateCopyWith<$Res> {
  factory $GroupsGetGroupErrorCopyWith(GroupsGetGroupError value, $Res Function(GroupsGetGroupError) _then) = _$GroupsGetGroupErrorCopyWithImpl;
@useResult
$Res call({
 String message
});




}
/// @nodoc
class _$GroupsGetGroupErrorCopyWithImpl<$Res>
    implements $GroupsGetGroupErrorCopyWith<$Res> {
  _$GroupsGetGroupErrorCopyWithImpl(this._self, this._then);

  final GroupsGetGroupError _self;
  final $Res Function(GroupsGetGroupError) _then;

/// Create a copy of GroupsState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? message = null,}) {
  return _then(GroupsGetGroupError(
message: null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class GroupsDeleteGroupLoading implements GroupsState {
  const GroupsDeleteGroupLoading();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is GroupsDeleteGroupLoading);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'GroupsState.deleteGroupLoading()';
}


}




/// @nodoc


class GroupsDeleteGroupSuccess implements GroupsState {
  const GroupsDeleteGroupSuccess();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is GroupsDeleteGroupSuccess);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'GroupsState.deleteGroupSuccess()';
}


}




/// @nodoc


class GroupsDeleteGroupError implements GroupsState {
  const GroupsDeleteGroupError({required this.message});
  

 final  String message;

/// Create a copy of GroupsState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$GroupsDeleteGroupErrorCopyWith<GroupsDeleteGroupError> get copyWith => _$GroupsDeleteGroupErrorCopyWithImpl<GroupsDeleteGroupError>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is GroupsDeleteGroupError&&(identical(other.message, message) || other.message == message));
}


@override
int get hashCode => Object.hash(runtimeType,message);

@override
String toString() {
  return 'GroupsState.deleteGroupError(message: $message)';
}


}

/// @nodoc
abstract mixin class $GroupsDeleteGroupErrorCopyWith<$Res> implements $GroupsStateCopyWith<$Res> {
  factory $GroupsDeleteGroupErrorCopyWith(GroupsDeleteGroupError value, $Res Function(GroupsDeleteGroupError) _then) = _$GroupsDeleteGroupErrorCopyWithImpl;
@useResult
$Res call({
 String message
});




}
/// @nodoc
class _$GroupsDeleteGroupErrorCopyWithImpl<$Res>
    implements $GroupsDeleteGroupErrorCopyWith<$Res> {
  _$GroupsDeleteGroupErrorCopyWithImpl(this._self, this._then);

  final GroupsDeleteGroupError _self;
  final $Res Function(GroupsDeleteGroupError) _then;

/// Create a copy of GroupsState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? message = null,}) {
  return _then(GroupsDeleteGroupError(
message: null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class GroupsAddMemberLoading implements GroupsState {
  const GroupsAddMemberLoading();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is GroupsAddMemberLoading);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'GroupsState.addMemberLoading()';
}


}




/// @nodoc


class GroupsAddMemberSuccess implements GroupsState {
  const GroupsAddMemberSuccess({required this.member});
  

 final  GroupMemberModel member;

/// Create a copy of GroupsState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$GroupsAddMemberSuccessCopyWith<GroupsAddMemberSuccess> get copyWith => _$GroupsAddMemberSuccessCopyWithImpl<GroupsAddMemberSuccess>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is GroupsAddMemberSuccess&&(identical(other.member, member) || other.member == member));
}


@override
int get hashCode => Object.hash(runtimeType,member);

@override
String toString() {
  return 'GroupsState.addMemberSuccess(member: $member)';
}


}

/// @nodoc
abstract mixin class $GroupsAddMemberSuccessCopyWith<$Res> implements $GroupsStateCopyWith<$Res> {
  factory $GroupsAddMemberSuccessCopyWith(GroupsAddMemberSuccess value, $Res Function(GroupsAddMemberSuccess) _then) = _$GroupsAddMemberSuccessCopyWithImpl;
@useResult
$Res call({
 GroupMemberModel member
});




}
/// @nodoc
class _$GroupsAddMemberSuccessCopyWithImpl<$Res>
    implements $GroupsAddMemberSuccessCopyWith<$Res> {
  _$GroupsAddMemberSuccessCopyWithImpl(this._self, this._then);

  final GroupsAddMemberSuccess _self;
  final $Res Function(GroupsAddMemberSuccess) _then;

/// Create a copy of GroupsState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? member = null,}) {
  return _then(GroupsAddMemberSuccess(
member: null == member ? _self.member : member // ignore: cast_nullable_to_non_nullable
as GroupMemberModel,
  ));
}


}

/// @nodoc


class GroupsAddMemberError implements GroupsState {
  const GroupsAddMemberError({required this.message});
  

 final  String message;

/// Create a copy of GroupsState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$GroupsAddMemberErrorCopyWith<GroupsAddMemberError> get copyWith => _$GroupsAddMemberErrorCopyWithImpl<GroupsAddMemberError>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is GroupsAddMemberError&&(identical(other.message, message) || other.message == message));
}


@override
int get hashCode => Object.hash(runtimeType,message);

@override
String toString() {
  return 'GroupsState.addMemberError(message: $message)';
}


}

/// @nodoc
abstract mixin class $GroupsAddMemberErrorCopyWith<$Res> implements $GroupsStateCopyWith<$Res> {
  factory $GroupsAddMemberErrorCopyWith(GroupsAddMemberError value, $Res Function(GroupsAddMemberError) _then) = _$GroupsAddMemberErrorCopyWithImpl;
@useResult
$Res call({
 String message
});




}
/// @nodoc
class _$GroupsAddMemberErrorCopyWithImpl<$Res>
    implements $GroupsAddMemberErrorCopyWith<$Res> {
  _$GroupsAddMemberErrorCopyWithImpl(this._self, this._then);

  final GroupsAddMemberError _self;
  final $Res Function(GroupsAddMemberError) _then;

/// Create a copy of GroupsState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? message = null,}) {
  return _then(GroupsAddMemberError(
message: null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class GroupsRemoveMemberLoading implements GroupsState {
  const GroupsRemoveMemberLoading();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is GroupsRemoveMemberLoading);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'GroupsState.removeMemberLoading()';
}


}




/// @nodoc


class GroupsRemoveMemberSuccess implements GroupsState {
  const GroupsRemoveMemberSuccess();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is GroupsRemoveMemberSuccess);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'GroupsState.removeMemberSuccess()';
}


}




/// @nodoc


class GroupsRemoveMemberError implements GroupsState {
  const GroupsRemoveMemberError({required this.message});
  

 final  String message;

/// Create a copy of GroupsState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$GroupsRemoveMemberErrorCopyWith<GroupsRemoveMemberError> get copyWith => _$GroupsRemoveMemberErrorCopyWithImpl<GroupsRemoveMemberError>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is GroupsRemoveMemberError&&(identical(other.message, message) || other.message == message));
}


@override
int get hashCode => Object.hash(runtimeType,message);

@override
String toString() {
  return 'GroupsState.removeMemberError(message: $message)';
}


}

/// @nodoc
abstract mixin class $GroupsRemoveMemberErrorCopyWith<$Res> implements $GroupsStateCopyWith<$Res> {
  factory $GroupsRemoveMemberErrorCopyWith(GroupsRemoveMemberError value, $Res Function(GroupsRemoveMemberError) _then) = _$GroupsRemoveMemberErrorCopyWithImpl;
@useResult
$Res call({
 String message
});




}
/// @nodoc
class _$GroupsRemoveMemberErrorCopyWithImpl<$Res>
    implements $GroupsRemoveMemberErrorCopyWith<$Res> {
  _$GroupsRemoveMemberErrorCopyWithImpl(this._self, this._then);

  final GroupsRemoveMemberError _self;
  final $Res Function(GroupsRemoveMemberError) _then;

/// Create a copy of GroupsState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? message = null,}) {
  return _then(GroupsRemoveMemberError(
message: null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class GroupsStartGroupCallLoading implements GroupsState {
  const GroupsStartGroupCallLoading();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is GroupsStartGroupCallLoading);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'GroupsState.startGroupCallLoading()';
}


}




/// @nodoc


class GroupsStartGroupCallSuccess implements GroupsState {
  const GroupsStartGroupCallSuccess({required this.response});
  

 final  StartGroupCallResponseModel response;

/// Create a copy of GroupsState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$GroupsStartGroupCallSuccessCopyWith<GroupsStartGroupCallSuccess> get copyWith => _$GroupsStartGroupCallSuccessCopyWithImpl<GroupsStartGroupCallSuccess>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is GroupsStartGroupCallSuccess&&(identical(other.response, response) || other.response == response));
}


@override
int get hashCode => Object.hash(runtimeType,response);

@override
String toString() {
  return 'GroupsState.startGroupCallSuccess(response: $response)';
}


}

/// @nodoc
abstract mixin class $GroupsStartGroupCallSuccessCopyWith<$Res> implements $GroupsStateCopyWith<$Res> {
  factory $GroupsStartGroupCallSuccessCopyWith(GroupsStartGroupCallSuccess value, $Res Function(GroupsStartGroupCallSuccess) _then) = _$GroupsStartGroupCallSuccessCopyWithImpl;
@useResult
$Res call({
 StartGroupCallResponseModel response
});




}
/// @nodoc
class _$GroupsStartGroupCallSuccessCopyWithImpl<$Res>
    implements $GroupsStartGroupCallSuccessCopyWith<$Res> {
  _$GroupsStartGroupCallSuccessCopyWithImpl(this._self, this._then);

  final GroupsStartGroupCallSuccess _self;
  final $Res Function(GroupsStartGroupCallSuccess) _then;

/// Create a copy of GroupsState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? response = null,}) {
  return _then(GroupsStartGroupCallSuccess(
response: null == response ? _self.response : response // ignore: cast_nullable_to_non_nullable
as StartGroupCallResponseModel,
  ));
}


}

/// @nodoc


class GroupsStartGroupCallError implements GroupsState {
  const GroupsStartGroupCallError({required this.message});
  

 final  String message;

/// Create a copy of GroupsState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$GroupsStartGroupCallErrorCopyWith<GroupsStartGroupCallError> get copyWith => _$GroupsStartGroupCallErrorCopyWithImpl<GroupsStartGroupCallError>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is GroupsStartGroupCallError&&(identical(other.message, message) || other.message == message));
}


@override
int get hashCode => Object.hash(runtimeType,message);

@override
String toString() {
  return 'GroupsState.startGroupCallError(message: $message)';
}


}

/// @nodoc
abstract mixin class $GroupsStartGroupCallErrorCopyWith<$Res> implements $GroupsStateCopyWith<$Res> {
  factory $GroupsStartGroupCallErrorCopyWith(GroupsStartGroupCallError value, $Res Function(GroupsStartGroupCallError) _then) = _$GroupsStartGroupCallErrorCopyWithImpl;
@useResult
$Res call({
 String message
});




}
/// @nodoc
class _$GroupsStartGroupCallErrorCopyWithImpl<$Res>
    implements $GroupsStartGroupCallErrorCopyWith<$Res> {
  _$GroupsStartGroupCallErrorCopyWithImpl(this._self, this._then);

  final GroupsStartGroupCallError _self;
  final $Res Function(GroupsStartGroupCallError) _then;

/// Create a copy of GroupsState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? message = null,}) {
  return _then(GroupsStartGroupCallError(
message: null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class GroupsEndGroupCallLoading implements GroupsState {
  const GroupsEndGroupCallLoading();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is GroupsEndGroupCallLoading);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'GroupsState.endGroupCallLoading()';
}


}




/// @nodoc


class GroupsEndGroupCallSuccess implements GroupsState {
  const GroupsEndGroupCallSuccess();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is GroupsEndGroupCallSuccess);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'GroupsState.endGroupCallSuccess()';
}


}




/// @nodoc


class GroupsEndGroupCallError implements GroupsState {
  const GroupsEndGroupCallError({required this.message});
  

 final  String message;

/// Create a copy of GroupsState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$GroupsEndGroupCallErrorCopyWith<GroupsEndGroupCallError> get copyWith => _$GroupsEndGroupCallErrorCopyWithImpl<GroupsEndGroupCallError>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is GroupsEndGroupCallError&&(identical(other.message, message) || other.message == message));
}


@override
int get hashCode => Object.hash(runtimeType,message);

@override
String toString() {
  return 'GroupsState.endGroupCallError(message: $message)';
}


}

/// @nodoc
abstract mixin class $GroupsEndGroupCallErrorCopyWith<$Res> implements $GroupsStateCopyWith<$Res> {
  factory $GroupsEndGroupCallErrorCopyWith(GroupsEndGroupCallError value, $Res Function(GroupsEndGroupCallError) _then) = _$GroupsEndGroupCallErrorCopyWithImpl;
@useResult
$Res call({
 String message
});




}
/// @nodoc
class _$GroupsEndGroupCallErrorCopyWithImpl<$Res>
    implements $GroupsEndGroupCallErrorCopyWith<$Res> {
  _$GroupsEndGroupCallErrorCopyWithImpl(this._self, this._then);

  final GroupsEndGroupCallError _self;
  final $Res Function(GroupsEndGroupCallError) _then;

/// Create a copy of GroupsState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? message = null,}) {
  return _then(GroupsEndGroupCallError(
message: null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
