// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'scheduled_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$ScheduledState {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ScheduledState);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'ScheduledState()';
}


}

/// @nodoc
class $ScheduledStateCopyWith<$Res>  {
$ScheduledStateCopyWith(ScheduledState _, $Res Function(ScheduledState) __);
}


/// Adds pattern-matching-related methods to [ScheduledState].
extension ScheduledStatePatterns on ScheduledState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( _Initial value)?  initial,TResult Function( _Loading value)?  loading,TResult Function( _Loaded value)?  loaded,TResult Function( _Error value)?  error,TResult Function( _AddScheduleInitial value)?  addScheduleInitial,TResult Function( _AddScheduleLoading value)?  addScheduleLoading,TResult Function( _AddScheduleSuccess value)?  addScheduleSuccess,TResult Function( _AddScheduleError value)?  addScheduleError,TResult Function( _AcceptCallLoading value)?  acceptCallLoading,TResult Function( _AcceptCallSuccess value)?  acceptCallSuccess,TResult Function( _AcceptCallError value)?  acceptCallError,TResult Function( _RejectCallLoading value)?  rejectCallLoading,TResult Function( _RejectCallSuccess value)?  rejectCallSuccess,TResult Function( _RejectCallError value)?  rejectCallError,TResult Function( _UpdateDurationLoading value)?  updateDurationLoading,TResult Function( _UpdateDurationSuccess value)?  updateDurationSuccess,TResult Function( _UpdateDurationError value)?  updateDurationError,TResult Function( _CancelCallLoading value)?  cancelCallLoading,TResult Function( _CancelCallSuccess value)?  cancelCallSuccess,TResult Function( _CancelCallError value)?  cancelCallError,TResult Function( _GetCallDetailsLoading value)?  getCallDetailsLoading,TResult Function( _GetCallDetailsSuccess value)?  getCallDetailsSuccess,TResult Function( _GetCallDetailsError value)?  getCallDetailsError,TResult Function( _CalendarLoading value)?  calendarLoading,TResult Function( _CalendarSuccess value)?  calendarSuccess,TResult Function( _CalendarError value)?  calendarError,required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Initial() when initial != null:
return initial(_that);case _Loading() when loading != null:
return loading(_that);case _Loaded() when loaded != null:
return loaded(_that);case _Error() when error != null:
return error(_that);case _AddScheduleInitial() when addScheduleInitial != null:
return addScheduleInitial(_that);case _AddScheduleLoading() when addScheduleLoading != null:
return addScheduleLoading(_that);case _AddScheduleSuccess() when addScheduleSuccess != null:
return addScheduleSuccess(_that);case _AddScheduleError() when addScheduleError != null:
return addScheduleError(_that);case _AcceptCallLoading() when acceptCallLoading != null:
return acceptCallLoading(_that);case _AcceptCallSuccess() when acceptCallSuccess != null:
return acceptCallSuccess(_that);case _AcceptCallError() when acceptCallError != null:
return acceptCallError(_that);case _RejectCallLoading() when rejectCallLoading != null:
return rejectCallLoading(_that);case _RejectCallSuccess() when rejectCallSuccess != null:
return rejectCallSuccess(_that);case _RejectCallError() when rejectCallError != null:
return rejectCallError(_that);case _UpdateDurationLoading() when updateDurationLoading != null:
return updateDurationLoading(_that);case _UpdateDurationSuccess() when updateDurationSuccess != null:
return updateDurationSuccess(_that);case _UpdateDurationError() when updateDurationError != null:
return updateDurationError(_that);case _CancelCallLoading() when cancelCallLoading != null:
return cancelCallLoading(_that);case _CancelCallSuccess() when cancelCallSuccess != null:
return cancelCallSuccess(_that);case _CancelCallError() when cancelCallError != null:
return cancelCallError(_that);case _GetCallDetailsLoading() when getCallDetailsLoading != null:
return getCallDetailsLoading(_that);case _GetCallDetailsSuccess() when getCallDetailsSuccess != null:
return getCallDetailsSuccess(_that);case _GetCallDetailsError() when getCallDetailsError != null:
return getCallDetailsError(_that);case _CalendarLoading() when calendarLoading != null:
return calendarLoading(_that);case _CalendarSuccess() when calendarSuccess != null:
return calendarSuccess(_that);case _CalendarError() when calendarError != null:
return calendarError(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( _Initial value)  initial,required TResult Function( _Loading value)  loading,required TResult Function( _Loaded value)  loaded,required TResult Function( _Error value)  error,required TResult Function( _AddScheduleInitial value)  addScheduleInitial,required TResult Function( _AddScheduleLoading value)  addScheduleLoading,required TResult Function( _AddScheduleSuccess value)  addScheduleSuccess,required TResult Function( _AddScheduleError value)  addScheduleError,required TResult Function( _AcceptCallLoading value)  acceptCallLoading,required TResult Function( _AcceptCallSuccess value)  acceptCallSuccess,required TResult Function( _AcceptCallError value)  acceptCallError,required TResult Function( _RejectCallLoading value)  rejectCallLoading,required TResult Function( _RejectCallSuccess value)  rejectCallSuccess,required TResult Function( _RejectCallError value)  rejectCallError,required TResult Function( _UpdateDurationLoading value)  updateDurationLoading,required TResult Function( _UpdateDurationSuccess value)  updateDurationSuccess,required TResult Function( _UpdateDurationError value)  updateDurationError,required TResult Function( _CancelCallLoading value)  cancelCallLoading,required TResult Function( _CancelCallSuccess value)  cancelCallSuccess,required TResult Function( _CancelCallError value)  cancelCallError,required TResult Function( _GetCallDetailsLoading value)  getCallDetailsLoading,required TResult Function( _GetCallDetailsSuccess value)  getCallDetailsSuccess,required TResult Function( _GetCallDetailsError value)  getCallDetailsError,required TResult Function( _CalendarLoading value)  calendarLoading,required TResult Function( _CalendarSuccess value)  calendarSuccess,required TResult Function( _CalendarError value)  calendarError,}){
final _that = this;
switch (_that) {
case _Initial():
return initial(_that);case _Loading():
return loading(_that);case _Loaded():
return loaded(_that);case _Error():
return error(_that);case _AddScheduleInitial():
return addScheduleInitial(_that);case _AddScheduleLoading():
return addScheduleLoading(_that);case _AddScheduleSuccess():
return addScheduleSuccess(_that);case _AddScheduleError():
return addScheduleError(_that);case _AcceptCallLoading():
return acceptCallLoading(_that);case _AcceptCallSuccess():
return acceptCallSuccess(_that);case _AcceptCallError():
return acceptCallError(_that);case _RejectCallLoading():
return rejectCallLoading(_that);case _RejectCallSuccess():
return rejectCallSuccess(_that);case _RejectCallError():
return rejectCallError(_that);case _UpdateDurationLoading():
return updateDurationLoading(_that);case _UpdateDurationSuccess():
return updateDurationSuccess(_that);case _UpdateDurationError():
return updateDurationError(_that);case _CancelCallLoading():
return cancelCallLoading(_that);case _CancelCallSuccess():
return cancelCallSuccess(_that);case _CancelCallError():
return cancelCallError(_that);case _GetCallDetailsLoading():
return getCallDetailsLoading(_that);case _GetCallDetailsSuccess():
return getCallDetailsSuccess(_that);case _GetCallDetailsError():
return getCallDetailsError(_that);case _CalendarLoading():
return calendarLoading(_that);case _CalendarSuccess():
return calendarSuccess(_that);case _CalendarError():
return calendarError(_that);case _:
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( _Initial value)?  initial,TResult? Function( _Loading value)?  loading,TResult? Function( _Loaded value)?  loaded,TResult? Function( _Error value)?  error,TResult? Function( _AddScheduleInitial value)?  addScheduleInitial,TResult? Function( _AddScheduleLoading value)?  addScheduleLoading,TResult? Function( _AddScheduleSuccess value)?  addScheduleSuccess,TResult? Function( _AddScheduleError value)?  addScheduleError,TResult? Function( _AcceptCallLoading value)?  acceptCallLoading,TResult? Function( _AcceptCallSuccess value)?  acceptCallSuccess,TResult? Function( _AcceptCallError value)?  acceptCallError,TResult? Function( _RejectCallLoading value)?  rejectCallLoading,TResult? Function( _RejectCallSuccess value)?  rejectCallSuccess,TResult? Function( _RejectCallError value)?  rejectCallError,TResult? Function( _UpdateDurationLoading value)?  updateDurationLoading,TResult? Function( _UpdateDurationSuccess value)?  updateDurationSuccess,TResult? Function( _UpdateDurationError value)?  updateDurationError,TResult? Function( _CancelCallLoading value)?  cancelCallLoading,TResult? Function( _CancelCallSuccess value)?  cancelCallSuccess,TResult? Function( _CancelCallError value)?  cancelCallError,TResult? Function( _GetCallDetailsLoading value)?  getCallDetailsLoading,TResult? Function( _GetCallDetailsSuccess value)?  getCallDetailsSuccess,TResult? Function( _GetCallDetailsError value)?  getCallDetailsError,TResult? Function( _CalendarLoading value)?  calendarLoading,TResult? Function( _CalendarSuccess value)?  calendarSuccess,TResult? Function( _CalendarError value)?  calendarError,}){
final _that = this;
switch (_that) {
case _Initial() when initial != null:
return initial(_that);case _Loading() when loading != null:
return loading(_that);case _Loaded() when loaded != null:
return loaded(_that);case _Error() when error != null:
return error(_that);case _AddScheduleInitial() when addScheduleInitial != null:
return addScheduleInitial(_that);case _AddScheduleLoading() when addScheduleLoading != null:
return addScheduleLoading(_that);case _AddScheduleSuccess() when addScheduleSuccess != null:
return addScheduleSuccess(_that);case _AddScheduleError() when addScheduleError != null:
return addScheduleError(_that);case _AcceptCallLoading() when acceptCallLoading != null:
return acceptCallLoading(_that);case _AcceptCallSuccess() when acceptCallSuccess != null:
return acceptCallSuccess(_that);case _AcceptCallError() when acceptCallError != null:
return acceptCallError(_that);case _RejectCallLoading() when rejectCallLoading != null:
return rejectCallLoading(_that);case _RejectCallSuccess() when rejectCallSuccess != null:
return rejectCallSuccess(_that);case _RejectCallError() when rejectCallError != null:
return rejectCallError(_that);case _UpdateDurationLoading() when updateDurationLoading != null:
return updateDurationLoading(_that);case _UpdateDurationSuccess() when updateDurationSuccess != null:
return updateDurationSuccess(_that);case _UpdateDurationError() when updateDurationError != null:
return updateDurationError(_that);case _CancelCallLoading() when cancelCallLoading != null:
return cancelCallLoading(_that);case _CancelCallSuccess() when cancelCallSuccess != null:
return cancelCallSuccess(_that);case _CancelCallError() when cancelCallError != null:
return cancelCallError(_that);case _GetCallDetailsLoading() when getCallDetailsLoading != null:
return getCallDetailsLoading(_that);case _GetCallDetailsSuccess() when getCallDetailsSuccess != null:
return getCallDetailsSuccess(_that);case _GetCallDetailsError() when getCallDetailsError != null:
return getCallDetailsError(_that);case _CalendarLoading() when calendarLoading != null:
return calendarLoading(_that);case _CalendarSuccess() when calendarSuccess != null:
return calendarSuccess(_that);case _CalendarError() when calendarError != null:
return calendarError(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  initial,TResult Function()?  loading,TResult Function( List<ScheduledCallModel> scheduledCalls,  bool hasReachedMax,  int currentPage)?  loaded,TResult Function( String message)?  error,TResult Function()?  addScheduleInitial,TResult Function()?  addScheduleLoading,TResult Function( AddScheduleCallResponseModel response)?  addScheduleSuccess,TResult Function( String message)?  addScheduleError,TResult Function()?  acceptCallLoading,TResult Function()?  acceptCallSuccess,TResult Function( String message)?  acceptCallError,TResult Function()?  rejectCallLoading,TResult Function()?  rejectCallSuccess,TResult Function( String message)?  rejectCallError,TResult Function()?  updateDurationLoading,TResult Function()?  updateDurationSuccess,TResult Function( String message)?  updateDurationError,TResult Function()?  cancelCallLoading,TResult Function()?  cancelCallSuccess,TResult Function( String message)?  cancelCallError,TResult Function()?  getCallDetailsLoading,TResult Function( ScheduledCallModel call)?  getCallDetailsSuccess,TResult Function( String message)?  getCallDetailsError,TResult Function()?  calendarLoading,TResult Function( Map<String, dynamic> calendar)?  calendarSuccess,TResult Function( String message)?  calendarError,required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Initial() when initial != null:
return initial();case _Loading() when loading != null:
return loading();case _Loaded() when loaded != null:
return loaded(_that.scheduledCalls,_that.hasReachedMax,_that.currentPage);case _Error() when error != null:
return error(_that.message);case _AddScheduleInitial() when addScheduleInitial != null:
return addScheduleInitial();case _AddScheduleLoading() when addScheduleLoading != null:
return addScheduleLoading();case _AddScheduleSuccess() when addScheduleSuccess != null:
return addScheduleSuccess(_that.response);case _AddScheduleError() when addScheduleError != null:
return addScheduleError(_that.message);case _AcceptCallLoading() when acceptCallLoading != null:
return acceptCallLoading();case _AcceptCallSuccess() when acceptCallSuccess != null:
return acceptCallSuccess();case _AcceptCallError() when acceptCallError != null:
return acceptCallError(_that.message);case _RejectCallLoading() when rejectCallLoading != null:
return rejectCallLoading();case _RejectCallSuccess() when rejectCallSuccess != null:
return rejectCallSuccess();case _RejectCallError() when rejectCallError != null:
return rejectCallError(_that.message);case _UpdateDurationLoading() when updateDurationLoading != null:
return updateDurationLoading();case _UpdateDurationSuccess() when updateDurationSuccess != null:
return updateDurationSuccess();case _UpdateDurationError() when updateDurationError != null:
return updateDurationError(_that.message);case _CancelCallLoading() when cancelCallLoading != null:
return cancelCallLoading();case _CancelCallSuccess() when cancelCallSuccess != null:
return cancelCallSuccess();case _CancelCallError() when cancelCallError != null:
return cancelCallError(_that.message);case _GetCallDetailsLoading() when getCallDetailsLoading != null:
return getCallDetailsLoading();case _GetCallDetailsSuccess() when getCallDetailsSuccess != null:
return getCallDetailsSuccess(_that.call);case _GetCallDetailsError() when getCallDetailsError != null:
return getCallDetailsError(_that.message);case _CalendarLoading() when calendarLoading != null:
return calendarLoading();case _CalendarSuccess() when calendarSuccess != null:
return calendarSuccess(_that.calendar);case _CalendarError() when calendarError != null:
return calendarError(_that.message);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  initial,required TResult Function()  loading,required TResult Function( List<ScheduledCallModel> scheduledCalls,  bool hasReachedMax,  int currentPage)  loaded,required TResult Function( String message)  error,required TResult Function()  addScheduleInitial,required TResult Function()  addScheduleLoading,required TResult Function( AddScheduleCallResponseModel response)  addScheduleSuccess,required TResult Function( String message)  addScheduleError,required TResult Function()  acceptCallLoading,required TResult Function()  acceptCallSuccess,required TResult Function( String message)  acceptCallError,required TResult Function()  rejectCallLoading,required TResult Function()  rejectCallSuccess,required TResult Function( String message)  rejectCallError,required TResult Function()  updateDurationLoading,required TResult Function()  updateDurationSuccess,required TResult Function( String message)  updateDurationError,required TResult Function()  cancelCallLoading,required TResult Function()  cancelCallSuccess,required TResult Function( String message)  cancelCallError,required TResult Function()  getCallDetailsLoading,required TResult Function( ScheduledCallModel call)  getCallDetailsSuccess,required TResult Function( String message)  getCallDetailsError,required TResult Function()  calendarLoading,required TResult Function( Map<String, dynamic> calendar)  calendarSuccess,required TResult Function( String message)  calendarError,}) {final _that = this;
switch (_that) {
case _Initial():
return initial();case _Loading():
return loading();case _Loaded():
return loaded(_that.scheduledCalls,_that.hasReachedMax,_that.currentPage);case _Error():
return error(_that.message);case _AddScheduleInitial():
return addScheduleInitial();case _AddScheduleLoading():
return addScheduleLoading();case _AddScheduleSuccess():
return addScheduleSuccess(_that.response);case _AddScheduleError():
return addScheduleError(_that.message);case _AcceptCallLoading():
return acceptCallLoading();case _AcceptCallSuccess():
return acceptCallSuccess();case _AcceptCallError():
return acceptCallError(_that.message);case _RejectCallLoading():
return rejectCallLoading();case _RejectCallSuccess():
return rejectCallSuccess();case _RejectCallError():
return rejectCallError(_that.message);case _UpdateDurationLoading():
return updateDurationLoading();case _UpdateDurationSuccess():
return updateDurationSuccess();case _UpdateDurationError():
return updateDurationError(_that.message);case _CancelCallLoading():
return cancelCallLoading();case _CancelCallSuccess():
return cancelCallSuccess();case _CancelCallError():
return cancelCallError(_that.message);case _GetCallDetailsLoading():
return getCallDetailsLoading();case _GetCallDetailsSuccess():
return getCallDetailsSuccess(_that.call);case _GetCallDetailsError():
return getCallDetailsError(_that.message);case _CalendarLoading():
return calendarLoading();case _CalendarSuccess():
return calendarSuccess(_that.calendar);case _CalendarError():
return calendarError(_that.message);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  initial,TResult? Function()?  loading,TResult? Function( List<ScheduledCallModel> scheduledCalls,  bool hasReachedMax,  int currentPage)?  loaded,TResult? Function( String message)?  error,TResult? Function()?  addScheduleInitial,TResult? Function()?  addScheduleLoading,TResult? Function( AddScheduleCallResponseModel response)?  addScheduleSuccess,TResult? Function( String message)?  addScheduleError,TResult? Function()?  acceptCallLoading,TResult? Function()?  acceptCallSuccess,TResult? Function( String message)?  acceptCallError,TResult? Function()?  rejectCallLoading,TResult? Function()?  rejectCallSuccess,TResult? Function( String message)?  rejectCallError,TResult? Function()?  updateDurationLoading,TResult? Function()?  updateDurationSuccess,TResult? Function( String message)?  updateDurationError,TResult? Function()?  cancelCallLoading,TResult? Function()?  cancelCallSuccess,TResult? Function( String message)?  cancelCallError,TResult? Function()?  getCallDetailsLoading,TResult? Function( ScheduledCallModel call)?  getCallDetailsSuccess,TResult? Function( String message)?  getCallDetailsError,TResult? Function()?  calendarLoading,TResult? Function( Map<String, dynamic> calendar)?  calendarSuccess,TResult? Function( String message)?  calendarError,}) {final _that = this;
switch (_that) {
case _Initial() when initial != null:
return initial();case _Loading() when loading != null:
return loading();case _Loaded() when loaded != null:
return loaded(_that.scheduledCalls,_that.hasReachedMax,_that.currentPage);case _Error() when error != null:
return error(_that.message);case _AddScheduleInitial() when addScheduleInitial != null:
return addScheduleInitial();case _AddScheduleLoading() when addScheduleLoading != null:
return addScheduleLoading();case _AddScheduleSuccess() when addScheduleSuccess != null:
return addScheduleSuccess(_that.response);case _AddScheduleError() when addScheduleError != null:
return addScheduleError(_that.message);case _AcceptCallLoading() when acceptCallLoading != null:
return acceptCallLoading();case _AcceptCallSuccess() when acceptCallSuccess != null:
return acceptCallSuccess();case _AcceptCallError() when acceptCallError != null:
return acceptCallError(_that.message);case _RejectCallLoading() when rejectCallLoading != null:
return rejectCallLoading();case _RejectCallSuccess() when rejectCallSuccess != null:
return rejectCallSuccess();case _RejectCallError() when rejectCallError != null:
return rejectCallError(_that.message);case _UpdateDurationLoading() when updateDurationLoading != null:
return updateDurationLoading();case _UpdateDurationSuccess() when updateDurationSuccess != null:
return updateDurationSuccess();case _UpdateDurationError() when updateDurationError != null:
return updateDurationError(_that.message);case _CancelCallLoading() when cancelCallLoading != null:
return cancelCallLoading();case _CancelCallSuccess() when cancelCallSuccess != null:
return cancelCallSuccess();case _CancelCallError() when cancelCallError != null:
return cancelCallError(_that.message);case _GetCallDetailsLoading() when getCallDetailsLoading != null:
return getCallDetailsLoading();case _GetCallDetailsSuccess() when getCallDetailsSuccess != null:
return getCallDetailsSuccess(_that.call);case _GetCallDetailsError() when getCallDetailsError != null:
return getCallDetailsError(_that.message);case _CalendarLoading() when calendarLoading != null:
return calendarLoading();case _CalendarSuccess() when calendarSuccess != null:
return calendarSuccess(_that.calendar);case _CalendarError() when calendarError != null:
return calendarError(_that.message);case _:
  return null;

}
}

}

