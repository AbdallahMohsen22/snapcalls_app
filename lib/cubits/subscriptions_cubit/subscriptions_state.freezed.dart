// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'subscriptions_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$SubscriptionsState {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SubscriptionsState);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'SubscriptionsState()';
}


}

/// @nodoc
class $SubscriptionsStateCopyWith<$Res>  {
$SubscriptionsStateCopyWith(SubscriptionsState _, $Res Function(SubscriptionsState) __);
}


/// Adds pattern-matching-related methods to [SubscriptionsState].
extension SubscriptionsStatePatterns on SubscriptionsState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( Initial value)?  initial,TResult Function( Loading value)?  loading,TResult Function( Loaded value)?  loaded,TResult Function( Error value)?  error,TResult Function( GetPlanLoading value)?  getPlanLoading,TResult Function( GetPlanSuccess value)?  getPlanSuccess,TResult Function( GetPlanError value)?  getPlanError,TResult Function( SubscribeLoading value)?  subscribeLoading,TResult Function( SubscribeSuccess value)?  subscribeSuccess,TResult Function( SubscribeError value)?  subscribeError,TResult Function( MyPlanLoading value)?  myPlanLoading,TResult Function( MyPlanSuccess value)?  myPlanSuccess,TResult Function( MyPlanError value)?  myPlanError,required TResult orElse(),}){
final _that = this;
switch (_that) {
case Initial() when initial != null:
return initial(_that);case Loading() when loading != null:
return loading(_that);case Loaded() when loaded != null:
return loaded(_that);case Error() when error != null:
return error(_that);case GetPlanLoading() when getPlanLoading != null:
return getPlanLoading(_that);case GetPlanSuccess() when getPlanSuccess != null:
return getPlanSuccess(_that);case GetPlanError() when getPlanError != null:
return getPlanError(_that);case SubscribeLoading() when subscribeLoading != null:
return subscribeLoading(_that);case SubscribeSuccess() when subscribeSuccess != null:
return subscribeSuccess(_that);case SubscribeError() when subscribeError != null:
return subscribeError(_that);case MyPlanLoading() when myPlanLoading != null:
return myPlanLoading(_that);case MyPlanSuccess() when myPlanSuccess != null:
return myPlanSuccess(_that);case MyPlanError() when myPlanError != null:
return myPlanError(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( Initial value)  initial,required TResult Function( Loading value)  loading,required TResult Function( Loaded value)  loaded,required TResult Function( Error value)  error,required TResult Function( GetPlanLoading value)  getPlanLoading,required TResult Function( GetPlanSuccess value)  getPlanSuccess,required TResult Function( GetPlanError value)  getPlanError,required TResult Function( SubscribeLoading value)  subscribeLoading,required TResult Function( SubscribeSuccess value)  subscribeSuccess,required TResult Function( SubscribeError value)  subscribeError,required TResult Function( MyPlanLoading value)  myPlanLoading,required TResult Function( MyPlanSuccess value)  myPlanSuccess,required TResult Function( MyPlanError value)  myPlanError,}){
final _that = this;
switch (_that) {
case Initial():
return initial(_that);case Loading():
return loading(_that);case Loaded():
return loaded(_that);case Error():
return error(_that);case GetPlanLoading():
return getPlanLoading(_that);case GetPlanSuccess():
return getPlanSuccess(_that);case GetPlanError():
return getPlanError(_that);case SubscribeLoading():
return subscribeLoading(_that);case SubscribeSuccess():
return subscribeSuccess(_that);case SubscribeError():
return subscribeError(_that);case MyPlanLoading():
return myPlanLoading(_that);case MyPlanSuccess():
return myPlanSuccess(_that);case MyPlanError():
return myPlanError(_that);case _:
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( Initial value)?  initial,TResult? Function( Loading value)?  loading,TResult? Function( Loaded value)?  loaded,TResult? Function( Error value)?  error,TResult? Function( GetPlanLoading value)?  getPlanLoading,TResult? Function( GetPlanSuccess value)?  getPlanSuccess,TResult? Function( GetPlanError value)?  getPlanError,TResult? Function( SubscribeLoading value)?  subscribeLoading,TResult? Function( SubscribeSuccess value)?  subscribeSuccess,TResult? Function( SubscribeError value)?  subscribeError,TResult? Function( MyPlanLoading value)?  myPlanLoading,TResult? Function( MyPlanSuccess value)?  myPlanSuccess,TResult? Function( MyPlanError value)?  myPlanError,}){
final _that = this;
switch (_that) {
case Initial() when initial != null:
return initial(_that);case Loading() when loading != null:
return loading(_that);case Loaded() when loaded != null:
return loaded(_that);case Error() when error != null:
return error(_that);case GetPlanLoading() when getPlanLoading != null:
return getPlanLoading(_that);case GetPlanSuccess() when getPlanSuccess != null:
return getPlanSuccess(_that);case GetPlanError() when getPlanError != null:
return getPlanError(_that);case SubscribeLoading() when subscribeLoading != null:
return subscribeLoading(_that);case SubscribeSuccess() when subscribeSuccess != null:
return subscribeSuccess(_that);case SubscribeError() when subscribeError != null:
return subscribeError(_that);case MyPlanLoading() when myPlanLoading != null:
return myPlanLoading(_that);case MyPlanSuccess() when myPlanSuccess != null:
return myPlanSuccess(_that);case MyPlanError() when myPlanError != null:
return myPlanError(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  initial,TResult Function()?  loading,TResult Function( List<PlanModel> plans)?  loaded,TResult Function( String message)?  error,TResult Function()?  getPlanLoading,TResult Function( PlanModel plan)?  getPlanSuccess,TResult Function( String message)?  getPlanError,TResult Function()?  subscribeLoading,TResult Function( SubscriptionModel subscription)?  subscribeSuccess,TResult Function( String message)?  subscribeError,TResult Function()?  myPlanLoading,TResult Function( SubscriptionModel subscription)?  myPlanSuccess,TResult Function( String message)?  myPlanError,required TResult orElse(),}) {final _that = this;
switch (_that) {
case Initial() when initial != null:
return initial();case Loading() when loading != null:
return loading();case Loaded() when loaded != null:
return loaded(_that.plans);case Error() when error != null:
return error(_that.message);case GetPlanLoading() when getPlanLoading != null:
return getPlanLoading();case GetPlanSuccess() when getPlanSuccess != null:
return getPlanSuccess(_that.plan);case GetPlanError() when getPlanError != null:
return getPlanError(_that.message);case SubscribeLoading() when subscribeLoading != null:
return subscribeLoading();case SubscribeSuccess() when subscribeSuccess != null:
return subscribeSuccess(_that.subscription);case SubscribeError() when subscribeError != null:
return subscribeError(_that.message);case MyPlanLoading() when myPlanLoading != null:
return myPlanLoading();case MyPlanSuccess() when myPlanSuccess != null:
return myPlanSuccess(_that.subscription);case MyPlanError() when myPlanError != null:
return myPlanError(_that.message);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  initial,required TResult Function()  loading,required TResult Function( List<PlanModel> plans)  loaded,required TResult Function( String message)  error,required TResult Function()  getPlanLoading,required TResult Function( PlanModel plan)  getPlanSuccess,required TResult Function( String message)  getPlanError,required TResult Function()  subscribeLoading,required TResult Function( SubscriptionModel subscription)  subscribeSuccess,required TResult Function( String message)  subscribeError,required TResult Function()  myPlanLoading,required TResult Function( SubscriptionModel subscription)  myPlanSuccess,required TResult Function( String message)  myPlanError,}) {final _that = this;
switch (_that) {
case Initial():
return initial();case Loading():
return loading();case Loaded():
return loaded(_that.plans);case Error():
return error(_that.message);case GetPlanLoading():
return getPlanLoading();case GetPlanSuccess():
return getPlanSuccess(_that.plan);case GetPlanError():
return getPlanError(_that.message);case SubscribeLoading():
return subscribeLoading();case SubscribeSuccess():
return subscribeSuccess(_that.subscription);case SubscribeError():
return subscribeError(_that.message);case MyPlanLoading():
return myPlanLoading();case MyPlanSuccess():
return myPlanSuccess(_that.subscription);case MyPlanError():
return myPlanError(_that.message);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  initial,TResult? Function()?  loading,TResult? Function( List<PlanModel> plans)?  loaded,TResult? Function( String message)?  error,TResult? Function()?  getPlanLoading,TResult? Function( PlanModel plan)?  getPlanSuccess,TResult? Function( String message)?  getPlanError,TResult? Function()?  subscribeLoading,TResult? Function( SubscriptionModel subscription)?  subscribeSuccess,TResult? Function( String message)?  subscribeError,TResult? Function()?  myPlanLoading,TResult? Function( SubscriptionModel subscription)?  myPlanSuccess,TResult? Function( String message)?  myPlanError,}) {final _that = this;
switch (_that) {
case Initial() when initial != null:
return initial();case Loading() when loading != null:
return loading();case Loaded() when loaded != null:
return loaded(_that.plans);case Error() when error != null:
return error(_that.message);case GetPlanLoading() when getPlanLoading != null:
return getPlanLoading();case GetPlanSuccess() when getPlanSuccess != null:
return getPlanSuccess(_that.plan);case GetPlanError() when getPlanError != null:
return getPlanError(_that.message);case SubscribeLoading() when subscribeLoading != null:
return subscribeLoading();case SubscribeSuccess() when subscribeSuccess != null:
return subscribeSuccess(_that.subscription);case SubscribeError() when subscribeError != null:
return subscribeError(_that.message);case MyPlanLoading() when myPlanLoading != null:
return myPlanLoading();case MyPlanSuccess() when myPlanSuccess != null:
return myPlanSuccess(_that.subscription);case MyPlanError() when myPlanError != null:
return myPlanError(_that.message);case _:
  return null;

}
}

}

/// @nodoc


class Initial implements SubscriptionsState {
  const Initial();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Initial);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'SubscriptionsState.initial()';
}


}




