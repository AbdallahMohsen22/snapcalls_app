// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'contact_categories_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$ContactCategoriesState {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ContactCategoriesState);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'ContactCategoriesState()';
}


}

/// @nodoc
class $ContactCategoriesStateCopyWith<$Res>  {
$ContactCategoriesStateCopyWith(ContactCategoriesState _, $Res Function(ContactCategoriesState) __);
}


/// Adds pattern-matching-related methods to [ContactCategoriesState].
extension ContactCategoriesStatePatterns on ContactCategoriesState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( ContactCategoriesInitial value)?  initial,TResult Function( ContactCategoriesLoading value)?  loading,TResult Function( ContactCategoriesLoaded value)?  loaded,TResult Function( ContactCategoriesError value)?  error,TResult Function( AddCategoryLoading value)?  addLoading,TResult Function( AddCategorySuccess value)?  addSuccess,TResult Function( AddCategoryError value)?  addError,required TResult orElse(),}){
final _that = this;
switch (_that) {
case ContactCategoriesInitial() when initial != null:
return initial(_that);case ContactCategoriesLoading() when loading != null:
return loading(_that);case ContactCategoriesLoaded() when loaded != null:
return loaded(_that);case ContactCategoriesError() when error != null:
return error(_that);case AddCategoryLoading() when addLoading != null:
return addLoading(_that);case AddCategorySuccess() when addSuccess != null:
return addSuccess(_that);case AddCategoryError() when addError != null:
return addError(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( ContactCategoriesInitial value)  initial,required TResult Function( ContactCategoriesLoading value)  loading,required TResult Function( ContactCategoriesLoaded value)  loaded,required TResult Function( ContactCategoriesError value)  error,required TResult Function( AddCategoryLoading value)  addLoading,required TResult Function( AddCategorySuccess value)  addSuccess,required TResult Function( AddCategoryError value)  addError,}){
final _that = this;
switch (_that) {
case ContactCategoriesInitial():
return initial(_that);case ContactCategoriesLoading():
return loading(_that);case ContactCategoriesLoaded():
return loaded(_that);case ContactCategoriesError():
return error(_that);case AddCategoryLoading():
return addLoading(_that);case AddCategorySuccess():
return addSuccess(_that);case AddCategoryError():
return addError(_that);case _:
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( ContactCategoriesInitial value)?  initial,TResult? Function( ContactCategoriesLoading value)?  loading,TResult? Function( ContactCategoriesLoaded value)?  loaded,TResult? Function( ContactCategoriesError value)?  error,TResult? Function( AddCategoryLoading value)?  addLoading,TResult? Function( AddCategorySuccess value)?  addSuccess,TResult? Function( AddCategoryError value)?  addError,}){
final _that = this;
switch (_that) {
case ContactCategoriesInitial() when initial != null:
return initial(_that);case ContactCategoriesLoading() when loading != null:
return loading(_that);case ContactCategoriesLoaded() when loaded != null:
return loaded(_that);case ContactCategoriesError() when error != null:
return error(_that);case AddCategoryLoading() when addLoading != null:
return addLoading(_that);case AddCategorySuccess() when addSuccess != null:
return addSuccess(_that);case AddCategoryError() when addError != null:
return addError(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  initial,TResult Function()?  loading,TResult Function( List<ContactCategoriesResponseModel> categories)?  loaded,TResult Function( String message)?  error,TResult Function()?  addLoading,TResult Function()?  addSuccess,TResult Function( String message)?  addError,required TResult orElse(),}) {final _that = this;
switch (_that) {
case ContactCategoriesInitial() when initial != null:
return initial();case ContactCategoriesLoading() when loading != null:
return loading();case ContactCategoriesLoaded() when loaded != null:
return loaded(_that.categories);case ContactCategoriesError() when error != null:
return error(_that.message);case AddCategoryLoading() when addLoading != null:
return addLoading();case AddCategorySuccess() when addSuccess != null:
return addSuccess();case AddCategoryError() when addError != null:
return addError(_that.message);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  initial,required TResult Function()  loading,required TResult Function( List<ContactCategoriesResponseModel> categories)  loaded,required TResult Function( String message)  error,required TResult Function()  addLoading,required TResult Function()  addSuccess,required TResult Function( String message)  addError,}) {final _that = this;
switch (_that) {
case ContactCategoriesInitial():
return initial();case ContactCategoriesLoading():
return loading();case ContactCategoriesLoaded():
return loaded(_that.categories);case ContactCategoriesError():
return error(_that.message);case AddCategoryLoading():
return addLoading();case AddCategorySuccess():
return addSuccess();case AddCategoryError():
return addError(_that.message);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  initial,TResult? Function()?  loading,TResult? Function( List<ContactCategoriesResponseModel> categories)?  loaded,TResult? Function( String message)?  error,TResult? Function()?  addLoading,TResult? Function()?  addSuccess,TResult? Function( String message)?  addError,}) {final _that = this;
switch (_that) {
case ContactCategoriesInitial() when initial != null:
return initial();case ContactCategoriesLoading() when loading != null:
return loading();case ContactCategoriesLoaded() when loaded != null:
return loaded(_that.categories);case ContactCategoriesError() when error != null:
return error(_that.message);case AddCategoryLoading() when addLoading != null:
return addLoading();case AddCategorySuccess() when addSuccess != null:
return addSuccess();case AddCategoryError() when addError != null:
return addError(_that.message);case _:
  return null;

}
}

}

/// @nodoc


class ContactCategoriesInitial implements ContactCategoriesState {
  const ContactCategoriesInitial();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ContactCategoriesInitial);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'ContactCategoriesState.initial()';
}


}