/// @nodoc


class _Initial implements ScheduledState {
  const _Initial();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Initial);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'ScheduledState.initial()';
}


}




/// @nodoc


class _Loading implements ScheduledState {
  const _Loading();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Loading);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'ScheduledState.loading()';
}


}




/// @nodoc


class _Loaded implements ScheduledState {
  const _Loaded({required final  List<ScheduledCallModel> scheduledCalls, required this.hasReachedMax, required this.currentPage}): _scheduledCalls = scheduledCalls;
  

 final  List<ScheduledCallModel> _scheduledCalls;
 List<ScheduledCallModel> get scheduledCalls {
  if (_scheduledCalls is EqualUnmodifiableListView) return _scheduledCalls;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_scheduledCalls);
}

 final  bool hasReachedMax;
 final  int currentPage;

/// Create a copy of ScheduledState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$LoadedCopyWith<_Loaded> get copyWith => __$LoadedCopyWithImpl<_Loaded>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Loaded&&const DeepCollectionEquality().equals(other._scheduledCalls, _scheduledCalls)&&(identical(other.hasReachedMax, hasReachedMax) || other.hasReachedMax == hasReachedMax)&&(identical(other.currentPage, currentPage) || other.currentPage == currentPage));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_scheduledCalls),hasReachedMax,currentPage);

