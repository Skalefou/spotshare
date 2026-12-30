// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'pending_spot.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$PendingSpot {

/// Son `id` est déjà celui du futur document Firestore : un second
/// envoi du même spot ne peut donc pas créer de doublon.
 Spot get spot; List<PendingPhoto> get photos; PendingSpotStatus get status;/// `true` : modification d'un spot déjà publié.
 bool get isEdit;/// Photos retirées pendant l'édition, à supprimer du stockage une fois
/// la modification publiée.
 List<String> get removedPhotoUrls;
/// Create a copy of PendingSpot
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PendingSpotCopyWith<PendingSpot> get copyWith => _$PendingSpotCopyWithImpl<PendingSpot>(this as PendingSpot, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as PendingSpot;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PendingSpot&&(identical(other.spot, _this.spot) || other.spot == _this.spot)&&const DeepCollectionEquality().equals(other.photos, _this.photos)&&(identical(other.status, _this.status) || other.status == _this.status)&&(identical(other.isEdit, _this.isEdit) || other.isEdit == _this.isEdit)&&const DeepCollectionEquality().equals(other.removedPhotoUrls, _this.removedPhotoUrls));
}


@override
int get hashCode {
  final _this = this as PendingSpot;
  return Object.hash(runtimeType,_this.spot,const DeepCollectionEquality().hash(_this.photos),_this.status,_this.isEdit,const DeepCollectionEquality().hash(_this.removedPhotoUrls));
}

@override
String toString() {
  final _this = this as PendingSpot;
  return 'PendingSpot(spot: ${_this.spot}, photos: ${_this.photos}, status: ${_this.status}, isEdit: ${_this.isEdit}, removedPhotoUrls: ${_this.removedPhotoUrls})';
}


}

