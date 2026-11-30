// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'spot.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$Spot {

 String get id; String get title; String get description; SpotCategory get category; String get address; GeoPosition get position; String get authorId; String get authorName; DateTime get createdAt; List<String> get photoUrls; List<String> get tags;/// Somme et nombre des notes, tenus à jour par une Cloud Function
/// (jamais par le client) à chaque ajout/modification d'avis.
 int get ratingSum; int get ratingCount;/// Compteurs dénormalisés, eux aussi maintenus par Cloud Functions :
/// le feed les affiche sans compter les documents à chaque carte.
 int get favoriteCount; int get commentCount;
/// Create a copy of Spot
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SpotCopyWith<Spot> get copyWith => _$SpotCopyWithImpl<Spot>(this as Spot, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as Spot;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Spot&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.title, _this.title) || other.title == _this.title)&&(identical(other.description, _this.description) || other.description == _this.description)&&(identical(other.category, _this.category) || other.category == _this.category)&&(identical(other.address, _this.address) || other.address == _this.address)&&(identical(other.position, _this.position) || other.position == _this.position)&&(identical(other.authorId, _this.authorId) || other.authorId == _this.authorId)&&(identical(other.authorName, _this.authorName) || other.authorName == _this.authorName)&&(identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt)&&const DeepCollectionEquality().equals(other.photoUrls, _this.photoUrls)&&const DeepCollectionEquality().equals(other.tags, _this.tags)&&(identical(other.ratingSum, _this.ratingSum) || other.ratingSum == _this.ratingSum)&&(identical(other.ratingCount, _this.ratingCount) || other.ratingCount == _this.ratingCount)&&(identical(other.favoriteCount, _this.favoriteCount) || other.favoriteCount == _this.favoriteCount)&&(identical(other.commentCount, _this.commentCount) || other.commentCount == _this.commentCount));
}


@override
int get hashCode {
  final _this = this as Spot;
  return Object.hash(runtimeType,_this.id,_this.title,_this.description,_this.category,_this.address,_this.position,_this.authorId,_this.authorName,_this.createdAt,const DeepCollectionEquality().hash(_this.photoUrls),const DeepCollectionEquality().hash(_this.tags),_this.ratingSum,_this.ratingCount,_this.favoriteCount,_this.commentCount);
}

@override
String toString() {
  final _this = this as Spot;
  return 'Spot(id: ${_this.id}, title: ${_this.title}, description: ${_this.description}, category: ${_this.category}, address: ${_this.address}, position: ${_this.position}, authorId: ${_this.authorId}, authorName: ${_this.authorName}, createdAt: ${_this.createdAt}, photoUrls: ${_this.photoUrls}, tags: ${_this.tags}, ratingSum: ${_this.ratingSum}, ratingCount: ${_this.ratingCount}, favoriteCount: ${_this.favoriteCount}, commentCount: ${_this.commentCount})';
}


}

/// @nodoc
abstract mixin class $SpotCopyWith<$Res>  {
  factory $SpotCopyWith(Spot value, $Res Function(Spot) _then) = _$SpotCopyWithImpl;
@useResult
$Res call({
 String id, String title, String description, SpotCategory category, String address, GeoPosition position, String authorId, String authorName, DateTime createdAt, List<String> photoUrls, List<String> tags, int ratingSum, int ratingCount, int favoriteCount, int commentCount
});


$GeoPositionCopyWith<$Res> get position;

}
/// @nodoc
class _$SpotCopyWithImpl<$Res>
    implements $SpotCopyWith<$Res> {
  _$SpotCopyWithImpl(this._self, this._then);

  final Spot _self;
  final $Res Function(Spot) _then;

/// Create a copy of Spot
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? title = null,Object? description = null,Object? category = null,Object? address = null,Object? position = null,Object? authorId = null,Object? authorName = null,Object? createdAt = null,Object? photoUrls = null,Object? tags = null,Object? ratingSum = null,Object? ratingCount = null,Object? favoriteCount = null,Object? commentCount = null,}) {
  return _then(Spot(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,category: null == category ? _self.category : category // ignore: cast_nullable_to_non_nullable
as SpotCategory,address: null == address ? _self.address : address // ignore: cast_nullable_to_non_nullable
as String,position: null == position ? _self.position : position // ignore: cast_nullable_to_non_nullable
as GeoPosition,authorId: null == authorId ? _self.authorId : authorId // ignore: cast_nullable_to_non_nullable
as String,authorName: null == authorName ? _self.authorName : authorName // ignore: cast_nullable_to_non_nullable
as String,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,photoUrls: null == photoUrls ? _self.photoUrls : photoUrls // ignore: cast_nullable_to_non_nullable
as List<String>,tags: null == tags ? _self.tags : tags // ignore: cast_nullable_to_non_nullable
as List<String>,ratingSum: null == ratingSum ? _self.ratingSum : ratingSum // ignore: cast_nullable_to_non_nullable
as int,ratingCount: null == ratingCount ? _self.ratingCount : ratingCount // ignore: cast_nullable_to_non_nullable
as int,favoriteCount: null == favoriteCount ? _self.favoriteCount : favoriteCount // ignore: cast_nullable_to_non_nullable
as int,commentCount: null == commentCount ? _self.commentCount : commentCount // ignore: cast_nullable_to_non_nullable
as int,
  ));
}
/// Create a copy of Spot
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$GeoPositionCopyWith<$Res> get position {
  
  return $GeoPositionCopyWith<$Res>(_self.position, (value) {
    return _then(_self.copyWith(position: value));
  });
}
}