@override
String toString() {
  return 'ScheduledState.loaded(scheduledCalls: $scheduledCalls, hasReachedMax: $hasReachedMax, currentPage: $currentPage)';
}


}

/// @nodoc
abstract mixin class _$LoadedCopyWith<$Res> implements $ScheduledStateCopyWith<$Res> {
  factory _$LoadedCopyWith(_Loaded value, $Res Function(_Loaded) _then) = __$LoadedCopyWithImpl;
@useResult
$Res call({
 List<ScheduledCallModel> scheduledCalls, bool hasReachedMax, int currentPage
});




}
/// @nodoc
class __$LoadedCopyWithImpl<$Res>
    implements _$LoadedCopyWith<$Res> {
  __$LoadedCopyWithImpl(this._self, this._then);

  final _Loaded _self;
  final $Res Function(_Loaded) _then;

/// Create a copy of ScheduledState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? scheduledCalls = null,Object? hasReachedMax = null,Object? currentPage = null,}) {
  return _then(_Loaded(
scheduledCalls: null == scheduledCalls ? _self._scheduledCalls : scheduledCalls // ignore: cast_nullable_to_non_nullable
as List<ScheduledCallModel>,hasReachedMax: null == hasReachedMax ? _self.hasReachedMax : hasReachedMax // ignore: cast_nullable_to_non_nullable
as bool,currentPage: null == currentPage ? _self.currentPage : currentPage // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

/// @nodoc


class _Error implements ScheduledState {
  const _Error({required this.message});
  

 final  String message;

/// Create a copy of ScheduledState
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
  return 'ScheduledState.error(message: $message)';
}


}

/// @nodoc
abstract mixin class _$ErrorCopyWith<$Res> implements $ScheduledStateCopyWith<$Res> {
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

/// Create a copy of ScheduledState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? message = null,}) {
  return _then(_Error(
message: null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class _AddScheduleInitial implements ScheduledState {
  const _AddScheduleInitial();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _AddScheduleInitial);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'ScheduledState.addScheduleInitial()';
}


}




/// @nodoc


class _AddScheduleLoading implements ScheduledState {
  const _AddScheduleLoading();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _AddScheduleLoading);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'ScheduledState.addScheduleLoading()';
}


}




/// @nodoc


class _AddScheduleSuccess implements ScheduledState {
  const _AddScheduleSuccess({required this.response});
  

 final  AddScheduleCallResponseModel response;

/// Create a copy of ScheduledState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AddScheduleSuccessCopyWith<_AddScheduleSuccess> get copyWith => __$AddScheduleSuccessCopyWithImpl<_AddScheduleSuccess>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _AddScheduleSuccess&&(identical(other.response, response) || other.response == response));
}


@override
int get hashCode => Object.hash(runtimeType,response);

@override
String toString() {
  return 'ScheduledState.addScheduleSuccess(response: $response)';
}


}

