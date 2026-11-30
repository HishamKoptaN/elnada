// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'customer_account_entity.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$AccountEntryEntity {

 int get id; String get type; DateTime get date; int get amount; int get balanceAfter; String? get description;
/// Create a copy of AccountEntryEntity
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AccountEntryEntityCopyWith<AccountEntryEntity> get copyWith => _$AccountEntryEntityCopyWithImpl<AccountEntryEntity>(this as AccountEntryEntity, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AccountEntryEntity&&(identical(other.id, id) || other.id == id)&&(identical(other.type, type) || other.type == type)&&(identical(other.date, date) || other.date == date)&&(identical(other.amount, amount) || other.amount == amount)&&(identical(other.balanceAfter, balanceAfter) || other.balanceAfter == balanceAfter)&&(identical(other.description, description) || other.description == description));
}


@override
int get hashCode => Object.hash(runtimeType,id,type,date,amount,balanceAfter,description);

@override
String toString() {
  return 'AccountEntryEntity(id: $id, type: $type, date: $date, amount: $amount, balanceAfter: $balanceAfter, description: $description)';
}


}

/// @nodoc
abstract mixin class $AccountEntryEntityCopyWith<$Res>  {
  factory $AccountEntryEntityCopyWith(AccountEntryEntity value, $Res Function(AccountEntryEntity) _then) = _$AccountEntryEntityCopyWithImpl;
@useResult
$Res call({
 int id, String type, DateTime date, int amount, int balanceAfter, String? description
});




}
/// @nodoc
class _$AccountEntryEntityCopyWithImpl<$Res>
    implements $AccountEntryEntityCopyWith<$Res> {
  _$AccountEntryEntityCopyWithImpl(this._self, this._then);

  final AccountEntryEntity _self;
  final $Res Function(AccountEntryEntity) _then;

/// Create a copy of AccountEntryEntity
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? type = null,Object? date = null,Object? amount = null,Object? balanceAfter = null,Object? description = freezed,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as String,date: null == date ? _self.date : date // ignore: cast_nullable_to_non_nullable
as DateTime,amount: null == amount ? _self.amount : amount // ignore: cast_nullable_to_non_nullable
as int,balanceAfter: null == balanceAfter ? _self.balanceAfter : balanceAfter // ignore: cast_nullable_to_non_nullable
as int,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [AccountEntryEntity].
extension AccountEntryEntityPatterns on AccountEntryEntity {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AccountEntryEntity value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AccountEntryEntity() when $default != null:
return $default(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AccountEntryEntity value)  $default,){
final _that = this;
switch (_that) {
case _AccountEntryEntity():
return $default(_that);case _:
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AccountEntryEntity value)?  $default,){
final _that = this;
switch (_that) {
case _AccountEntryEntity() when $default != null:
return $default(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id,  String type,  DateTime date,  int amount,  int balanceAfter,  String? description)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AccountEntryEntity() when $default != null:
return $default(_that.id,_that.type,_that.date,_that.amount,_that.balanceAfter,_that.description);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id,  String type,  DateTime date,  int amount,  int balanceAfter,  String? description)  $default,) {final _that = this;
switch (_that) {
case _AccountEntryEntity():
return $default(_that.id,_that.type,_that.date,_that.amount,_that.balanceAfter,_that.description);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id,  String type,  DateTime date,  int amount,  int balanceAfter,  String? description)?  $default,) {final _that = this;
switch (_that) {
case _AccountEntryEntity() when $default != null:
return $default(_that.id,_that.type,_that.date,_that.amount,_that.balanceAfter,_that.description);case _:
  return null;

}
}

}

/// @nodoc


class _AccountEntryEntity implements AccountEntryEntity {
  const _AccountEntryEntity({required this.id, required this.type, required this.date, required this.amount, required this.balanceAfter, this.description});
  

@override final  int id;
@override final  String type;
@override final  DateTime date;
@override final  int amount;
@override final  int balanceAfter;
@override final  String? description;

/// Create a copy of AccountEntryEntity
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AccountEntryEntityCopyWith<_AccountEntryEntity> get copyWith => __$AccountEntryEntityCopyWithImpl<_AccountEntryEntity>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _AccountEntryEntity&&(identical(other.id, id) || other.id == id)&&(identical(other.type, type) || other.type == type)&&(identical(other.date, date) || other.date == date)&&(identical(other.amount, amount) || other.amount == amount)&&(identical(other.balanceAfter, balanceAfter) || other.balanceAfter == balanceAfter)&&(identical(other.description, description) || other.description == description));
}