/// @nodoc
abstract mixin class $PendingSpotCopyWith<$Res>  {
  factory $PendingSpotCopyWith(PendingSpot value, $Res Function(PendingSpot) _then) = _$PendingSpotCopyWithImpl;
@useResult
$Res call({
 Spot spot, List<PendingPhoto> photos, PendingSpotStatus status, bool isEdit, List<String> removedPhotoUrls
});


$SpotCopyWith<$Res> get spot;

}
/// @nodoc
class _$PendingSpotCopyWithImpl<$Res>
    implements $PendingSpotCopyWith<$Res> {
  _$PendingSpotCopyWithImpl(this._self, this._then);

  final PendingSpot _self;
  final $Res Function(PendingSpot) _then;

/// Create a copy of PendingSpot
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? spot = null,Object? photos = null,Object? status = null,Object? isEdit = null,Object? removedPhotoUrls = null,}) {
  return _then(PendingSpot(
spot: null == spot ? _self.spot : spot // ignore: cast_nullable_to_non_nullable
as Spot,photos: null == photos ? _self.photos : photos // ignore: cast_nullable_to_non_nullable
as List<PendingPhoto>,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as PendingSpotStatus,isEdit: null == isEdit ? _self.isEdit : isEdit // ignore: cast_nullable_to_non_nullable
as bool,removedPhotoUrls: null == removedPhotoUrls ? _self.removedPhotoUrls : removedPhotoUrls // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}
/// Create a copy of PendingSpot
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$SpotCopyWith<$Res> get spot {
  
  return $SpotCopyWith<$Res>(_self.spot, (value) {
    return _then(_self.copyWith(spot: value));
  });
}
}


/// Adds pattern-matching-related methods to [PendingSpot].
extension PendingSpotPatterns on PendingSpot {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PendingSpot value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PendingSpot() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PendingSpot value)  $default,){
final _that = this;
switch (_that) {
case _PendingSpot():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PendingSpot value)?  $default,){
final _that = this;
switch (_that) {
case _PendingSpot() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( Spot spot,  List<PendingPhoto> photos,  PendingSpotStatus status,  bool isEdit,  List<String> removedPhotoUrls)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PendingSpot() when $default != null:
return $default(_that.spot,_that.photos,_that.status,_that.isEdit,_that.removedPhotoUrls);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( Spot spot,  List<PendingPhoto> photos,  PendingSpotStatus status,  bool isEdit,  List<String> removedPhotoUrls)  $default,) {final _that = this;
switch (_that) {
case _PendingSpot():
return $default(_that.spot,_that.photos,_that.status,_that.isEdit,_that.removedPhotoUrls);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( Spot spot,  List<PendingPhoto> photos,  PendingSpotStatus status,  bool isEdit,  List<String> removedPhotoUrls)?  $default,) {final _that = this;
switch (_that) {
case _PendingSpot() when $default != null:
return $default(_that.spot,_that.photos,_that.status,_that.isEdit,_that.removedPhotoUrls);case _:
  return null;

}
}

}

/// @nodoc


class _PendingSpot implements PendingSpot {
  const _PendingSpot({required this.spot, required  List<PendingPhoto> photos, this.status = PendingSpotStatus.waiting, this.isEdit = false,  List<String> removedPhotoUrls = const <String>[]}): _photos = photos,_removedPhotoUrls = removedPhotoUrls;
  

/// Son `id` est déjà celui du futur document Firestore : un second
/// envoi du même spot ne peut donc pas créer de doublon.
@override final  Spot spot;
 final  List<PendingPhoto> _photos;
@override List<PendingPhoto> get photos {
  if (_photos is EqualUnmodifiableListView) return _photos;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_photos);
}

@override@JsonKey() final  PendingSpotStatus status;
/// `true` : modification d'un spot déjà publié.
@override@JsonKey() final  bool isEdit;
/// Photos retirées pendant l'édition, à supprimer du stockage une fois
/// la modification publiée.
 final  List<String> _removedPhotoUrls;
/// Photos retirées pendant l'édition, à supprimer du stockage une fois
/// la modification publiée.
@override@JsonKey() List<String> get removedPhotoUrls {
  if (_removedPhotoUrls is EqualUnmodifiableListView) return _removedPhotoUrls;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_removedPhotoUrls);
}


/// Create a copy of PendingSpot
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PendingSpotCopyWith<_PendingSpot> get copyWith => __$PendingSpotCopyWithImpl<_PendingSpot>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _PendingSpot&&(identical(other.spot, spot) || other.spot == spot)&&const DeepCollectionEquality().equals(other.photos, _photos)&&(identical(other.status, status) || other.status == status)&&(identical(other.isEdit, isEdit) || other.isEdit == isEdit)&&const DeepCollectionEquality().equals(other.removedPhotoUrls, _removedPhotoUrls));
}


@override
int get hashCode {
    return Object.hash(runtimeType,spot,const DeepCollectionEquality().hash(_photos),status,isEdit,const DeepCollectionEquality().hash(_removedPhotoUrls));
}

@override
String toString() {
    return 'PendingSpot(spot: $spot, photos: $photos, status: $status, isEdit: $isEdit, removedPhotoUrls: $removedPhotoUrls)';
}


}