/// @nodoc
abstract mixin class _$AddScheduleSuccessCopyWith<$Res> implements $ScheduledStateCopyWith<$Res> {
  factory _$AddScheduleSuccessCopyWith(_AddScheduleSuccess value, $Res Function(_AddScheduleSuccess) _then) = __$AddScheduleSuccessCopyWithImpl;
@useResult
$Res call({
 AddScheduleCallResponseModel response
});




}
/// @nodoc
class __$AddScheduleSuccessCopyWithImpl<$Res>
    implements _$AddScheduleSuccessCopyWith<$Res> {
  __$AddScheduleSuccessCopyWithImpl(this._self, this._then);

  final _AddScheduleSuccess _self;
  final $Res Function(_AddScheduleSuccess) _then;

/// Create a copy of ScheduledState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? response = null,}) {
  return _then(_AddScheduleSuccess(
response: null == response ? _self.response : response // ignore: cast_nullable_to_non_nullable
as AddScheduleCallResponseModel,
  ));
}


}

/// @nodoc


class _AddScheduleError implements ScheduledState {
  const _AddScheduleError({required this.message});
  

 final  String message;

/// Create a copy of ScheduledState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AddScheduleErrorCopyWith<_AddScheduleError> get copyWith => __$AddScheduleErrorCopyWithImpl<_AddScheduleError>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _AddScheduleError&&(identical(other.message, message) || other.message == message));
}


