// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'chat_requests_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$ChatRequestsState {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ChatRequestsState);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'ChatRequestsState()';
}


}

/// @nodoc
class $ChatRequestsStateCopyWith<$Res>  {
$ChatRequestsStateCopyWith(ChatRequestsState _, $Res Function(ChatRequestsState) __);
}


/// Adds pattern-matching-related methods to [ChatRequestsState].
extension ChatRequestsStatePatterns on ChatRequestsState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( ChatRequestsInitial value)?  initial,TResult Function( ChatRequestsLoading value)?  loading,TResult Function( ChatRequestsLoaded value)?  loaded,TResult Function( ChatRequestsError value)?  error,required TResult orElse(),}){
final _that = this;
switch (_that) {
case ChatRequestsInitial() when initial != null:
return initial(_that);case ChatRequestsLoading() when loading != null:
return loading(_that);case ChatRequestsLoaded() when loaded != null:
return loaded(_that);case ChatRequestsError() when error != null:
return error(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( ChatRequestsInitial value)  initial,required TResult Function( ChatRequestsLoading value)  loading,required TResult Function( ChatRequestsLoaded value)  loaded,required TResult Function( ChatRequestsError value)  error,}){
final _that = this;
switch (_that) {
case ChatRequestsInitial():
return initial(_that);case ChatRequestsLoading():
return loading(_that);case ChatRequestsLoaded():
return loaded(_that);case ChatRequestsError():
return error(_that);case _:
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( ChatRequestsInitial value)?  initial,TResult? Function( ChatRequestsLoading value)?  loading,TResult? Function( ChatRequestsLoaded value)?  loaded,TResult? Function( ChatRequestsError value)?  error,}){
final _that = this;
switch (_that) {
case ChatRequestsInitial() when initial != null:
return initial(_that);case ChatRequestsLoading() when loading != null:
return loading(_that);case ChatRequestsLoaded() when loaded != null:
return loaded(_that);case ChatRequestsError() when error != null:
return error(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  initial,TResult Function()?  loading,TResult Function( List<ChatRequestModel> requests,  String searchQuery,  ChatRequestStatus? statusFilter)?  loaded,TResult Function( String message)?  error,required TResult orElse(),}) {final _that = this;
switch (_that) {
case ChatRequestsInitial() when initial != null:
return initial();case ChatRequestsLoading() when loading != null:
return loading();case ChatRequestsLoaded() when loaded != null:
return loaded(_that.requests,_that.searchQuery,_that.statusFilter);case ChatRequestsError() when error != null:
return error(_that.message);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  initial,required TResult Function()  loading,required TResult Function( List<ChatRequestModel> requests,  String searchQuery,  ChatRequestStatus? statusFilter)  loaded,required TResult Function( String message)  error,}) {final _that = this;
switch (_that) {
case ChatRequestsInitial():
return initial();case ChatRequestsLoading():
return loading();case ChatRequestsLoaded():
return loaded(_that.requests,_that.searchQuery,_that.statusFilter);case ChatRequestsError():
return error(_that.message);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  initial,TResult? Function()?  loading,TResult? Function( List<ChatRequestModel> requests,  String searchQuery,  ChatRequestStatus? statusFilter)?  loaded,TResult? Function( String message)?  error,}) {final _that = this;
switch (_that) {
case ChatRequestsInitial() when initial != null:
return initial();case ChatRequestsLoading() when loading != null:
return loading();case ChatRequestsLoaded() when loaded != null:
return loaded(_that.requests,_that.searchQuery,_that.statusFilter);case ChatRequestsError() when error != null:
return error(_that.message);case _:
  return null;

}
}

}

/// @nodoc


class ChatRequestsInitial implements ChatRequestsState {
  const ChatRequestsInitial();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ChatRequestsInitial);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'ChatRequestsState.initial()';
}


}




/// @nodoc


class ChatRequestsLoading implements ChatRequestsState {
  const ChatRequestsLoading();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ChatRequestsLoading);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'ChatRequestsState.loading()';
}


}