/// @nodoc


class ContactCategoriesLoading implements ContactCategoriesState {
  const ContactCategoriesLoading();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ContactCategoriesLoading);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'ContactCategoriesState.loading()';
}


}




/// @nodoc


class ContactCategoriesLoaded implements ContactCategoriesState {
  const ContactCategoriesLoaded({required final  List<ContactCategoriesResponseModel> categories}): _categories = categories;
  

 final  List<ContactCategoriesResponseModel> _categories;
 List<ContactCategoriesResponseModel> get categories {
  if (_categories is EqualUnmodifiableListView) return _categories;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_categories);
}


/// Create a copy of ContactCategoriesState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ContactCategoriesLoadedCopyWith<ContactCategoriesLoaded> get copyWith => _$ContactCategoriesLoadedCopyWithImpl<ContactCategoriesLoaded>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ContactCategoriesLoaded&&const DeepCollectionEquality().equals(other._categories, _categories));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_categories));

@override
String toString() {
  return 'ContactCategoriesState.loaded(categories: $categories)';
}


}

/// @nodoc
abstract mixin class $ContactCategoriesLoadedCopyWith<$Res> implements $ContactCategoriesStateCopyWith<$Res> {
  factory $ContactCategoriesLoadedCopyWith(ContactCategoriesLoaded value, $Res Function(ContactCategoriesLoaded) _then) = _$ContactCategoriesLoadedCopyWithImpl;
@useResult
$Res call({
 List<ContactCategoriesResponseModel> categories
});




}
/// @nodoc
class _$ContactCategoriesLoadedCopyWithImpl<$Res>
    implements $ContactCategoriesLoadedCopyWith<$Res> {
  _$ContactCategoriesLoadedCopyWithImpl(this._self, this._then);

  final ContactCategoriesLoaded _self;
  final $Res Function(ContactCategoriesLoaded) _then;

/// Create a copy of ContactCategoriesState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? categories = null,}) {
  return _then(ContactCategoriesLoaded(
categories: null == categories ? _self._categories : categories // ignore: cast_nullable_to_non_nullable
as List<ContactCategoriesResponseModel>,
  ));
}


}

/// @nodoc


class ContactCategoriesError implements ContactCategoriesState {
  const ContactCategoriesError({required this.message});
  

 final  String message;

/// Create a copy of ContactCategoriesState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ContactCategoriesErrorCopyWith<ContactCategoriesError> get copyWith => _$ContactCategoriesErrorCopyWithImpl<ContactCategoriesError>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ContactCategoriesError&&(identical(other.message, message) || other.message == message));
}


@override
int get hashCode => Object.hash(runtimeType,message);

@override
String toString() {
  return 'ContactCategoriesState.error(message: $message)';
}


}

/// @nodoc
abstract mixin class $ContactCategoriesErrorCopyWith<$Res> implements $ContactCategoriesStateCopyWith<$Res> {
  factory $ContactCategoriesErrorCopyWith(ContactCategoriesError value, $Res Function(ContactCategoriesError) _then) = _$ContactCategoriesErrorCopyWithImpl;
@useResult
$Res call({
 String message
});




}
/// @nodoc
class _$ContactCategoriesErrorCopyWithImpl<$Res>
    implements $ContactCategoriesErrorCopyWith<$Res> {
  _$ContactCategoriesErrorCopyWithImpl(this._self, this._then);

  final ContactCategoriesError _self;
  final $Res Function(ContactCategoriesError) _then;

/// Create a copy of ContactCategoriesState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? message = null,}) {
  return _then(ContactCategoriesError(
message: null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class AddCategoryLoading implements ContactCategoriesState {
  const AddCategoryLoading();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AddCategoryLoading);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'ContactCategoriesState.addLoading()';
}


}




/// @nodoc


class AddCategorySuccess implements ContactCategoriesState {
  const AddCategorySuccess();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AddCategorySuccess);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'ContactCategoriesState.addSuccess()';
}


}




/// @nodoc


class AddCategoryError implements ContactCategoriesState {
  const AddCategoryError({required this.message});
  

 final  String message;

/// Create a copy of ContactCategoriesState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AddCategoryErrorCopyWith<AddCategoryError> get copyWith => _$AddCategoryErrorCopyWithImpl<AddCategoryError>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AddCategoryError&&(identical(other.message, message) || other.message == message));
}


@override
int get hashCode => Object.hash(runtimeType,message);

@override
String toString() {
  return 'ContactCategoriesState.addError(message: $message)';
}


}

/// @nodoc
abstract mixin class $AddCategoryErrorCopyWith<$Res> implements $ContactCategoriesStateCopyWith<$Res> {
  factory $AddCategoryErrorCopyWith(AddCategoryError value, $Res Function(AddCategoryError) _then) = _$AddCategoryErrorCopyWithImpl;
@useResult
$Res call({
 String message
});




}
/// @nodoc
class _$AddCategoryErrorCopyWithImpl<$Res>
    implements $AddCategoryErrorCopyWith<$Res> {
  _$AddCategoryErrorCopyWithImpl(this._self, this._then);

  final AddCategoryError _self;
  final $Res Function(AddCategoryError) _then;

/// Create a copy of ContactCategoriesState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? message = null,}) {
  return _then(AddCategoryError(
message: null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