@override
int get hashCode => Object.hash(runtimeType,message);

@override
String toString() {
  return 'ScheduledState.addScheduleError(message: $message)';
}


}

/// @nodoc
abstract mixin class _$AddScheduleErrorCopyWith<$Res> implements $ScheduledStateCopyWith<$Res> {
  factory _$AddScheduleErrorCopyWith(_AddScheduleError value, $Res Function(_AddScheduleError) _then) = __$AddScheduleErrorCopyWithImpl;
@useResult
$Res call({
 String message
});




}
/// @nodoc
class __$AddScheduleErrorCopyWithImpl<$Res>
    implements _$AddScheduleErrorCopyWith<$Res> {
  __$AddScheduleErrorCopyWithImpl(this._self, this._then);

  final _AddScheduleError _self;
  final $Res Function(_AddScheduleError) _then;

/// Create a copy of ScheduledState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? message = null,}) {
  return _then(_AddScheduleError(
message: null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class _AcceptCallLoading implements ScheduledState {
  const _AcceptCallLoading();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _AcceptCallLoading);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'ScheduledState.acceptCallLoading()';
}


}




/// @nodoc


class _AcceptCallSuccess implements ScheduledState {
  const _AcceptCallSuccess();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _AcceptCallSuccess);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'ScheduledState.acceptCallSuccess()';
}


}




