// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_database.dart';

// ignore_for_file: type=lint
class $CachedSpotsTable extends CachedSpots
    with TableInfo<$CachedSpotsTable, CachedSpotRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $CachedSpotsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _titleMeta = const VerificationMeta('title');
  @override
  late final GeneratedColumn<String> title = GeneratedColumn<String>(
    'title',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _descriptionMeta = const VerificationMeta(
    'description',
  );
  @override
  late final GeneratedColumn<String> description = GeneratedColumn<String>(
    'description',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  late final GeneratedColumnWithTypeConverter<SpotCategory, String> category =
      GeneratedColumn<String>(
        'category',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
      ).withConverter<SpotCategory>($CachedSpotsTable.$convertercategory);
  static const VerificationMeta _addressMeta = const VerificationMeta(
    'address',
  );
  @override
  late final GeneratedColumn<String> address = GeneratedColumn<String>(
    'address',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _latitudeMeta = const VerificationMeta(
    'latitude',
  );
  @override
  late final GeneratedColumn<double> latitude = GeneratedColumn<double>(
    'latitude',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _longitudeMeta = const VerificationMeta(
    'longitude',
  );
  @override
  late final GeneratedColumn<double> longitude = GeneratedColumn<double>(
    'longitude',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _authorIdMeta = const VerificationMeta(
    'authorId',
  );
  @override
  late final GeneratedColumn<String> authorId = GeneratedColumn<String>(
    'author_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _authorNameMeta = const VerificationMeta(
    'authorName',
  );
  @override
  late final GeneratedColumn<String> authorName = GeneratedColumn<String>(
    'author_name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  late final GeneratedColumnWithTypeConverter<List<String>, String> photoUrls =
      GeneratedColumn<String>(
        'photo_urls',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
      ).withConverter<List<String>>($CachedSpotsTable.$converterphotoUrls);
  @override
  late final GeneratedColumnWithTypeConverter<List<String>, String> tags =
      GeneratedColumn<String>(
        'tags',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
      ).withConverter<List<String>>($CachedSpotsTable.$convertertags);
  static const VerificationMeta _ratingSumMeta = const VerificationMeta(
    'ratingSum',
  );
  @override
  late final GeneratedColumn<int> ratingSum = GeneratedColumn<int>(
    'rating_sum',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _ratingCountMeta = const VerificationMeta(
    'ratingCount',
  );
  @override
  late final GeneratedColumn<int> ratingCount = GeneratedColumn<int>(
    'rating_count',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _favoriteCountMeta = const VerificationMeta(
    'favoriteCount',
  );
  @override
  late final GeneratedColumn<int> favoriteCount = GeneratedColumn<int>(
    'favorite_count',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _commentCountMeta = const VerificationMeta(
    'commentCount',
  );
  @override
  late final GeneratedColumn<int> commentCount = GeneratedColumn<int>(
    'comment_count',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  @override
  late final GeneratedColumnWithTypeConverter<DateTime, int> createdAt =
      GeneratedColumn<int>(
        'created_at',
        aliasedName,
        false,
        type: DriftSqlType.int,
        requiredDuringInsert: true,
      ).withConverter<DateTime>($CachedSpotsTable.$convertercreatedAt);
  @override
  List<GeneratedColumn> get $columns => [
    id,
    title,
    description,
    category,
    address,
    latitude,
    longitude,
    authorId,
    authorName,
    photoUrls,
    tags,
    ratingSum,
    ratingCount,
    favoriteCount,
    commentCount,
    createdAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'cached_spots';
  @override
  VerificationContext validateIntegrity(
    Insertable<CachedSpotRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('title')) {
      context.handle(
        _titleMeta,
        title.isAcceptableOrUnknown(data['title']!, _titleMeta),
      );
    } else if (isInserting) {
      context.missing(_titleMeta);
    }
    if (data.containsKey('description')) {
      context.handle(
        _descriptionMeta,
        description.isAcceptableOrUnknown(
          data['description']!,
          _descriptionMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_descriptionMeta);
    }
    if (data.containsKey('address')) {
      context.handle(
        _addressMeta,
        address.isAcceptableOrUnknown(data['address']!, _addressMeta),
      );
    } else if (isInserting) {
      context.missing(_addressMeta);
    }
    if (data.containsKey('latitude')) {
      context.handle(
        _latitudeMeta,
        latitude.isAcceptableOrUnknown(data['latitude']!, _latitudeMeta),
      );
    } else if (isInserting) {
      context.missing(_latitudeMeta);
    }
    if (data.containsKey('longitude')) {
      context.handle(
        _longitudeMeta,
        longitude.isAcceptableOrUnknown(data['longitude']!, _longitudeMeta),
      );
    } else if (isInserting) {
      context.missing(_longitudeMeta);
    }
    if (data.containsKey('author_id')) {
      context.handle(
        _authorIdMeta,
        authorId.isAcceptableOrUnknown(data['author_id']!, _authorIdMeta),
      );
    } else if (isInserting) {
      context.missing(_authorIdMeta);
    }
    if (data.containsKey('author_name')) {
      context.handle(
        _authorNameMeta,
        authorName.isAcceptableOrUnknown(data['author_name']!, _authorNameMeta),
      );
    } else if (isInserting) {
      context.missing(_authorNameMeta);
    }
    if (data.containsKey('rating_sum')) {
      context.handle(
        _ratingSumMeta,
        ratingSum.isAcceptableOrUnknown(data['rating_sum']!, _ratingSumMeta),
      );
    } else if (isInserting) {
      context.missing(_ratingSumMeta);
    }
    if (data.containsKey('rating_count')) {
      context.handle(
        _ratingCountMeta,
        ratingCount.isAcceptableOrUnknown(
          data['rating_count']!,
          _ratingCountMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_ratingCountMeta);
    }
    if (data.containsKey('favorite_count')) {
      context.handle(
        _favoriteCountMeta,
        favoriteCount.isAcceptableOrUnknown(
          data['favorite_count']!,
          _favoriteCountMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_favoriteCountMeta);
    }
    if (data.containsKey('comment_count')) {
      context.handle(
        _commentCountMeta,
        commentCount.isAcceptableOrUnknown(
          data['comment_count']!,
          _commentCountMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_commentCountMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  CachedSpotRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return CachedSpotRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      title: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}title'],
      )!,
      description: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}description'],
      )!,
      category: $CachedSpotsTable.$convertercategory.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}category'],
        )!,
      ),
      address: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}address'],
      )!,
      latitude: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}latitude'],
      )!,
      longitude: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}longitude'],
      )!,
      authorId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}author_id'],
      )!,
      authorName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}author_name'],
      )!,
      photoUrls: $CachedSpotsTable.$converterphotoUrls.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}photo_urls'],
        )!,
      ),
      tags: $CachedSpotsTable.$convertertags.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}tags'],
        )!,
      ),
      ratingSum: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}rating_sum'],
      )!,
      ratingCount: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}rating_count'],
      )!,
      favoriteCount: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}favorite_count'],
      )!,
      commentCount: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}comment_count'],
      )!,
      createdAt: $CachedSpotsTable.$convertercreatedAt.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.int,
          data['${effectivePrefix}created_at'],
        )!,
      ),
    );
  }

  @override
  $CachedSpotsTable createAlias(String alias) {
    return $CachedSpotsTable(attachedDatabase, alias);
  }

  static JsonTypeConverter2<SpotCategory, String, String> $convertercategory =
      const EnumNameConverter<SpotCategory>(SpotCategory.values);
  static TypeConverter<List<String>, String> $converterphotoUrls =
      const StringListConverter();
  static TypeConverter<List<String>, String> $convertertags =
      const StringListConverter();
  static TypeConverter<DateTime, int> $convertercreatedAt =
      const MillisecondsConverter();
}