/// @nodoc


class ChatRequestsLoaded implements ChatRequestsState {
  const ChatRequestsLoaded({required final  List<ChatRequestModel> requests, required this.searchQuery, required this.statusFilter}): _requests = requests;
  

 final  List<ChatRequestModel> _requests;
 List<ChatRequestModel> get requests {
  if (_requests is EqualUnmodifiableListView) return _requests;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_requests);
}

 final  String searchQuery;
 final  ChatRequestStatus? statusFilter;

/// Create a copy of ChatRequestsState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ChatRequestsLoadedCopyWith<ChatRequestsLoaded> get copyWith => _$ChatRequestsLoadedCopyWithImpl<ChatRequestsLoaded>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ChatRequestsLoaded&&const DeepCollectionEquality().equals(other._requests, _requests)&&(identical(other.searchQuery, searchQuery) || other.searchQuery == searchQuery)&&(identical(other.statusFilter, statusFilter) || other.statusFilter == statusFilter));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_requests),searchQuery,statusFilter);

@override
String toString() {
  return 'ChatRequestsState.loaded(requests: $requests, searchQuery: $searchQuery, statusFilter: $statusFilter)';
}


}

/// @nodoc
abstract mixin class $ChatRequestsLoadedCopyWith<$Res> implements $ChatRequestsStateCopyWith<$Res> {
  factory $ChatRequestsLoadedCopyWith(ChatRequestsLoaded value, $Res Function(ChatRequestsLoaded) _then) = _$ChatRequestsLoadedCopyWithImpl;
@useResult
$Res call({
 List<ChatRequestModel> requests, String searchQuery, ChatRequestStatus? statusFilter
});




}
/// @nodoc
class _$ChatRequestsLoadedCopyWithImpl<$Res>
    implements $ChatRequestsLoadedCopyWith<$Res> {
  _$ChatRequestsLoadedCopyWithImpl(this._self, this._then);

  final ChatRequestsLoaded _self;
  final $Res Function(ChatRequestsLoaded) _then;

/// Create a copy of ChatRequestsState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? requests = null,Object? searchQuery = null,Object? statusFilter = freezed,}) {
  return _then(ChatRequestsLoaded(
requests: null == requests ? _self._requests : requests // ignore: cast_nullable_to_non_nullable
as List<ChatRequestModel>,searchQuery: null == searchQuery ? _self.searchQuery : searchQuery // ignore: cast_nullable_to_non_nullable
as String,statusFilter: freezed == statusFilter ? _self.statusFilter : statusFilter // ignore: cast_nullable_to_non_nullable
as ChatRequestStatus?,
  ));
}


}

/// @nodoc


class ChatRequestsError implements ChatRequestsState {
  const ChatRequestsError({required this.message});
  

 final  String message;

/// Create a copy of ChatRequestsState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ChatRequestsErrorCopyWith<ChatRequestsError> get copyWith => _$ChatRequestsErrorCopyWithImpl<ChatRequestsError>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ChatRequestsError&&(identical(other.message, message) || other.message == message));
}


@override
int get hashCode => Object.hash(runtimeType,message);

@override
String toString() {
  return 'ChatRequestsState.error(message: $message)';
}


}

/// @nodoc
abstract mixin class $ChatRequestsErrorCopyWith<$Res> implements $ChatRequestsStateCopyWith<$Res> {
  factory $ChatRequestsErrorCopyWith(ChatRequestsError value, $Res Function(ChatRequestsError) _then) = _$ChatRequestsErrorCopyWithImpl;
@useResult
$Res call({
 String message
});




}
/// @nodoc
class _$ChatRequestsErrorCopyWithImpl<$Res>
    implements $ChatRequestsErrorCopyWith<$Res> {
  _$ChatRequestsErrorCopyWithImpl(this._self, this._then);

  final ChatRequestsError _self;
  final $Res Function(ChatRequestsError) _then;

/// Create a copy of ChatRequestsState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? message = null,}) {
  return _then(ChatRequestsError(
message: null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