/// @nodoc


class _AcceptCallError implements ScheduledState {
  const _AcceptCallError({required this.message});
  

 final  String message;

/// Create a copy of ScheduledState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AcceptCallErrorCopyWith<_AcceptCallError> get copyWith => __$AcceptCallErrorCopyWithImpl<_AcceptCallError>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _AcceptCallError&&(identical(other.message, message) || other.message == message));
}


@override
int get hashCode => Object.hash(runtimeType,message);

@override
String toString() {
  return 'ScheduledState.acceptCallError(message: $message)';
}


}

/// @nodoc
abstract mixin class _$AcceptCallErrorCopyWith<$Res> implements $ScheduledStateCopyWith<$Res> {
  factory _$AcceptCallErrorCopyWith(_AcceptCallError value, $Res Function(_AcceptCallError) _then) = __$AcceptCallErrorCopyWithImpl;
@useResult
$Res call({
 String message
});




}
/// @nodoc
class __$AcceptCallErrorCopyWithImpl<$Res>
    implements _$AcceptCallErrorCopyWith<$Res> {
  __$AcceptCallErrorCopyWithImpl(this._self, this._then);

  final _AcceptCallError _self;
  final $Res Function(_AcceptCallError) _then;

/// Create a copy of ScheduledState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? message = null,}) {
  return _then(_AcceptCallError(
message: null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class _RejectCallLoading implements ScheduledState {
  const _RejectCallLoading();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _RejectCallLoading);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'ScheduledState.rejectCallLoading()';
}


}




/// @nodoc


class _RejectCallSuccess implements ScheduledState {
  const _RejectCallSuccess();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _RejectCallSuccess);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'ScheduledState.rejectCallSuccess()';
}


}




/// @nodoc


class _RejectCallError implements ScheduledState {
  const _RejectCallError({required this.message});
  

 final  String message;

/// Create a copy of ScheduledState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$RejectCallErrorCopyWith<_RejectCallError> get copyWith => __$RejectCallErrorCopyWithImpl<_RejectCallError>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _RejectCallError&&(identical(other.message, message) || other.message == message));
}


@override
int get hashCode => Object.hash(runtimeType,message);

@override
String toString() {
  return 'ScheduledState.rejectCallError(message: $message)';
}


}