/// @nodoc


class Loading implements SubscriptionsState {
  const Loading();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Loading);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'SubscriptionsState.loading()';
}


}




/// @nodoc


class Loaded implements SubscriptionsState {
  const Loaded({required final  List<PlanModel> plans}): _plans = plans;
  

 final  List<PlanModel> _plans;
 List<PlanModel> get plans {
  if (_plans is EqualUnmodifiableListView) return _plans;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_plans);
}


/// Create a copy of SubscriptionsState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$LoadedCopyWith<Loaded> get copyWith => _$LoadedCopyWithImpl<Loaded>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Loaded&&const DeepCollectionEquality().equals(other._plans, _plans));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_plans));

@override
String toString() {
  return 'SubscriptionsState.loaded(plans: $plans)';
}


}

/// @nodoc
abstract mixin class $LoadedCopyWith<$Res> implements $SubscriptionsStateCopyWith<$Res> {
  factory $LoadedCopyWith(Loaded value, $Res Function(Loaded) _then) = _$LoadedCopyWithImpl;
@useResult
$Res call({
 List<PlanModel> plans
});




}
/// @nodoc
class _$LoadedCopyWithImpl<$Res>
    implements $LoadedCopyWith<$Res> {
  _$LoadedCopyWithImpl(this._self, this._then);

  final Loaded _self;
  final $Res Function(Loaded) _then;

/// Create a copy of SubscriptionsState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? plans = null,}) {
  return _then(Loaded(
plans: null == plans ? _self._plans : plans // ignore: cast_nullable_to_non_nullable
as List<PlanModel>,
  ));
}


}