@override
int get hashCode => Object.hash(runtimeType,id,type,date,amount,balanceAfter,description);

@override
String toString() {
  return 'AccountEntryEntity(id: $id, type: $type, date: $date, amount: $amount, balanceAfter: $balanceAfter, description: $description)';
}


}

/// @nodoc
abstract mixin class _$AccountEntryEntityCopyWith<$Res> implements $AccountEntryEntityCopyWith<$Res> {
  factory _$AccountEntryEntityCopyWith(_AccountEntryEntity value, $Res Function(_AccountEntryEntity) _then) = __$AccountEntryEntityCopyWithImpl;
@override @useResult
$Res call({
 int id, String type, DateTime date, int amount, int balanceAfter, String? description
});




}
/// @nodoc
class __$AccountEntryEntityCopyWithImpl<$Res>
    implements _$AccountEntryEntityCopyWith<$Res> {
  __$AccountEntryEntityCopyWithImpl(this._self, this._then);

  final _AccountEntryEntity _self;
  final $Res Function(_AccountEntryEntity) _then;

/// Create a copy of AccountEntryEntity
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? type = null,Object? date = null,Object? amount = null,Object? balanceAfter = null,Object? description = freezed,}) {
  return _then(_AccountEntryEntity(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as String,date: null == date ? _self.date : date // ignore: cast_nullable_to_non_nullable
as DateTime,amount: null == amount ? _self.amount : amount // ignore: cast_nullable_to_non_nullable
as int,balanceAfter: null == balanceAfter ? _self.balanceAfter : balanceAfter // ignore: cast_nullable_to_non_nullable
as int,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

/// @nodoc
mixin _$CustomerAccountEntity {

 int get customerId; List<AccountEntryEntity> get entries; int get netBalance; int get totalSales; int get totalPayments;
/// Create a copy of CustomerAccountEntity
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CustomerAccountEntityCopyWith<CustomerAccountEntity> get copyWith => _$CustomerAccountEntityCopyWithImpl<CustomerAccountEntity>(this as CustomerAccountEntity, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CustomerAccountEntity&&(identical(other.customerId, customerId) || other.customerId == customerId)&&const DeepCollectionEquality().equals(other.entries, entries)&&(identical(other.netBalance, netBalance) || other.netBalance == netBalance)&&(identical(other.totalSales, totalSales) || other.totalSales == totalSales)&&(identical(other.totalPayments, totalPayments) || other.totalPayments == totalPayments));
}


@override
int get hashCode => Object.hash(runtimeType,customerId,const DeepCollectionEquality().hash(entries),netBalance,totalSales,totalPayments);

@override
String toString() {
  return 'CustomerAccountEntity(customerId: $customerId, entries: $entries, netBalance: $netBalance, totalSales: $totalSales, totalPayments: $totalPayments)';
}


}

/// @nodoc
abstract mixin class $CustomerAccountEntityCopyWith<$Res>  {
  factory $CustomerAccountEntityCopyWith(CustomerAccountEntity value, $Res Function(CustomerAccountEntity) _then) = _$CustomerAccountEntityCopyWithImpl;
@useResult
$Res call({
 int customerId, List<AccountEntryEntity> entries, int netBalance, int totalSales, int totalPayments
});




}
/// @nodoc
class _$CustomerAccountEntityCopyWithImpl<$Res>
    implements $CustomerAccountEntityCopyWith<$Res> {
  _$CustomerAccountEntityCopyWithImpl(this._self, this._then);

  final CustomerAccountEntity _self;
  final $Res Function(CustomerAccountEntity) _then;

/// Create a copy of CustomerAccountEntity
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? customerId = null,Object? entries = null,Object? netBalance = null,Object? totalSales = null,Object? totalPayments = null,}) {
  return _then(_self.copyWith(
customerId: null == customerId ? _self.customerId : customerId // ignore: cast_nullable_to_non_nullable
as int,entries: null == entries ? _self.entries : entries // ignore: cast_nullable_to_non_nullable
as List<AccountEntryEntity>,netBalance: null == netBalance ? _self.netBalance : netBalance // ignore: cast_nullable_to_non_nullable
as int,totalSales: null == totalSales ? _self.totalSales : totalSales // ignore: cast_nullable_to_non_nullable
as int,totalPayments: null == totalPayments ? _self.totalPayments : totalPayments // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [CustomerAccountEntity].
extension CustomerAccountEntityPatterns on CustomerAccountEntity {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CustomerAccountEntity value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CustomerAccountEntity() when $default != null:
return $default(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CustomerAccountEntity value)  $default,){
final _that = this;
switch (_that) {
case _CustomerAccountEntity():
return $default(_that);case _:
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CustomerAccountEntity value)?  $default,){
final _that = this;
switch (_that) {
case _CustomerAccountEntity() when $default != null:
return $default(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int customerId,  List<AccountEntryEntity> entries,  int netBalance,  int totalSales,  int totalPayments)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CustomerAccountEntity() when $default != null:
return $default(_that.customerId,_that.entries,_that.netBalance,_that.totalSales,_that.totalPayments);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int customerId,  List<AccountEntryEntity> entries,  int netBalance,  int totalSales,  int totalPayments)  $default,) {final _that = this;
switch (_that) {
case _CustomerAccountEntity():
return $default(_that.customerId,_that.entries,_that.netBalance,_that.totalSales,_that.totalPayments);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int customerId,  List<AccountEntryEntity> entries,  int netBalance,  int totalSales,  int totalPayments)?  $default,) {final _that = this;
switch (_that) {
case _CustomerAccountEntity() when $default != null:
return $default(_that.customerId,_that.entries,_that.netBalance,_that.totalSales,_that.totalPayments);case _:
  return null;

}
}

}

/// @nodoc


class _CustomerAccountEntity implements CustomerAccountEntity {
  const _CustomerAccountEntity({required this.customerId, required final  List<AccountEntryEntity> entries, required this.netBalance, required this.totalSales, required this.totalPayments}): _entries = entries;
  

@override final  int customerId;
 final  List<AccountEntryEntity> _entries;
@override List<AccountEntryEntity> get entries {
  if (_entries is EqualUnmodifiableListView) return _entries;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_entries);
}

@override final  int netBalance;
@override final  int totalSales;
@override final  int totalPayments;

/// Create a copy of CustomerAccountEntity
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CustomerAccountEntityCopyWith<_CustomerAccountEntity> get copyWith => __$CustomerAccountEntityCopyWithImpl<_CustomerAccountEntity>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _CustomerAccountEntity&&(identical(other.customerId, customerId) || other.customerId == customerId)&&const DeepCollectionEquality().equals(other._entries, _entries)&&(identical(other.netBalance, netBalance) || other.netBalance == netBalance)&&(identical(other.totalSales, totalSales) || other.totalSales == totalSales)&&(identical(other.totalPayments, totalPayments) || other.totalPayments == totalPayments));
}


@override
int get hashCode => Object.hash(runtimeType,customerId,const DeepCollectionEquality().hash(_entries),netBalance,totalSales,totalPayments);

@override
String toString() {
  return 'CustomerAccountEntity(customerId: $customerId, entries: $entries, netBalance: $netBalance, totalSales: $totalSales, totalPayments: $totalPayments)';
}


}