/// Adds pattern-matching-related methods to [Spot].
extension SpotPatterns on Spot {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Spot value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Spot() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Spot value)  $default,){
final _that = this;
switch (_that) {
case _Spot():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Spot value)?  $default,){
final _that = this;
switch (_that) {
case _Spot() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String title,  String description,  SpotCategory category,  String address,  GeoPosition position,  String authorId,  String authorName,  DateTime createdAt,  List<String> photoUrls,  List<String> tags,  int ratingSum,  int ratingCount,  int favoriteCount,  int commentCount)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Spot() when $default != null:
return $default(_that.id,_that.title,_that.description,_that.category,_that.address,_that.position,_that.authorId,_that.authorName,_that.createdAt,_that.photoUrls,_that.tags,_that.ratingSum,_that.ratingCount,_that.favoriteCount,_that.commentCount);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String title,  String description,  SpotCategory category,  String address,  GeoPosition position,  String authorId,  String authorName,  DateTime createdAt,  List<String> photoUrls,  List<String> tags,  int ratingSum,  int ratingCount,  int favoriteCount,  int commentCount)  $default,) {final _that = this;
switch (_that) {
case _Spot():
return $default(_that.id,_that.title,_that.description,_that.category,_that.address,_that.position,_that.authorId,_that.authorName,_that.createdAt,_that.photoUrls,_that.tags,_that.ratingSum,_that.ratingCount,_that.favoriteCount,_that.commentCount);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String title,  String description,  SpotCategory category,  String address,  GeoPosition position,  String authorId,  String authorName,  DateTime createdAt,  List<String> photoUrls,  List<String> tags,  int ratingSum,  int ratingCount,  int favoriteCount,  int commentCount)?  $default,) {final _that = this;
switch (_that) {
case _Spot() when $default != null:
return $default(_that.id,_that.title,_that.description,_that.category,_that.address,_that.position,_that.authorId,_that.authorName,_that.createdAt,_that.photoUrls,_that.tags,_that.ratingSum,_that.ratingCount,_that.favoriteCount,_that.commentCount);case _:
  return null;

}
}

}

/// @nodoc


class _Spot extends Spot {
  const _Spot({required this.id, required this.title, required this.description, required this.category, required this.address, required this.position, required this.authorId, required this.authorName, required this.createdAt,  List<String> photoUrls = const <String>[],  List<String> tags = const <String>[], this.ratingSum = 0, this.ratingCount = 0, this.favoriteCount = 0, this.commentCount = 0}): _photoUrls = photoUrls,_tags = tags,super._();
  

@override final  String id;
@override final  String title;
@override final  String description;
@override final  SpotCategory category;
@override final  String address;
@override final  GeoPosition position;
@override final  String authorId;
@override final  String authorName;
@override final  DateTime createdAt;
 final  List<String> _photoUrls;
@override@JsonKey() List<String> get photoUrls {
  if (_photoUrls is EqualUnmodifiableListView) return _photoUrls;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_photoUrls);
}

 final  List<String> _tags;
@override@JsonKey() List<String> get tags {
  if (_tags is EqualUnmodifiableListView) return _tags;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_tags);
}

/// Somme et nombre des notes, tenus à jour par une Cloud Function
/// (jamais par le client) à chaque ajout/modification d'avis.
@override@JsonKey() final  int ratingSum;
@override@JsonKey() final  int ratingCount;
/// Compteurs dénormalisés, eux aussi maintenus par Cloud Functions :
/// le feed les affiche sans compter les documents à chaque carte.
@override@JsonKey() final  int favoriteCount;
@override@JsonKey() final  int commentCount;