/// @nodoc


class Error implements SubscriptionsState {
  const Error({required this.message});
  

 final  String message;

/// Create a copy of SubscriptionsState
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
  return 'SubscriptionsState.error(message: $message)';
}


}

/// @nodoc
abstract mixin class $ErrorCopyWith<$Res> implements $SubscriptionsStateCopyWith<$Res> {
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

/// Create a copy of SubscriptionsState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? message = null,}) {
  return _then(Error(
message: null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class GetPlanLoading implements SubscriptionsState {
  const GetPlanLoading();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is GetPlanLoading);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'SubscriptionsState.getPlanLoading()';
}


}




/// @nodoc


class GetPlanSuccess implements SubscriptionsState {
  const GetPlanSuccess({required this.plan});
  

 final  PlanModel plan;

/// Create a copy of SubscriptionsState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$GetPlanSuccessCopyWith<GetPlanSuccess> get copyWith => _$GetPlanSuccessCopyWithImpl<GetPlanSuccess>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is GetPlanSuccess&&(identical(other.plan, plan) || other.plan == plan));
}


@override
int get hashCode => Object.hash(runtimeType,plan);

@override
String toString() {
  return 'SubscriptionsState.getPlanSuccess(plan: $plan)';
}


}

/// @nodoc
abstract mixin class $GetPlanSuccessCopyWith<$Res> implements $SubscriptionsStateCopyWith<$Res> {
  factory $GetPlanSuccessCopyWith(GetPlanSuccess value, $Res Function(GetPlanSuccess) _then) = _$GetPlanSuccessCopyWithImpl;
@useResult
$Res call({
 PlanModel plan
});




}
/// @nodoc
class _$GetPlanSuccessCopyWithImpl<$Res>
    implements $GetPlanSuccessCopyWith<$Res> {
  _$GetPlanSuccessCopyWithImpl(this._self, this._then);

  final GetPlanSuccess _self;
  final $Res Function(GetPlanSuccess) _then;

/// Create a copy of SubscriptionsState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? plan = null,}) {
  return _then(GetPlanSuccess(
plan: null == plan ? _self.plan : plan // ignore: cast_nullable_to_non_nullable
as PlanModel,
  ));
}


}