/// @nodoc
abstract mixin class _$PendingSpotCopyWith<$Res> implements $PendingSpotCopyWith<$Res> {
  factory _$PendingSpotCopyWith(_PendingSpot value, $Res Function(_PendingSpot) _then) = __$PendingSpotCopyWithImpl;
@override @useResult
$Res call({
 Spot spot, List<PendingPhoto> photos, PendingSpotStatus status, bool isEdit, List<String> removedPhotoUrls
});


@override $SpotCopyWith<$Res> get spot;

}
/// @nodoc
class __$PendingSpotCopyWithImpl<$Res>
    implements _$PendingSpotCopyWith<$Res> {
  __$PendingSpotCopyWithImpl(this._self, this._then);

  final _PendingSpot _self;
  final $Res Function(_PendingSpot) _then;

/// Create a copy of PendingSpot
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? spot = null,Object? photos = null,Object? status = null,Object? isEdit = null,Object? removedPhotoUrls = null,}) {
  return _then(_PendingSpot(
spot: null == spot ? _self.spot : spot // ignore: cast_nullable_to_non_nullable
as Spot,photos: null == photos ? _self._photos : photos // ignore: cast_nullable_to_non_nullable
as List<PendingPhoto>,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as PendingSpotStatus,isEdit: null == isEdit ? _self.isEdit : isEdit // ignore: cast_nullable_to_non_nullable
as bool,removedPhotoUrls: null == removedPhotoUrls ? _self._removedPhotoUrls : removedPhotoUrls // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}

/// Create a copy of PendingSpot
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$SpotCopyWith<$Res> get spot {
  
  return $SpotCopyWith<$Res>(_self.spot, (value) {
    return _then(_self.copyWith(spot: value));
  });
}
}

/// @nodoc
mixin _$PendingPhoto {

 String get spotId;/// Rang dans la galerie (0 = couverture).
 int get position;/// `null` pour une photo déjà en ligne avant la modification.
 String? get filePath; String get contentType;/// Renseignée une fois la photo envoyée : si la connexion coupe entre
/// deux photos, l'envoi reprend où il s'était arrêté.
 String? get uploadedUrl;
/// Create a copy of PendingPhoto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PendingPhotoCopyWith<PendingPhoto> get copyWith => _$PendingPhotoCopyWithImpl<PendingPhoto>(this as PendingPhoto, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as PendingPhoto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PendingPhoto&&(identical(other.spotId, _this.spotId) || other.spotId == _this.spotId)&&(identical(other.position, _this.position) || other.position == _this.position)&&(identical(other.filePath, _this.filePath) || other.filePath == _this.filePath)&&(identical(other.contentType, _this.contentType) || other.contentType == _this.contentType)&&(identical(other.uploadedUrl, _this.uploadedUrl) || other.uploadedUrl == _this.uploadedUrl));
}


@override
int get hashCode {
  final _this = this as PendingPhoto;
  return Object.hash(runtimeType,_this.spotId,_this.position,_this.filePath,_this.contentType,_this.uploadedUrl);
}

@override
String toString() {
  final _this = this as PendingPhoto;
  return 'PendingPhoto(spotId: ${_this.spotId}, position: ${_this.position}, filePath: ${_this.filePath}, contentType: ${_this.contentType}, uploadedUrl: ${_this.uploadedUrl})';
}


}

/// @nodoc
abstract mixin class $PendingPhotoCopyWith<$Res>  {
  factory $PendingPhotoCopyWith(PendingPhoto value, $Res Function(PendingPhoto) _then) = _$PendingPhotoCopyWithImpl;
@useResult
$Res call({
 String spotId, int position, String? filePath, String contentType, String? uploadedUrl
});




}
/// @nodoc
class _$PendingPhotoCopyWithImpl<$Res>
    implements $PendingPhotoCopyWith<$Res> {
  _$PendingPhotoCopyWithImpl(this._self, this._then);

  final PendingPhoto _self;
  final $Res Function(PendingPhoto) _then;

/// Create a copy of PendingPhoto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? spotId = null,Object? position = null,Object? filePath = freezed,Object? contentType = null,Object? uploadedUrl = freezed,}) {
  return _then(PendingPhoto(
spotId: null == spotId ? _self.spotId : spotId // ignore: cast_nullable_to_non_nullable
as String,position: null == position ? _self.position : position // ignore: cast_nullable_to_non_nullable
as int,filePath: freezed == filePath ? _self.filePath : filePath // ignore: cast_nullable_to_non_nullable
as String?,contentType: null == contentType ? _self.contentType : contentType // ignore: cast_nullable_to_non_nullable
as String,uploadedUrl: freezed == uploadedUrl ? _self.uploadedUrl : uploadedUrl // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [PendingPhoto].
extension PendingPhotoPatterns on PendingPhoto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PendingPhoto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PendingPhoto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PendingPhoto value)  $default,){
final _that = this;
switch (_that) {
case _PendingPhoto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PendingPhoto value)?  $default,){
final _that = this;
switch (_that) {
case _PendingPhoto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String spotId,  int position,  String? filePath,  String contentType,  String? uploadedUrl)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PendingPhoto() when $default != null:
return $default(_that.spotId,_that.position,_that.filePath,_that.contentType,_that.uploadedUrl);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String spotId,  int position,  String? filePath,  String contentType,  String? uploadedUrl)  $default,) {final _that = this;
switch (_that) {
case _PendingPhoto():
return $default(_that.spotId,_that.position,_that.filePath,_that.contentType,_that.uploadedUrl);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String spotId,  int position,  String? filePath,  String contentType,  String? uploadedUrl)?  $default,) {final _that = this;
switch (_that) {
case _PendingPhoto() when $default != null:
return $default(_that.spotId,_that.position,_that.filePath,_that.contentType,_that.uploadedUrl);case _:
  return null;

}
}

}