/// @nodoc
abstract mixin class _$RejectCallErrorCopyWith<$Res> implements $ScheduledStateCopyWith<$Res> {
  factory _$RejectCallErrorCopyWith(_RejectCallError value, $Res Function(_RejectCallError) _then) = __$RejectCallErrorCopyWithImpl;
@useResult
$Res call({
 String message
});




}
/// @nodoc
class __$RejectCallErrorCopyWithImpl<$Res>
    implements _$RejectCallErrorCopyWith<$Res> {
  __$RejectCallErrorCopyWithImpl(this._self, this._then);

  final _RejectCallError _self;
  final $Res Function(_RejectCallError) _then;

/// Create a copy of ScheduledState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? message = null,}) {
  return _then(_RejectCallError(
message: null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class _UpdateDurationLoading implements ScheduledState {
  const _UpdateDurationLoading();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _UpdateDurationLoading);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'ScheduledState.updateDurationLoading()';
}


}




/// @nodoc


class _UpdateDurationSuccess implements ScheduledState {
  const _UpdateDurationSuccess();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _UpdateDurationSuccess);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'ScheduledState.updateDurationSuccess()';
}


}




/// @nodoc


class _UpdateDurationError implements ScheduledState {
  const _UpdateDurationError({required this.message});
  

 final  String message;

/// Create a copy of ScheduledState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$UpdateDurationErrorCopyWith<_UpdateDurationError> get copyWith => __$UpdateDurationErrorCopyWithImpl<_UpdateDurationError>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _UpdateDurationError&&(identical(other.message, message) || other.message == message));
}


@override
int get hashCode => Object.hash(runtimeType,message);

@override
String toString() {
  return 'ScheduledState.updateDurationError(message: $message)';
}


}

/// @nodoc
abstract mixin class _$UpdateDurationErrorCopyWith<$Res> implements $ScheduledStateCopyWith<$Res> {
  factory _$UpdateDurationErrorCopyWith(_UpdateDurationError value, $Res Function(_UpdateDurationError) _then) = __$UpdateDurationErrorCopyWithImpl;
@useResult
$Res call({
 String message
});




}
/// @nodoc
class __$UpdateDurationErrorCopyWithImpl<$Res>
    implements _$UpdateDurationErrorCopyWith<$Res> {
  __$UpdateDurationErrorCopyWithImpl(this._self, this._then);

  final _UpdateDurationError _self;
  final $Res Function(_UpdateDurationError) _then;

/// Create a copy of ScheduledState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? message = null,}) {
  return _then(_UpdateDurationError(
message: null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class _CancelCallLoading implements ScheduledState {
  const _CancelCallLoading();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _CancelCallLoading);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'ScheduledState.cancelCallLoading()';
}


}




/// @nodoc


class _CancelCallSuccess implements ScheduledState {
  const _CancelCallSuccess();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _CancelCallSuccess);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'ScheduledState.cancelCallSuccess()';
}


}




/// @nodoc


class _CancelCallError implements ScheduledState {
  const _CancelCallError({required this.message});
  

 final  String message;

/// Create a copy of ScheduledState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CancelCallErrorCopyWith<_CancelCallError> get copyWith => __$CancelCallErrorCopyWithImpl<_CancelCallError>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _CancelCallError&&(identical(other.message, message) || other.message == message));
}


@override
int get hashCode => Object.hash(runtimeType,message);

@override
String toString() {
  return 'ScheduledState.cancelCallError(message: $message)';
}


}

/// @nodoc
abstract mixin class _$CancelCallErrorCopyWith<$Res> implements $ScheduledStateCopyWith<$Res> {
  factory _$CancelCallErrorCopyWith(_CancelCallError value, $Res Function(_CancelCallError) _then) = __$CancelCallErrorCopyWithImpl;
@useResult
$Res call({
 String message
});




}
/// @nodoc
class __$CancelCallErrorCopyWithImpl<$Res>
    implements _$CancelCallErrorCopyWith<$Res> {
  __$CancelCallErrorCopyWithImpl(this._self, this._then);

  final _CancelCallError _self;
  final $Res Function(_CancelCallError) _then;

/// Create a copy of ScheduledState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? message = null,}) {
  return _then(_CancelCallError(
message: null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class _GetCallDetailsLoading implements ScheduledState {
  const _GetCallDetailsLoading();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _GetCallDetailsLoading);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'ScheduledState.getCallDetailsLoading()';
}


}




/// @nodoc


class _GetCallDetailsSuccess implements ScheduledState {
  const _GetCallDetailsSuccess({required this.call});
  

 final  ScheduledCallModel call;

/// Create a copy of ScheduledState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$GetCallDetailsSuccessCopyWith<_GetCallDetailsSuccess> get copyWith => __$GetCallDetailsSuccessCopyWithImpl<_GetCallDetailsSuccess>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _GetCallDetailsSuccess&&(identical(other.call, call) || other.call == call));
}


@override
int get hashCode => Object.hash(runtimeType,call);

@override
String toString() {
  return 'ScheduledState.getCallDetailsSuccess(call: $call)';
}


}