/// @nodoc


class GetPlanError implements SubscriptionsState {
  const GetPlanError({required this.message});
  

 final  String message;

/// Create a copy of SubscriptionsState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$GetPlanErrorCopyWith<GetPlanError> get copyWith => _$GetPlanErrorCopyWithImpl<GetPlanError>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is GetPlanError&&(identical(other.message, message) || other.message == message));
}


@override
int get hashCode => Object.hash(runtimeType,message);

@override
String toString() {
  return 'SubscriptionsState.getPlanError(message: $message)';
}


}

/// @nodoc
abstract mixin class $GetPlanErrorCopyWith<$Res> implements $SubscriptionsStateCopyWith<$Res> {
  factory $GetPlanErrorCopyWith(GetPlanError value, $Res Function(GetPlanError) _then) = _$GetPlanErrorCopyWithImpl;
@useResult
$Res call({
 String message
});




}
/// @nodoc
class _$GetPlanErrorCopyWithImpl<$Res>
    implements $GetPlanErrorCopyWith<$Res> {
  _$GetPlanErrorCopyWithImpl(this._self, this._then);

  final GetPlanError _self;
  final $Res Function(GetPlanError) _then;

/// Create a copy of SubscriptionsState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? message = null,}) {
  return _then(GetPlanError(
message: null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class SubscribeLoading implements SubscriptionsState {
  const SubscribeLoading();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SubscribeLoading);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'SubscriptionsState.subscribeLoading()';
}


}




/// @nodoc


class SubscribeSuccess implements SubscriptionsState {
  const SubscribeSuccess({required this.subscription});
  

 final  SubscriptionModel subscription;

/// Create a copy of SubscriptionsState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SubscribeSuccessCopyWith<SubscribeSuccess> get copyWith => _$SubscribeSuccessCopyWithImpl<SubscribeSuccess>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SubscribeSuccess&&(identical(other.subscription, subscription) || other.subscription == subscription));
}


@override
int get hashCode => Object.hash(runtimeType,subscription);

@override
String toString() {
  return 'SubscriptionsState.subscribeSuccess(subscription: $subscription)';
}


}

/// @nodoc
abstract mixin class $SubscribeSuccessCopyWith<$Res> implements $SubscriptionsStateCopyWith<$Res> {
  factory $SubscribeSuccessCopyWith(SubscribeSuccess value, $Res Function(SubscribeSuccess) _then) = _$SubscribeSuccessCopyWithImpl;
@useResult
$Res call({
 SubscriptionModel subscription
});




}
/// @nodoc
class _$SubscribeSuccessCopyWithImpl<$Res>
    implements $SubscribeSuccessCopyWith<$Res> {
  _$SubscribeSuccessCopyWithImpl(this._self, this._then);

  final SubscribeSuccess _self;
  final $Res Function(SubscribeSuccess) _then;

/// Create a copy of SubscriptionsState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? subscription = null,}) {
  return _then(SubscribeSuccess(
subscription: null == subscription ? _self.subscription : subscription // ignore: cast_nullable_to_non_nullable
as SubscriptionModel,
  ));
}


}

/// @nodoc


class SubscribeError implements SubscriptionsState {
  const SubscribeError({required this.message});
  