class CachedSpotRow extends DataClass implements Insertable<CachedSpotRow> {
  final String id;
  final String title;
  final String description;
  final SpotCategory category;
  final String address;
  final double latitude;
  final double longitude;
  final String authorId;
  final String authorName;
  final List<String> photoUrls;
  final List<String> tags;
  final int ratingSum;
  final int ratingCount;
  final int favoriteCount;
  final int commentCount;
  final DateTime createdAt;
  const CachedSpotRow({
    required this.id,
    required this.title,
    required this.description,
    required this.category,
    required this.address,
    required this.latitude,
    required this.longitude,
    required this.authorId,
    required this.authorName,
    required this.photoUrls,
    required this.tags,
    required this.ratingSum,
    required this.ratingCount,
    required this.favoriteCount,
    required this.commentCount,
    required this.createdAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['title'] = Variable<String>(title);
    map['description'] = Variable<String>(description);
    {
      map['category'] = Variable<String>(
        $CachedSpotsTable.$convertercategory.toSql(category),
      );
    }
    map['address'] = Variable<String>(address);
    map['latitude'] = Variable<double>(latitude);
    map['longitude'] = Variable<double>(longitude);
    map['author_id'] = Variable<String>(authorId);
    map['author_name'] = Variable<String>(authorName);
    {
      map['photo_urls'] = Variable<String>(
        $CachedSpotsTable.$converterphotoUrls.toSql(photoUrls),
      );
    }
    {
      map['tags'] = Variable<String>(
        $CachedSpotsTable.$convertertags.toSql(tags),
      );
    }
    map['rating_sum'] = Variable<int>(ratingSum);
    map['rating_count'] = Variable<int>(ratingCount);
    map['favorite_count'] = Variable<int>(favoriteCount);
    map['comment_count'] = Variable<int>(commentCount);
    {
      map['created_at'] = Variable<int>(
        $CachedSpotsTable.$convertercreatedAt.toSql(createdAt),
      );
    }
    return map;
  }

  CachedSpotsCompanion toCompanion(bool nullToAbsent) {
    return CachedSpotsCompanion(
      id: Value(id),
      title: Value(title),
      description: Value(description),
      category: Value(category),
      address: Value(address),
      latitude: Value(latitude),
      longitude: Value(longitude),
      authorId: Value(authorId),
      authorName: Value(authorName),
      photoUrls: Value(photoUrls),
      tags: Value(tags),
      ratingSum: Value(ratingSum),
      ratingCount: Value(ratingCount),
      favoriteCount: Value(favoriteCount),
      commentCount: Value(commentCount),
      createdAt: Value(createdAt),
    );
  }

  factory CachedSpotRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return CachedSpotRow(
      id: serializer.fromJson<String>(json['id']),
      title: serializer.fromJson<String>(json['title']),
      description: serializer.fromJson<String>(json['description']),
      category: $CachedSpotsTable.$convertercategory.fromJson(
        serializer.fromJson<String>(json['category']),
      ),
      address: serializer.fromJson<String>(json['address']),
      latitude: serializer.fromJson<double>(json['latitude']),
      longitude: serializer.fromJson<double>(json['longitude']),
      authorId: serializer.fromJson<String>(json['authorId']),
      authorName: serializer.fromJson<String>(json['authorName']),
      photoUrls: serializer.fromJson<List<String>>(json['photoUrls']),
      tags: serializer.fromJson<List<String>>(json['tags']),
      ratingSum: serializer.fromJson<int>(json['ratingSum']),
      ratingCount: serializer.fromJson<int>(json['ratingCount']),
      favoriteCount: serializer.fromJson<int>(json['favoriteCount']),
      commentCount: serializer.fromJson<int>(json['commentCount']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'title': serializer.toJson<String>(title),
      'description': serializer.toJson<String>(description),
      'category': serializer.toJson<String>(
        $CachedSpotsTable.$convertercategory.toJson(category),
      ),
      'address': serializer.toJson<String>(address),
      'latitude': serializer.toJson<double>(latitude),
      'longitude': serializer.toJson<double>(longitude),
      'authorId': serializer.toJson<String>(authorId),
      'authorName': serializer.toJson<String>(authorName),
      'photoUrls': serializer.toJson<List<String>>(photoUrls),
      'tags': serializer.toJson<List<String>>(tags),
      'ratingSum': serializer.toJson<int>(ratingSum),
      'ratingCount': serializer.toJson<int>(ratingCount),
      'favoriteCount': serializer.toJson<int>(favoriteCount),
      'commentCount': serializer.toJson<int>(commentCount),
      'createdAt': serializer.toJson<DateTime>(createdAt),
    };
  }

  CachedSpotRow copyWith({
    String? id,
    String? title,
    String? description,
    SpotCategory? category,
    String? address,
    double? latitude,
    double? longitude,
    String? authorId,
    String? authorName,
    List<String>? photoUrls,
    List<String>? tags,
    int? ratingSum,
    int? ratingCount,
    int? favoriteCount,
    int? commentCount,
    DateTime? createdAt,
  }) => CachedSpotRow(
    id: id ?? this.id,
    title: title ?? this.title,
    description: description ?? this.description,
    category: category ?? this.category,
    address: address ?? this.address,
    latitude: latitude ?? this.latitude,
    longitude: longitude ?? this.longitude,
    authorId: authorId ?? this.authorId,
    authorName: authorName ?? this.authorName,
    photoUrls: photoUrls ?? this.photoUrls,
    tags: tags ?? this.tags,
    ratingSum: ratingSum ?? this.ratingSum,
    ratingCount: ratingCount ?? this.ratingCount,
    favoriteCount: favoriteCount ?? this.favoriteCount,
    commentCount: commentCount ?? this.commentCount,
    createdAt: createdAt ?? this.createdAt,
  );
  CachedSpotRow copyWithCompanion(CachedSpotsCompanion data) {
    return CachedSpotRow(
      id: data.id.present ? data.id.value : this.id,
      title: data.title.present ? data.title.value : this.title,
      description: data.description.present
          ? data.description.value
          : this.description,
      category: data.category.present ? data.category.value : this.category,
      address: data.address.present ? data.address.value : this.address,
      latitude: data.latitude.present ? data.latitude.value : this.latitude,
      longitude: data.longitude.present ? data.longitude.value : this.longitude,
      authorId: data.authorId.present ? data.authorId.value : this.authorId,
      authorName: data.authorName.present
          ? data.authorName.value
          : this.authorName,
      photoUrls: data.photoUrls.present ? data.photoUrls.value : this.photoUrls,
      tags: data.tags.present ? data.tags.value : this.tags,
      ratingSum: data.ratingSum.present ? data.ratingSum.value : this.ratingSum,
      ratingCount: data.ratingCount.present
          ? data.ratingCount.value
          : this.ratingCount,
      favoriteCount: data.favoriteCount.present
          ? data.favoriteCount.value
          : this.favoriteCount,
      commentCount: data.commentCount.present
          ? data.commentCount.value
          : this.commentCount,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('CachedSpotRow(')
          ..write('id: $id, ')
          ..write('title: $title, ')
          ..write('description: $description, ')
          ..write('category: $category, ')
          ..write('address: $address, ')
          ..write('latitude: $latitude, ')
          ..write('longitude: $longitude, ')
          ..write('authorId: $authorId, ')
          ..write('authorName: $authorName, ')
          ..write('photoUrls: $photoUrls, ')
          ..write('tags: $tags, ')
          ..write('ratingSum: $ratingSum, ')
          ..write('ratingCount: $ratingCount, ')
          ..write('favoriteCount: $favoriteCount, ')
          ..write('commentCount: $commentCount, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    title,
    description,
    category,
    address,
    latitude,
    longitude,
    authorId,
    authorName,
    photoUrls,
    tags,
    ratingSum,
    ratingCount,
    favoriteCount,
    commentCount,
    createdAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is CachedSpotRow &&
          other.id == this.id &&
          other.title == this.title &&
          other.description == this.description &&
          other.category == this.category &&
          other.address == this.address &&
          other.latitude == this.latitude &&
          other.longitude == this.longitude &&
          other.authorId == this.authorId &&
          other.authorName == this.authorName &&
          other.photoUrls == this.photoUrls &&
          other.tags == this.tags &&
          other.ratingSum == this.ratingSum &&
          other.ratingCount == this.ratingCount &&
          other.favoriteCount == this.favoriteCount &&
          other.commentCount == this.commentCount &&
          other.createdAt == this.createdAt);
}

class CachedSpotsCompanion extends UpdateCompanion<CachedSpotRow> {
  final Value<String> id;
  final Value<String> title;
  final Value<String> description;
  final Value<SpotCategory> category;
  final Value<String> address;
  final Value<double> latitude;
  final Value<double> longitude;
  final Value<String> authorId;
  final Value<String> authorName;
  final Value<List<String>> photoUrls;
  final Value<List<String>> tags;
  final Value<int> ratingSum;
  final Value<int> ratingCount;
  final Value<int> favoriteCount;
  final Value<int> commentCount;
  final Value<DateTime> createdAt;
  final Value<int> rowid;
  const CachedSpotsCompanion({
    this.id = const Value.absent(),
    this.title = const Value.absent(),
    this.description = const Value.absent(),
    this.category = const Value.absent(),
    this.address = const Value.absent(),
    this.latitude = const Value.absent(),
    this.longitude = const Value.absent(),
    this.authorId = const Value.absent(),
    this.authorName = const Value.absent(),
    this.photoUrls = const Value.absent(),
    this.tags = const Value.absent(),
    this.ratingSum = const Value.absent(),
    this.ratingCount = const Value.absent(),
    this.favoriteCount = const Value.absent(),
    this.commentCount = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  CachedSpotsCompanion.insert({
    required String id,
    required String title,
    required String description,
    required SpotCategory category,
    required String address,
    required double latitude,
    required double longitude,
    required String authorId,
    required String authorName,
    required List<String> photoUrls,
    required List<String> tags,
    required int ratingSum,
    required int ratingCount,
    required int favoriteCount,
    required int commentCount,
    required DateTime createdAt,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       title = Value(title),
       description = Value(description),
       category = Value(category),
       address = Value(address),
       latitude = Value(latitude),
       longitude = Value(longitude),
       authorId = Value(authorId),
       authorName = Value(authorName),
       photoUrls = Value(photoUrls),
       tags = Value(tags),
       ratingSum = Value(ratingSum),
       ratingCount = Value(ratingCount),
       favoriteCount = Value(favoriteCount),
       commentCount = Value(commentCount),
       createdAt = Value(createdAt);
  static Insertable<CachedSpotRow> custom({
    Expression<String>? id,
    Expression<String>? title,
    Expression<String>? description,
    Expression<String>? category,
    Expression<String>? address,
    Expression<double>? latitude,
    Expression<double>? longitude,
    Expression<String>? authorId,
    Expression<String>? authorName,
    Expression<String>? photoUrls,
    Expression<String>? tags,
    Expression<int>? ratingSum,
    Expression<int>? ratingCount,
    Expression<int>? favoriteCount,
    Expression<int>? commentCount,
    Expression<int>? createdAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (title != null) 'title': title,
      if (description != null) 'description': description,
      if (category != null) 'category': category,
      if (address != null) 'address': address,
      if (latitude != null) 'latitude': latitude,
      if (longitude != null) 'longitude': longitude,
      if (authorId != null) 'author_id': authorId,
      if (authorName != null) 'author_name': authorName,
      if (photoUrls != null) 'photo_urls': photoUrls,
      if (tags != null) 'tags': tags,
      if (ratingSum != null) 'rating_sum': ratingSum,
      if (ratingCount != null) 'rating_count': ratingCount,
      if (favoriteCount != null) 'favorite_count': favoriteCount,
      if (commentCount != null) 'comment_count': commentCount,
      if (createdAt != null) 'created_at': createdAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  CachedSpotsCompanion copyWith({
    Value<String>? id,
    Value<String>? title,
    Value<String>? description,
    Value<SpotCategory>? category,
    Value<String>? address,
    Value<double>? latitude,
    Value<double>? longitude,
    Value<String>? authorId,
    Value<String>? authorName,
    Value<List<String>>? photoUrls,
    Value<List<String>>? tags,
    Value<int>? ratingSum,
    Value<int>? ratingCount,
    Value<int>? favoriteCount,
    Value<int>? commentCount,
    Value<DateTime>? createdAt,
    Value<int>? rowid,
  }) {
    return CachedSpotsCompanion(
      id: id ?? this.id,
      title: title ?? this.title,
      description: description ?? this.description,
      category: category ?? this.category,
      address: address ?? this.address,
      latitude: latitude ?? this.latitude,
      longitude: longitude ?? this.longitude,
      authorId: authorId ?? this.authorId,
      authorName: authorName ?? this.authorName,
      photoUrls: photoUrls ?? this.photoUrls,
      tags: tags ?? this.tags,
      ratingSum: ratingSum ?? this.ratingSum,
      ratingCount: ratingCount ?? this.ratingCount,
      favoriteCount: favoriteCount ?? this.favoriteCount,
      commentCount: commentCount ?? this.commentCount,
      createdAt: createdAt ?? this.createdAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (title.present) {
      map['title'] = Variable<String>(title.value);
    }
    if (description.present) {
      map['description'] = Variable<String>(description.value);
    }
    if (category.present) {
      map['category'] = Variable<String>(
        $CachedSpotsTable.$convertercategory.toSql(category.value),
      );
    }
    if (address.present) {
      map['address'] = Variable<String>(address.value);
    }
    if (latitude.present) {
      map['latitude'] = Variable<double>(latitude.value);
    }
    if (longitude.present) {
      map['longitude'] = Variable<double>(longitude.value);
    }
    if (authorId.present) {
      map['author_id'] = Variable<String>(authorId.value);
    }
    if (authorName.present) {
      map['author_name'] = Variable<String>(authorName.value);
    }
    if (photoUrls.present) {
      map['photo_urls'] = Variable<String>(
        $CachedSpotsTable.$converterphotoUrls.toSql(photoUrls.value),
      );
    }
    if (tags.present) {
      map['tags'] = Variable<String>(
        $CachedSpotsTable.$convertertags.toSql(tags.value),
      );
    }
    if (ratingSum.present) {
      map['rating_sum'] = Variable<int>(ratingSum.value);
    }
    if (ratingCount.present) {
      map['rating_count'] = Variable<int>(ratingCount.value);
    }
    if (favoriteCount.present) {
      map['favorite_count'] = Variable<int>(favoriteCount.value);
    }
    if (commentCount.present) {
      map['comment_count'] = Variable<int>(commentCount.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<int>(
        $CachedSpotsTable.$convertercreatedAt.toSql(createdAt.value),
      );
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('CachedSpotsCompanion(')
          ..write('id: $id, ')
          ..write('title: $title, ')
          ..write('description: $description, ')
          ..write('category: $category, ')
          ..write('address: $address, ')
          ..write('latitude: $latitude, ')
          ..write('longitude: $longitude, ')
          ..write('authorId: $authorId, ')
          ..write('authorName: $authorName, ')
          ..write('photoUrls: $photoUrls, ')
          ..write('tags: $tags, ')
          ..write('ratingSum: $ratingSum, ')
          ..write('ratingCount: $ratingCount, ')
          ..write('favoriteCount: $favoriteCount, ')
          ..write('commentCount: $commentCount, ')
          ..write('createdAt: $createdAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

abstract class _$AppDatabase extends GeneratedDatabase {
  _$AppDatabase(QueryExecutor e) : super(e);
  $AppDatabaseManager get managers => $AppDatabaseManager(this);
  late final $CachedSpotsTable cachedSpots = $CachedSpotsTable(this);
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [cachedSpots];
}

typedef $$CachedSpotsTableCreateCompanionBuilder =
    CachedSpotsCompanion Function({
      required String id,
      required String title,
      required String description,
      required SpotCategory category,
      required String address,
      required double latitude,
      required double longitude,
      required String authorId,
      required String authorName,
      required List<String> photoUrls,
      required List<String> tags,
      required int ratingSum,
      required int ratingCount,
      required int favoriteCount,
      required int commentCount,
      required DateTime createdAt,
      Value<int> rowid,
    });
typedef $$CachedSpotsTableUpdateCompanionBuilder =
    CachedSpotsCompanion Function({
      Value<String> id,
      Value<String> title,
      Value<String> description,
      Value<SpotCategory> category,
      Value<String> address,
      Value<double> latitude,
      Value<double> longitude,
      Value<String> authorId,
      Value<String> authorName,
      Value<List<String>> photoUrls,
      Value<List<String>> tags,
      Value<int> ratingSum,
      Value<int> ratingCount,
      Value<int> favoriteCount,
      Value<int> commentCount,
      Value<DateTime> createdAt,
      Value<int> rowid,
    });

class $$CachedSpotsTableFilterComposer
    extends Composer<_$AppDatabase, $CachedSpotsTable> {
  $$CachedSpotsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<SpotCategory, SpotCategory, String>
  get category => $composableBuilder(
    column: $table.category,
    builder: (column) => ColumnWithTypeConverterFilters(column),
  );

  ColumnFilters<String> get address => $composableBuilder(
    column: $table.address,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get latitude => $composableBuilder(
    column: $table.latitude,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get longitude => $composableBuilder(
    column: $table.longitude,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get authorId => $composableBuilder(
    column: $table.authorId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get authorName => $composableBuilder(
    column: $table.authorName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<List<String>, List<String>, String>
  get photoUrls => $composableBuilder(
    column: $table.photoUrls,
    builder: (column) => ColumnWithTypeConverterFilters(column),
  );

  ColumnWithTypeConverterFilters<List<String>, List<String>, String> get tags =>
      $composableBuilder(
        column: $table.tags,
        builder: (column) => ColumnWithTypeConverterFilters(column),
      );

  ColumnFilters<int> get ratingSum => $composableBuilder(
    column: $table.ratingSum,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get ratingCount => $composableBuilder(
    column: $table.ratingCount,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get favoriteCount => $composableBuilder(
    column: $table.favoriteCount,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get commentCount => $composableBuilder(
    column: $table.commentCount,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<DateTime, DateTime, int> get createdAt =>
      $composableBuilder(
        column: $table.createdAt,
        builder: (column) => ColumnWithTypeConverterFilters(column),
      );
}

class $$CachedSpotsTableOrderingComposer
    extends Composer<_$AppDatabase, $CachedSpotsTable> {
  $$CachedSpotsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get category => $composableBuilder(
    column: $table.category,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get address => $composableBuilder(
    column: $table.address,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get latitude => $composableBuilder(
    column: $table.latitude,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get longitude => $composableBuilder(
    column: $table.longitude,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get authorId => $composableBuilder(
    column: $table.authorId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get authorName => $composableBuilder(
    column: $table.authorName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get photoUrls => $composableBuilder(
    column: $table.photoUrls,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get tags => $composableBuilder(
    column: $table.tags,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get ratingSum => $composableBuilder(
    column: $table.ratingSum,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get ratingCount => $composableBuilder(
    column: $table.ratingCount,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get favoriteCount => $composableBuilder(
    column: $table.favoriteCount,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get commentCount => $composableBuilder(
    column: $table.commentCount,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$CachedSpotsTableAnnotationComposer
    extends Composer<_$AppDatabase, $CachedSpotsTable> {
  $$CachedSpotsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get title =>
      $composableBuilder(column: $table.title, builder: (column) => column);

  GeneratedColumn<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => column,
  );

  GeneratedColumnWithTypeConverter<SpotCategory, String> get category =>
      $composableBuilder(column: $table.category, builder: (column) => column);

  GeneratedColumn<String> get address =>
      $composableBuilder(column: $table.address, builder: (column) => column);

  GeneratedColumn<double> get latitude =>
      $composableBuilder(column: $table.latitude, builder: (column) => column);

  GeneratedColumn<double> get longitude =>
      $composableBuilder(column: $table.longitude, builder: (column) => column);

  GeneratedColumn<String> get authorId =>
      $composableBuilder(column: $table.authorId, builder: (column) => column);

  GeneratedColumn<String> get authorName => $composableBuilder(
    column: $table.authorName,
    builder: (column) => column,
  );

  GeneratedColumnWithTypeConverter<List<String>, String> get photoUrls =>
      $composableBuilder(column: $table.photoUrls, builder: (column) => column);

  GeneratedColumnWithTypeConverter<List<String>, String> get tags =>
      $composableBuilder(column: $table.tags, builder: (column) => column);

  GeneratedColumn<int> get ratingSum =>
      $composableBuilder(column: $table.ratingSum, builder: (column) => column);

  GeneratedColumn<int> get ratingCount => $composableBuilder(
    column: $table.ratingCount,
    builder: (column) => column,
  );

  GeneratedColumn<int> get favoriteCount => $composableBuilder(
    column: $table.favoriteCount,
    builder: (column) => column,
  );

  GeneratedColumn<int> get commentCount => $composableBuilder(
    column: $table.commentCount,
    builder: (column) => column,
  );

  GeneratedColumnWithTypeConverter<DateTime, int> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);
}

class $$CachedSpotsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $CachedSpotsTable,
          CachedSpotRow,
          $$CachedSpotsTableFilterComposer,
          $$CachedSpotsTableOrderingComposer,
          $$CachedSpotsTableAnnotationComposer,
          $$CachedSpotsTableCreateCompanionBuilder,
          $$CachedSpotsTableUpdateCompanionBuilder,
          (
            CachedSpotRow,
            BaseReferences<_$AppDatabase, $CachedSpotsTable, CachedSpotRow>,
          ),
          CachedSpotRow,
          PrefetchHooks Function()
        > {
  $$CachedSpotsTableTableManager(_$AppDatabase db, $CachedSpotsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$CachedSpotsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$CachedSpotsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$CachedSpotsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> title = const Value.absent(),
                Value<String> description = const Value.absent(),
                Value<SpotCategory> category = const Value.absent(),
                Value<String> address = const Value.absent(),
                Value<double> latitude = const Value.absent(),
                Value<double> longitude = const Value.absent(),
                Value<String> authorId = const Value.absent(),
                Value<String> authorName = const Value.absent(),
                Value<List<String>> photoUrls = const Value.absent(),
                Value<List<String>> tags = const Value.absent(),
                Value<int> ratingSum = const Value.absent(),
                Value<int> ratingCount = const Value.absent(),
                Value<int> favoriteCount = const Value.absent(),
                Value<int> commentCount = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => CachedSpotsCompanion(
                id: id,
                title: title,
                description: description,
                category: category,
                address: address,
                latitude: latitude,
                longitude: longitude,
                authorId: authorId,
                authorName: authorName,
                photoUrls: photoUrls,
                tags: tags,
                ratingSum: ratingSum,
                ratingCount: ratingCount,
                favoriteCount: favoriteCount,
                commentCount: commentCount,
                createdAt: createdAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String title,
                required String description,
                required SpotCategory category,
                required String address,
                required double latitude,
                required double longitude,
                required String authorId,
                required String authorName,
                required List<String> photoUrls,
                required List<String> tags,
                required int ratingSum,
                required int ratingCount,
                required int favoriteCount,
                required int commentCount,
                required DateTime createdAt,
                Value<int> rowid = const Value.absent(),
              }) => CachedSpotsCompanion.insert(
                id: id,
                title: title,
                description: description,
                category: category,
                address: address,
                latitude: latitude,
                longitude: longitude,
                authorId: authorId,
                authorName: authorName,
                photoUrls: photoUrls,
                tags: tags,
                ratingSum: ratingSum,
                ratingCount: ratingCount,
                favoriteCount: favoriteCount,
                commentCount: commentCount,
                createdAt: createdAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$CachedSpotsTable, CachedSpotRow>(table),
                  BaseReferences<
                    _$AppDatabase,
                    $CachedSpotsTable,
                    CachedSpotRow
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$CachedSpotsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $CachedSpotsTable,
      CachedSpotRow,
      $$CachedSpotsTableFilterComposer,
      $$CachedSpotsTableOrderingComposer,
      $$CachedSpotsTableAnnotationComposer,
      $$CachedSpotsTableCreateCompanionBuilder,
      $$CachedSpotsTableUpdateCompanionBuilder,
      (
        CachedSpotRow,
        BaseReferences<_$AppDatabase, $CachedSpotsTable, CachedSpotRow>,
      ),
      CachedSpotRow,
      PrefetchHooks Function()
    >;

class $AppDatabaseManager {
  final _$AppDatabase _db;
  $AppDatabaseManager(this._db);
  $$CachedSpotsTableTableManager get cachedSpots =>
      $$CachedSpotsTableTableManager(_db, _db.cachedSpots);
}