/// @nodoc
abstract mixin class _$GetCallDetailsSuccessCopyWith<$Res> implements $ScheduledStateCopyWith<$Res> {
  factory _$GetCallDetailsSuccessCopyWith(_GetCallDetailsSuccess value, $Res Function(_GetCallDetailsSuccess) _then) = __$GetCallDetailsSuccessCopyWithImpl;
@useResult
$Res call({
 ScheduledCallModel call
});




}
/// @nodoc
class __$GetCallDetailsSuccessCopyWithImpl<$Res>
    implements _$GetCallDetailsSuccessCopyWith<$Res> {
  __$GetCallDetailsSuccessCopyWithImpl(this._self, this._then);

  final _GetCallDetailsSuccess _self;
  final $Res Function(_GetCallDetailsSuccess) _then;

/// Create a copy of ScheduledState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? call = null,}) {
  return _then(_GetCallDetailsSuccess(
call: null == call ? _self.call : call // ignore: cast_nullable_to_non_nullable
as ScheduledCallModel,
  ));
}


}

/// @nodoc


class _GetCallDetailsError implements ScheduledState {
  const _GetCallDetailsError({required this.message});
  

 final  String message;

/// Create a copy of ScheduledState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$GetCallDetailsErrorCopyWith<_GetCallDetailsError> get copyWith => __$GetCallDetailsErrorCopyWithImpl<_GetCallDetailsError>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _GetCallDetailsError&&(identical(other.message, message) || other.message == message));
}


@override
int get hashCode => Object.hash(runtimeType,message);

@override
String toString() {
  return 'ScheduledState.getCallDetailsError(message: $message)';
}


}

/// @nodoc
abstract mixin class _$GetCallDetailsErrorCopyWith<$Res> implements $ScheduledStateCopyWith<$Res> {
  factory _$GetCallDetailsErrorCopyWith(_GetCallDetailsError value, $Res Function(_GetCallDetailsError) _then) = __$GetCallDetailsErrorCopyWithImpl;
@useResult
$Res call({
 String message
});




}
/// @nodoc
class __$GetCallDetailsErrorCopyWithImpl<$Res>
    implements _$GetCallDetailsErrorCopyWith<$Res> {
  __$GetCallDetailsErrorCopyWithImpl(this._self, this._then);

  final _GetCallDetailsError _self;
  final $Res Function(_GetCallDetailsError) _then;

/// Create a copy of ScheduledState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? message = null,}) {
  return _then(_GetCallDetailsError(
message: null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class _CalendarLoading implements ScheduledState {
  const _CalendarLoading();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _CalendarLoading);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'ScheduledState.calendarLoading()';
}


}




/// @nodoc


class _CalendarSuccess implements ScheduledState {
  const _CalendarSuccess({required final  Map<String, dynamic> calendar}): _calendar = calendar;
  

 final  Map<String, dynamic> _calendar;
 Map<String, dynamic> get calendar {
  if (_calendar is EqualUnmodifiableMapView) return _calendar;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_calendar);
}


/// Create a copy of ScheduledState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CalendarSuccessCopyWith<_CalendarSuccess> get copyWith => __$CalendarSuccessCopyWithImpl<_CalendarSuccess>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _CalendarSuccess&&const DeepCollectionEquality().equals(other._calendar, _calendar));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_calendar));

@override
String toString() {
  return 'ScheduledState.calendarSuccess(calendar: $calendar)';
}


}

/// @nodoc
abstract mixin class _$CalendarSuccessCopyWith<$Res> implements $ScheduledStateCopyWith<$Res> {
  factory _$CalendarSuccessCopyWith(_CalendarSuccess value, $Res Function(_CalendarSuccess) _then) = __$CalendarSuccessCopyWithImpl;
@useResult
$Res call({
 Map<String, dynamic> calendar
});




}
/// @nodoc
class __$CalendarSuccessCopyWithImpl<$Res>
    implements _$CalendarSuccessCopyWith<$Res> {
  __$CalendarSuccessCopyWithImpl(this._self, this._then);

  final _CalendarSuccess _self;
  final $Res Function(_CalendarSuccess) _then;

/// Create a copy of ScheduledState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? calendar = null,}) {
  return _then(_CalendarSuccess(
calendar: null == calendar ? _self._calendar : calendar // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>,
  ));
}


}

/// @nodoc


class _CalendarError implements ScheduledState {
  const _CalendarError({required this.message});
  

 final  String message;

/// Create a copy of ScheduledState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CalendarErrorCopyWith<_CalendarError> get copyWith => __$CalendarErrorCopyWithImpl<_CalendarError>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _CalendarError&&(identical(other.message, message) || other.message == message));
}


@override
int get hashCode => Object.hash(runtimeType,message);

@override
String toString() {
  return 'ScheduledState.calendarError(message: $message)';
}


}

/// @nodoc
abstract mixin class _$CalendarErrorCopyWith<$Res> implements $ScheduledStateCopyWith<$Res> {
  factory _$CalendarErrorCopyWith(_CalendarError value, $Res Function(_CalendarError) _then) = __$CalendarErrorCopyWithImpl;
@useResult
$Res call({
 String message
});




}
/// @nodoc
class __$CalendarErrorCopyWithImpl<$Res>
    implements _$CalendarErrorCopyWith<$Res> {
  __$CalendarErrorCopyWithImpl(this._self, this._then);

  final _CalendarError _self;
  final $Res Function(_CalendarError) _then;

/// Create a copy of ScheduledState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? message = null,}) {
  return _then(_CalendarError(
message: null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