/// Create a copy of Spot
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SpotCopyWith<_Spot> get copyWith => __$SpotCopyWithImpl<_Spot>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Spot&&(identical(other.id, id) || other.id == id)&&(identical(other.title, title) || other.title == title)&&(identical(other.description, description) || other.description == description)&&(identical(other.category, category) || other.category == category)&&(identical(other.address, address) || other.address == address)&&(identical(other.position, position) || other.position == position)&&(identical(other.authorId, authorId) || other.authorId == authorId)&&(identical(other.authorName, authorName) || other.authorName == authorName)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&const DeepCollectionEquality().equals(other.photoUrls, _photoUrls)&&const DeepCollectionEquality().equals(other.tags, _tags)&&(identical(other.ratingSum, ratingSum) || other.ratingSum == ratingSum)&&(identical(other.ratingCount, ratingCount) || other.ratingCount == ratingCount)&&(identical(other.favoriteCount, favoriteCount) || other.favoriteCount == favoriteCount)&&(identical(other.commentCount, commentCount) || other.commentCount == commentCount));
}


@override
int get hashCode {
    return Object.hash(runtimeType,id,title,description,category,address,position,authorId,authorName,createdAt,const DeepCollectionEquality().hash(_photoUrls),const DeepCollectionEquality().hash(_tags),ratingSum,ratingCount,favoriteCount,commentCount);
}

@override
String toString() {
    return 'Spot(id: $id, title: $title, description: $description, category: $category, address: $address, position: $position, authorId: $authorId, authorName: $authorName, createdAt: $createdAt, photoUrls: $photoUrls, tags: $tags, ratingSum: $ratingSum, ratingCount: $ratingCount, favoriteCount: $favoriteCount, commentCount: $commentCount)';
}


}

/// @nodoc
abstract mixin class _$SpotCopyWith<$Res> implements $SpotCopyWith<$Res> {
  factory _$SpotCopyWith(_Spot value, $Res Function(_Spot) _then) = __$SpotCopyWithImpl;
@override @useResult
$Res call({
 String id, String title, String description, SpotCategory category, String address, GeoPosition position, String authorId, String authorName, DateTime createdAt, List<String> photoUrls, List<String> tags, int ratingSum, int ratingCount, int favoriteCount, int commentCount
});


@override $GeoPositionCopyWith<$Res> get position;

}
/// @nodoc
class __$SpotCopyWithImpl<$Res>
    implements _$SpotCopyWith<$Res> {
  __$SpotCopyWithImpl(this._self, this._then);

  final _Spot _self;
  final $Res Function(_Spot) _then;

/// Create a copy of Spot
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? title = null,Object? description = null,Object? category = null,Object? address = null,Object? position = null,Object? authorId = null,Object? authorName = null,Object? createdAt = null,Object? photoUrls = null,Object? tags = null,Object? ratingSum = null,Object? ratingCount = null,Object? favoriteCount = null,Object? commentCount = null,}) {
  return _then(_Spot(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,category: null == category ? _self.category : category // ignore: cast_nullable_to_non_nullable
as SpotCategory,address: null == address ? _self.address : address // ignore: cast_nullable_to_non_nullable
as String,position: null == position ? _self.position : position // ignore: cast_nullable_to_non_nullable
as GeoPosition,authorId: null == authorId ? _self.authorId : authorId // ignore: cast_nullable_to_non_nullable
as String,authorName: null == authorName ? _self.authorName : authorName // ignore: cast_nullable_to_non_nullable
as String,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,photoUrls: null == photoUrls ? _self._photoUrls : photoUrls // ignore: cast_nullable_to_non_nullable
as List<String>,tags: null == tags ? _self._tags : tags // ignore: cast_nullable_to_non_nullable
as List<String>,ratingSum: null == ratingSum ? _self.ratingSum : ratingSum // ignore: cast_nullable_to_non_nullable
as int,ratingCount: null == ratingCount ? _self.ratingCount : ratingCount // ignore: cast_nullable_to_non_nullable
as int,favoriteCount: null == favoriteCount ? _self.favoriteCount : favoriteCount // ignore: cast_nullable_to_non_nullable
as int,commentCount: null == commentCount ? _self.commentCount : commentCount // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

/// Create a copy of Spot
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$GeoPositionCopyWith<$Res> get position {
  
  return $GeoPositionCopyWith<$Res>(_self.position, (value) {
    return _then(_self.copyWith(position: value));
  });
}
}

// dart format on