/// @nodoc


class _PendingPhoto implements PendingPhoto {
  const _PendingPhoto({required this.spotId, required this.position, required this.filePath, required this.contentType, this.uploadedUrl});
  

@override final  String spotId;
/// Rang dans la galerie (0 = couverture).
@override final  int position;
/// `null` pour une photo déjà en ligne avant la modification.
@override final  String? filePath;
@override final  String contentType;
/// Renseignée une fois la photo envoyée : si la connexion coupe entre
/// deux photos, l'envoi reprend où il s'était arrêté.
@override final  String? uploadedUrl;

/// Create a copy of PendingPhoto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PendingPhotoCopyWith<_PendingPhoto> get copyWith => __$PendingPhotoCopyWithImpl<_PendingPhoto>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _PendingPhoto&&(identical(other.spotId, spotId) || other.spotId == spotId)&&(identical(other.position, position) || other.position == position)&&(identical(other.filePath, filePath) || other.filePath == filePath)&&(identical(other.contentType, contentType) || other.contentType == contentType)&&(identical(other.uploadedUrl, uploadedUrl) || other.uploadedUrl == uploadedUrl));
}


@override
int get hashCode {
    return Object.hash(runtimeType,spotId,position,filePath,contentType,uploadedUrl);
}

@override
String toString() {
    return 'PendingPhoto(spotId: $spotId, position: $position, filePath: $filePath, contentType: $contentType, uploadedUrl: $uploadedUrl)';
}


}

/// @nodoc
abstract mixin class _$PendingPhotoCopyWith<$Res> implements $PendingPhotoCopyWith<$Res> {
  factory _$PendingPhotoCopyWith(_PendingPhoto value, $Res Function(_PendingPhoto) _then) = __$PendingPhotoCopyWithImpl;
@override @useResult
$Res call({
 String spotId, int position, String? filePath, String contentType, String? uploadedUrl
});




}
/// @nodoc
class __$PendingPhotoCopyWithImpl<$Res>
    implements _$PendingPhotoCopyWith<$Res> {
  __$PendingPhotoCopyWithImpl(this._self, this._then);

  final _PendingPhoto _self;
  final $Res Function(_PendingPhoto) _then;

/// Create a copy of PendingPhoto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? spotId = null,Object? position = null,Object? filePath = freezed,Object? contentType = null,Object? uploadedUrl = freezed,}) {
  return _then(_PendingPhoto(
spotId: null == spotId ? _self.spotId : spotId // ignore: cast_nullable_to_non_nullable
as String,position: null == position ? _self.position : position // ignore: cast_nullable_to_non_nullable
as int,filePath: freezed == filePath ? _self.filePath : filePath // ignore: cast_nullable_to_non_nullable
as String?,contentType: null == contentType ? _self.contentType : contentType // ignore: cast_nullable_to_non_nullable
as String,uploadedUrl: freezed == uploadedUrl ? _self.uploadedUrl : uploadedUrl // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