/// @nodoc
abstract mixin class _$CustomerAccountEntityCopyWith<$Res> implements $CustomerAccountEntityCopyWith<$Res> {
  factory _$CustomerAccountEntityCopyWith(_CustomerAccountEntity value, $Res Function(_CustomerAccountEntity) _then) = __$CustomerAccountEntityCopyWithImpl;
@override @useResult
$Res call({
 int customerId, List<AccountEntryEntity> entries, int netBalance, int totalSales, int totalPayments
});




}
/// @nodoc
class __$CustomerAccountEntityCopyWithImpl<$Res>
    implements _$CustomerAccountEntityCopyWith<$Res> {
  __$CustomerAccountEntityCopyWithImpl(this._self, this._then);

  final _CustomerAccountEntity _self;
  final $Res Function(_CustomerAccountEntity) _then;

/// Create a copy of CustomerAccountEntity
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? customerId = null,Object? entries = null,Object? netBalance = null,Object? totalSales = null,Object? totalPayments = null,}) {
  return _then(_CustomerAccountEntity(
customerId: null == customerId ? _self.customerId : customerId // ignore: cast_nullable_to_non_nullable
as int,entries: null == entries ? _self._entries : entries // ignore: cast_nullable_to_non_nullable
as List<AccountEntryEntity>,netBalance: null == netBalance ? _self.netBalance : netBalance // ignore: cast_nullable_to_non_nullable
as int,totalSales: null == totalSales ? _self.totalSales : totalSales // ignore: cast_nullable_to_non_nullable
as int,totalPayments: null == totalPayments ? _self.totalPayments : totalPayments // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

// dart format on