 final  String message;

/// Create a copy of SubscriptionsState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SubscribeErrorCopyWith<SubscribeError> get copyWith => _$SubscribeErrorCopyWithImpl<SubscribeError>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SubscribeError&&(identical(other.message, message) || other.message == message));
}


@override
int get hashCode => Object.hash(runtimeType,message);

@override
String toString() {
  return 'SubscriptionsState.subscribeError(message: $message)';
}


}

/// @nodoc
abstract mixin class $SubscribeErrorCopyWith<$Res> implements $SubscriptionsStateCopyWith<$Res> {
  factory $SubscribeErrorCopyWith(SubscribeError value, $Res Function(SubscribeError) _then) = _$SubscribeErrorCopyWithImpl;
@useResult
$Res call({
 String message
});




}
/// @nodoc
class _$SubscribeErrorCopyWithImpl<$Res>
    implements $SubscribeErrorCopyWith<$Res> {
  _$SubscribeErrorCopyWithImpl(this._self, this._then);

  final SubscribeError _self;
  final $Res Function(SubscribeError) _then;

/// Create a copy of SubscriptionsState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? message = null,}) {
  return _then(SubscribeError(
message: null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class MyPlanLoading implements SubscriptionsState {
  const MyPlanLoading();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MyPlanLoading);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'SubscriptionsState.myPlanLoading()';
}


}




/// @nodoc


class MyPlanSuccess implements SubscriptionsState {
  const MyPlanSuccess({required this.subscription});
  

 final  SubscriptionModel subscription;

/// Create a copy of SubscriptionsState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MyPlanSuccessCopyWith<MyPlanSuccess> get copyWith => _$MyPlanSuccessCopyWithImpl<MyPlanSuccess>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MyPlanSuccess&&(identical(other.subscription, subscription) || other.subscription == subscription));
}


@override
int get hashCode => Object.hash(runtimeType,subscription);

@override
String toString() {
  return 'SubscriptionsState.myPlanSuccess(subscription: $subscription)';
}


}

/// @nodoc
abstract mixin class $MyPlanSuccessCopyWith<$Res> implements $SubscriptionsStateCopyWith<$Res> {
  factory $MyPlanSuccessCopyWith(MyPlanSuccess value, $Res Function(MyPlanSuccess) _then) = _$MyPlanSuccessCopyWithImpl;
@useResult
$Res call({
 SubscriptionModel subscription
});




}
/// @nodoc
class _$MyPlanSuccessCopyWithImpl<$Res>
    implements $MyPlanSuccessCopyWith<$Res> {
  _$MyPlanSuccessCopyWithImpl(this._self, this._then);

  final MyPlanSuccess _self;
  final $Res Function(MyPlanSuccess) _then;

/// Create a copy of SubscriptionsState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? subscription = null,}) {
  return _then(MyPlanSuccess(
subscription: null == subscription ? _self.subscription : subscription // ignore: cast_nullable_to_non_nullable
as SubscriptionModel,
  ));
}


}

/// @nodoc


class MyPlanError implements SubscriptionsState {
  const MyPlanError({required this.message});
  

 final  String message;

/// Create a copy of SubscriptionsState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MyPlanErrorCopyWith<MyPlanError> get copyWith => _$MyPlanErrorCopyWithImpl<MyPlanError>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MyPlanError&&(identical(other.message, message) || other.message == message));
}


@override
int get hashCode => Object.hash(runtimeType,message);

@override
String toString() {
  return 'SubscriptionsState.myPlanError(message: $message)';
}


}

/// @nodoc
abstract mixin class $MyPlanErrorCopyWith<$Res> implements $SubscriptionsStateCopyWith<$Res> {
  factory $MyPlanErrorCopyWith(MyPlanError value, $Res Function(MyPlanError) _then) = _$MyPlanErrorCopyWithImpl;
@useResult
$Res call({
 String message
});




}
/// @nodoc
class _$MyPlanErrorCopyWithImpl<$Res>
    implements $MyPlanErrorCopyWith<$Res> {
  _$MyPlanErrorCopyWithImpl(this._self, this._then);

  final MyPlanError _self;
  final $Res Function(MyPlanError) _then;

/// Create a copy of SubscriptionsState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? message = null,}) {
  return _then(MyPlanError(
message: null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
