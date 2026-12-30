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

class $PendingSpotsTable extends PendingSpots
    with TableInfo<$PendingSpotsTable, PendingSpotRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $PendingSpotsTable(this.attachedDatabase, [this._alias]);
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
      ).withConverter<SpotCategory>($PendingSpotsTable.$convertercategory);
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
  late final GeneratedColumnWithTypeConverter<List<String>, String> tags =
      GeneratedColumn<String>(
        'tags',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
      ).withConverter<List<String>>($PendingSpotsTable.$convertertags);
  @override
  late final GeneratedColumnWithTypeConverter<PendingSpotStatus, String>
  status = GeneratedColumn<String>(
    'status',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  ).withConverter<PendingSpotStatus>($PendingSpotsTable.$converterstatus);
  static const VerificationMeta _isEditMeta = const VerificationMeta('isEdit');
  @override
  late final GeneratedColumn<bool> isEdit = GeneratedColumn<bool>(
    'is_edit',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_edit" IN (0, 1))',
    ),
  );
  @override
  late final GeneratedColumnWithTypeConverter<List<String>, String>
  removedPhotoUrls = GeneratedColumn<String>(
    'removed_photo_urls',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  ).withConverter<List<String>>($PendingSpotsTable.$converterremovedPhotoUrls);
  @override
  late final GeneratedColumnWithTypeConverter<DateTime, int> createdAt =
      GeneratedColumn<int>(
        'created_at',
        aliasedName,
        false,
        type: DriftSqlType.int,
        requiredDuringInsert: true,
      ).withConverter<DateTime>($PendingSpotsTable.$convertercreatedAt);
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
    tags,
    status,
    isEdit,
    removedPhotoUrls,
    createdAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'pending_spots';
  @override
  VerificationContext validateIntegrity(
    Insertable<PendingSpotRow> instance, {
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
    if (data.containsKey('is_edit')) {
      context.handle(
        _isEditMeta,
        isEdit.isAcceptableOrUnknown(data['is_edit']!, _isEditMeta),
      );
    } else if (isInserting) {
      context.missing(_isEditMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  PendingSpotRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return PendingSpotRow(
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
      category: $PendingSpotsTable.$convertercategory.fromSql(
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
      tags: $PendingSpotsTable.$convertertags.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}tags'],
        )!,
      ),
      status: $PendingSpotsTable.$converterstatus.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}status'],
        )!,
      ),
      isEdit: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_edit'],
      )!,
      removedPhotoUrls: $PendingSpotsTable.$converterremovedPhotoUrls.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}removed_photo_urls'],
        )!,
      ),
      createdAt: $PendingSpotsTable.$convertercreatedAt.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.int,
          data['${effectivePrefix}created_at'],
        )!,
      ),
    );
  }

  @override
  $PendingSpotsTable createAlias(String alias) {
    return $PendingSpotsTable(attachedDatabase, alias);
  }

  static JsonTypeConverter2<SpotCategory, String, String> $convertercategory =
      const EnumNameConverter<SpotCategory>(SpotCategory.values);
  static TypeConverter<List<String>, String> $convertertags =
      const StringListConverter();
  static JsonTypeConverter2<PendingSpotStatus, String, String>
  $converterstatus = const EnumNameConverter<PendingSpotStatus>(
    PendingSpotStatus.values,
  );
  static TypeConverter<List<String>, String> $converterremovedPhotoUrls =
      const StringListConverter();
  static TypeConverter<DateTime, int> $convertercreatedAt =
      const MillisecondsConverter();
}

class PendingSpotRow extends DataClass implements Insertable<PendingSpotRow> {
  final String id;
  final String title;
  final String description;
  final SpotCategory category;
  final String address;
  final double latitude;
  final double longitude;
  final String authorId;
  final String authorName;
  final List<String> tags;
  final PendingSpotStatus status;
  final bool isEdit;
  final List<String> removedPhotoUrls;
  final DateTime createdAt;
  const PendingSpotRow({
    required this.id,
    required this.title,
    required this.description,
    required this.category,
    required this.address,
    required this.latitude,
    required this.longitude,
    required this.authorId,
    required this.authorName,
    required this.tags,
    required this.status,
    required this.isEdit,
    required this.removedPhotoUrls,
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
        $PendingSpotsTable.$convertercategory.toSql(category),
      );
    }
    map['address'] = Variable<String>(address);
    map['latitude'] = Variable<double>(latitude);
    map['longitude'] = Variable<double>(longitude);
    map['author_id'] = Variable<String>(authorId);
    map['author_name'] = Variable<String>(authorName);
    {
      map['tags'] = Variable<String>(
        $PendingSpotsTable.$convertertags.toSql(tags),
      );
    }
    {
      map['status'] = Variable<String>(
        $PendingSpotsTable.$converterstatus.toSql(status),
      );
    }
    map['is_edit'] = Variable<bool>(isEdit);
    {
      map['removed_photo_urls'] = Variable<String>(
        $PendingSpotsTable.$converterremovedPhotoUrls.toSql(removedPhotoUrls),
      );
    }
    {
      map['created_at'] = Variable<int>(
        $PendingSpotsTable.$convertercreatedAt.toSql(createdAt),
      );
    }
    return map;
  }

  PendingSpotsCompanion toCompanion(bool nullToAbsent) {
    return PendingSpotsCompanion(
      id: Value(id),
      title: Value(title),
      description: Value(description),
      category: Value(category),
      address: Value(address),
      latitude: Value(latitude),
      longitude: Value(longitude),
      authorId: Value(authorId),
      authorName: Value(authorName),
      tags: Value(tags),
      status: Value(status),
      isEdit: Value(isEdit),
      removedPhotoUrls: Value(removedPhotoUrls),
      createdAt: Value(createdAt),
    );
  }

  factory PendingSpotRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return PendingSpotRow(
      id: serializer.fromJson<String>(json['id']),
      title: serializer.fromJson<String>(json['title']),
      description: serializer.fromJson<String>(json['description']),
      category: $PendingSpotsTable.$convertercategory.fromJson(
        serializer.fromJson<String>(json['category']),
      ),
      address: serializer.fromJson<String>(json['address']),
      latitude: serializer.fromJson<double>(json['latitude']),
      longitude: serializer.fromJson<double>(json['longitude']),
      authorId: serializer.fromJson<String>(json['authorId']),
      authorName: serializer.fromJson<String>(json['authorName']),
      tags: serializer.fromJson<List<String>>(json['tags']),
      status: $PendingSpotsTable.$converterstatus.fromJson(
        serializer.fromJson<String>(json['status']),
      ),
      isEdit: serializer.fromJson<bool>(json['isEdit']),
      removedPhotoUrls: serializer.fromJson<List<String>>(
        json['removedPhotoUrls'],
      ),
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
        $PendingSpotsTable.$convertercategory.toJson(category),
      ),
      'address': serializer.toJson<String>(address),
      'latitude': serializer.toJson<double>(latitude),
      'longitude': serializer.toJson<double>(longitude),
      'authorId': serializer.toJson<String>(authorId),
      'authorName': serializer.toJson<String>(authorName),
      'tags': serializer.toJson<List<String>>(tags),
      'status': serializer.toJson<String>(
        $PendingSpotsTable.$converterstatus.toJson(status),
      ),
      'isEdit': serializer.toJson<bool>(isEdit),
      'removedPhotoUrls': serializer.toJson<List<String>>(removedPhotoUrls),
      'createdAt': serializer.toJson<DateTime>(createdAt),
    };
  }

  PendingSpotRow copyWith({
    String? id,
    String? title,
    String? description,
    SpotCategory? category,
    String? address,
    double? latitude,
    double? longitude,
    String? authorId,
    String? authorName,
    List<String>? tags,
    PendingSpotStatus? status,
    bool? isEdit,
    List<String>? removedPhotoUrls,
    DateTime? createdAt,
  }) => PendingSpotRow(
    id: id ?? this.id,
    title: title ?? this.title,
    description: description ?? this.description,
    category: category ?? this.category,
    address: address ?? this.address,
    latitude: latitude ?? this.latitude,
    longitude: longitude ?? this.longitude,
    authorId: authorId ?? this.authorId,
    authorName: authorName ?? this.authorName,
    tags: tags ?? this.tags,
    status: status ?? this.status,
    isEdit: isEdit ?? this.isEdit,
    removedPhotoUrls: removedPhotoUrls ?? this.removedPhotoUrls,
    createdAt: createdAt ?? this.createdAt,
  );
  PendingSpotRow copyWithCompanion(PendingSpotsCompanion data) {
    return PendingSpotRow(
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
      tags: data.tags.present ? data.tags.value : this.tags,
      status: data.status.present ? data.status.value : this.status,
      isEdit: data.isEdit.present ? data.isEdit.value : this.isEdit,
      removedPhotoUrls: data.removedPhotoUrls.present
          ? data.removedPhotoUrls.value
          : this.removedPhotoUrls,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('PendingSpotRow(')
          ..write('id: $id, ')
          ..write('title: $title, ')
          ..write('description: $description, ')
          ..write('category: $category, ')
          ..write('address: $address, ')
          ..write('latitude: $latitude, ')
          ..write('longitude: $longitude, ')
          ..write('authorId: $authorId, ')
          ..write('authorName: $authorName, ')
          ..write('tags: $tags, ')
          ..write('status: $status, ')
          ..write('isEdit: $isEdit, ')
          ..write('removedPhotoUrls: $removedPhotoUrls, ')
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
    tags,
    status,
    isEdit,
    removedPhotoUrls,
    createdAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is PendingSpotRow &&
          other.id == this.id &&
          other.title == this.title &&
          other.description == this.description &&
          other.category == this.category &&
          other.address == this.address &&
          other.latitude == this.latitude &&
          other.longitude == this.longitude &&
          other.authorId == this.authorId &&
          other.authorName == this.authorName &&
          other.tags == this.tags &&
          other.status == this.status &&
          other.isEdit == this.isEdit &&
          other.removedPhotoUrls == this.removedPhotoUrls &&
          other.createdAt == this.createdAt);
}

class PendingSpotsCompanion extends UpdateCompanion<PendingSpotRow> {
  final Value<String> id;
  final Value<String> title;
  final Value<String> description;
  final Value<SpotCategory> category;
  final Value<String> address;
  final Value<double> latitude;
  final Value<double> longitude;
  final Value<String> authorId;
  final Value<String> authorName;
  final Value<List<String>> tags;
  final Value<PendingSpotStatus> status;
  final Value<bool> isEdit;
  final Value<List<String>> removedPhotoUrls;
  final Value<DateTime> createdAt;
  final Value<int> rowid;
  const PendingSpotsCompanion({
    this.id = const Value.absent(),
    this.title = const Value.absent(),
    this.description = const Value.absent(),
    this.category = const Value.absent(),
    this.address = const Value.absent(),
    this.latitude = const Value.absent(),
    this.longitude = const Value.absent(),
    this.authorId = const Value.absent(),
    this.authorName = const Value.absent(),
    this.tags = const Value.absent(),
    this.status = const Value.absent(),
    this.isEdit = const Value.absent(),
    this.removedPhotoUrls = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  PendingSpotsCompanion.insert({
    required String id,
    required String title,
    required String description,
    required SpotCategory category,
    required String address,
    required double latitude,
    required double longitude,
    required String authorId,
    required String authorName,
    required List<String> tags,
    required PendingSpotStatus status,
    required bool isEdit,
    required List<String> removedPhotoUrls,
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
       tags = Value(tags),
       status = Value(status),
       isEdit = Value(isEdit),
       removedPhotoUrls = Value(removedPhotoUrls),
       createdAt = Value(createdAt);
  static Insertable<PendingSpotRow> custom({
    Expression<String>? id,
    Expression<String>? title,
    Expression<String>? description,
    Expression<String>? category,
    Expression<String>? address,
    Expression<double>? latitude,
    Expression<double>? longitude,
    Expression<String>? authorId,
    Expression<String>? authorName,
    Expression<String>? tags,
    Expression<String>? status,
    Expression<bool>? isEdit,
    Expression<String>? removedPhotoUrls,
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
      if (tags != null) 'tags': tags,
      if (status != null) 'status': status,
      if (isEdit != null) 'is_edit': isEdit,
      if (removedPhotoUrls != null) 'removed_photo_urls': removedPhotoUrls,
      if (createdAt != null) 'created_at': createdAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  PendingSpotsCompanion copyWith({
    Value<String>? id,
    Value<String>? title,
    Value<String>? description,
    Value<SpotCategory>? category,
    Value<String>? address,
    Value<double>? latitude,
    Value<double>? longitude,
    Value<String>? authorId,
    Value<String>? authorName,
    Value<List<String>>? tags,
    Value<PendingSpotStatus>? status,
    Value<bool>? isEdit,
    Value<List<String>>? removedPhotoUrls,
    Value<DateTime>? createdAt,
    Value<int>? rowid,
  }) {
    return PendingSpotsCompanion(
      id: id ?? this.id,
      title: title ?? this.title,
      description: description ?? this.description,
      category: category ?? this.category,
      address: address ?? this.address,
      latitude: latitude ?? this.latitude,
      longitude: longitude ?? this.longitude,
      authorId: authorId ?? this.authorId,
      authorName: authorName ?? this.authorName,
      tags: tags ?? this.tags,
      status: status ?? this.status,
      isEdit: isEdit ?? this.isEdit,
      removedPhotoUrls: removedPhotoUrls ?? this.removedPhotoUrls,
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
        $PendingSpotsTable.$convertercategory.toSql(category.value),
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
    if (tags.present) {
      map['tags'] = Variable<String>(
        $PendingSpotsTable.$convertertags.toSql(tags.value),
      );
    }
    if (status.present) {
      map['status'] = Variable<String>(
        $PendingSpotsTable.$converterstatus.toSql(status.value),
      );
    }
    if (isEdit.present) {
      map['is_edit'] = Variable<bool>(isEdit.value);
    }
    if (removedPhotoUrls.present) {
      map['removed_photo_urls'] = Variable<String>(
        $PendingSpotsTable.$converterremovedPhotoUrls.toSql(
          removedPhotoUrls.value,
        ),
      );
    }
    if (createdAt.present) {
      map['created_at'] = Variable<int>(
        $PendingSpotsTable.$convertercreatedAt.toSql(createdAt.value),
      );
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('PendingSpotsCompanion(')
          ..write('id: $id, ')
          ..write('title: $title, ')
          ..write('description: $description, ')
          ..write('category: $category, ')
          ..write('address: $address, ')
          ..write('latitude: $latitude, ')
          ..write('longitude: $longitude, ')
          ..write('authorId: $authorId, ')
          ..write('authorName: $authorName, ')
          ..write('tags: $tags, ')
          ..write('status: $status, ')
          ..write('isEdit: $isEdit, ')
          ..write('removedPhotoUrls: $removedPhotoUrls, ')
          ..write('createdAt: $createdAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $PendingPhotosTable extends PendingPhotos
    with TableInfo<$PendingPhotosTable, PendingPhotoRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $PendingPhotosTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _spotIdMeta = const VerificationMeta('spotId');
  @override
  late final GeneratedColumn<String> spotId = GeneratedColumn<String>(
    'spot_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _positionMeta = const VerificationMeta(
    'position',
  );
  @override
  late final GeneratedColumn<int> position = GeneratedColumn<int>(
    'position',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _fileNameMeta = const VerificationMeta(
    'fileName',
  );
  @override
  late final GeneratedColumn<String> fileName = GeneratedColumn<String>(
    'file_name',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _contentTypeMeta = const VerificationMeta(
    'contentType',
  );
  @override
  late final GeneratedColumn<String> contentType = GeneratedColumn<String>(
    'content_type',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _uploadedUrlMeta = const VerificationMeta(
    'uploadedUrl',
  );
  @override
  late final GeneratedColumn<String> uploadedUrl = GeneratedColumn<String>(
    'uploaded_url',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    spotId,
    position,
    fileName,
    contentType,
    uploadedUrl,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'pending_photos';
  @override
  VerificationContext validateIntegrity(
    Insertable<PendingPhotoRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('spot_id')) {
      context.handle(
        _spotIdMeta,
        spotId.isAcceptableOrUnknown(data['spot_id']!, _spotIdMeta),
      );
    } else if (isInserting) {
      context.missing(_spotIdMeta);
    }
    if (data.containsKey('position')) {
      context.handle(
        _positionMeta,
        position.isAcceptableOrUnknown(data['position']!, _positionMeta),
      );
    } else if (isInserting) {
      context.missing(_positionMeta);
    }
    if (data.containsKey('file_name')) {
      context.handle(
        _fileNameMeta,
        fileName.isAcceptableOrUnknown(data['file_name']!, _fileNameMeta),
      );
    }
    if (data.containsKey('content_type')) {
      context.handle(
        _contentTypeMeta,
        contentType.isAcceptableOrUnknown(
          data['content_type']!,
          _contentTypeMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_contentTypeMeta);
    }
    if (data.containsKey('uploaded_url')) {
      context.handle(
        _uploadedUrlMeta,
        uploadedUrl.isAcceptableOrUnknown(
          data['uploaded_url']!,
          _uploadedUrlMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {spotId, position};
  @override
  PendingPhotoRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return PendingPhotoRow(
      spotId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}spot_id'],
      )!,
      position: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}position'],
      )!,
      fileName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}file_name'],
      ),
      contentType: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}content_type'],
      )!,
      uploadedUrl: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}uploaded_url'],
      ),
    );
  }

  @override
  $PendingPhotosTable createAlias(String alias) {
    return $PendingPhotosTable(attachedDatabase, alias);
  }
}

class PendingPhotoRow extends DataClass implements Insertable<PendingPhotoRow> {
  final String spotId;
  final int position;

  /// `null` : photo déjà en ligne, aucun fichier local.
  final String? fileName;
  final String contentType;
  final String? uploadedUrl;
  const PendingPhotoRow({
    required this.spotId,
    required this.position,
    this.fileName,
    required this.contentType,
    this.uploadedUrl,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['spot_id'] = Variable<String>(spotId);
    map['position'] = Variable<int>(position);
    if (!nullToAbsent || fileName != null) {
      map['file_name'] = Variable<String>(fileName);
    }
    map['content_type'] = Variable<String>(contentType);
    if (!nullToAbsent || uploadedUrl != null) {
      map['uploaded_url'] = Variable<String>(uploadedUrl);
    }
    return map;
  }

  PendingPhotosCompanion toCompanion(bool nullToAbsent) {
    return PendingPhotosCompanion(
      spotId: Value(spotId),
      position: Value(position),
      fileName: fileName == null && nullToAbsent
          ? const Value.absent()
          : Value(fileName),
      contentType: Value(contentType),
      uploadedUrl: uploadedUrl == null && nullToAbsent
          ? const Value.absent()
          : Value(uploadedUrl),
    );
  }

  factory PendingPhotoRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return PendingPhotoRow(
      spotId: serializer.fromJson<String>(json['spotId']),
      position: serializer.fromJson<int>(json['position']),
      fileName: serializer.fromJson<String?>(json['fileName']),
      contentType: serializer.fromJson<String>(json['contentType']),
      uploadedUrl: serializer.fromJson<String?>(json['uploadedUrl']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'spotId': serializer.toJson<String>(spotId),
      'position': serializer.toJson<int>(position),
      'fileName': serializer.toJson<String?>(fileName),
      'contentType': serializer.toJson<String>(contentType),
      'uploadedUrl': serializer.toJson<String?>(uploadedUrl),
    };
  }

  PendingPhotoRow copyWith({
    String? spotId,
    int? position,
    Value<String?> fileName = const Value.absent(),
    String? contentType,
    Value<String?> uploadedUrl = const Value.absent(),
  }) => PendingPhotoRow(
    spotId: spotId ?? this.spotId,
    position: position ?? this.position,
    fileName: fileName.present ? fileName.value : this.fileName,
    contentType: contentType ?? this.contentType,
    uploadedUrl: uploadedUrl.present ? uploadedUrl.value : this.uploadedUrl,
  );
  PendingPhotoRow copyWithCompanion(PendingPhotosCompanion data) {
    return PendingPhotoRow(
      spotId: data.spotId.present ? data.spotId.value : this.spotId,
      position: data.position.present ? data.position.value : this.position,
      fileName: data.fileName.present ? data.fileName.value : this.fileName,
      contentType: data.contentType.present
          ? data.contentType.value
          : this.contentType,
      uploadedUrl: data.uploadedUrl.present
          ? data.uploadedUrl.value
          : this.uploadedUrl,
    );
  }

  @override
  String toString() {
    return (StringBuffer('PendingPhotoRow(')
          ..write('spotId: $spotId, ')
          ..write('position: $position, ')
          ..write('fileName: $fileName, ')
          ..write('contentType: $contentType, ')
          ..write('uploadedUrl: $uploadedUrl')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(spotId, position, fileName, contentType, uploadedUrl);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is PendingPhotoRow &&
          other.spotId == this.spotId &&
          other.position == this.position &&
          other.fileName == this.fileName &&
          other.contentType == this.contentType &&
          other.uploadedUrl == this.uploadedUrl);
}

class PendingPhotosCompanion extends UpdateCompanion<PendingPhotoRow> {
  final Value<String> spotId;
  final Value<int> position;
  final Value<String?> fileName;
  final Value<String> contentType;
  final Value<String?> uploadedUrl;
  final Value<int> rowid;
  const PendingPhotosCompanion({
    this.spotId = const Value.absent(),
    this.position = const Value.absent(),
    this.fileName = const Value.absent(),
    this.contentType = const Value.absent(),
    this.uploadedUrl = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  PendingPhotosCompanion.insert({
    required String spotId,
    required int position,
    this.fileName = const Value.absent(),
    required String contentType,
    this.uploadedUrl = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : spotId = Value(spotId),
       position = Value(position),
       contentType = Value(contentType);
  static Insertable<PendingPhotoRow> custom({
    Expression<String>? spotId,
    Expression<int>? position,
    Expression<String>? fileName,
    Expression<String>? contentType,
    Expression<String>? uploadedUrl,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (spotId != null) 'spot_id': spotId,
      if (position != null) 'position': position,
      if (fileName != null) 'file_name': fileName,
      if (contentType != null) 'content_type': contentType,
      if (uploadedUrl != null) 'uploaded_url': uploadedUrl,
      if (rowid != null) 'rowid': rowid,
    });
  }

  PendingPhotosCompanion copyWith({
    Value<String>? spotId,
    Value<int>? position,
    Value<String?>? fileName,
    Value<String>? contentType,
    Value<String?>? uploadedUrl,
    Value<int>? rowid,
  }) {
    return PendingPhotosCompanion(
      spotId: spotId ?? this.spotId,
      position: position ?? this.position,
      fileName: fileName ?? this.fileName,
      contentType: contentType ?? this.contentType,
      uploadedUrl: uploadedUrl ?? this.uploadedUrl,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (spotId.present) {
      map['spot_id'] = Variable<String>(spotId.value);
    }
    if (position.present) {
      map['position'] = Variable<int>(position.value);
    }
    if (fileName.present) {
      map['file_name'] = Variable<String>(fileName.value);
    }
    if (contentType.present) {
      map['content_type'] = Variable<String>(contentType.value);
    }
    if (uploadedUrl.present) {
      map['uploaded_url'] = Variable<String>(uploadedUrl.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('PendingPhotosCompanion(')
          ..write('spotId: $spotId, ')
          ..write('position: $position, ')
          ..write('fileName: $fileName, ')
          ..write('contentType: $contentType, ')
          ..write('uploadedUrl: $uploadedUrl, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

abstract class _$AppDatabase extends GeneratedDatabase {
  _$AppDatabase(QueryExecutor e) : super(e);
  $AppDatabaseManager get managers => $AppDatabaseManager(this);
  late final $CachedSpotsTable cachedSpots = $CachedSpotsTable(this);
  late final $PendingSpotsTable pendingSpots = $PendingSpotsTable(this);
  late final $PendingPhotosTable pendingPhotos = $PendingPhotosTable(this);
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [
    cachedSpots,
    pendingSpots,
    pendingPhotos,
  ];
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
typedef $$PendingSpotsTableCreateCompanionBuilder =
    PendingSpotsCompanion Function({
      required String id,
      required String title,
      required String description,
      required SpotCategory category,
      required String address,
      required double latitude,
      required double longitude,
      required String authorId,
      required String authorName,
      required List<String> tags,
      required PendingSpotStatus status,
      required bool isEdit,
      required List<String> removedPhotoUrls,
      required DateTime createdAt,
      Value<int> rowid,
    });
typedef $$PendingSpotsTableUpdateCompanionBuilder =
    PendingSpotsCompanion Function({
      Value<String> id,
      Value<String> title,
      Value<String> description,
      Value<SpotCategory> category,
      Value<String> address,
      Value<double> latitude,
      Value<double> longitude,
      Value<String> authorId,
      Value<String> authorName,
      Value<List<String>> tags,
      Value<PendingSpotStatus> status,
      Value<bool> isEdit,
      Value<List<String>> removedPhotoUrls,
      Value<DateTime> createdAt,
      Value<int> rowid,
    });

class $$PendingSpotsTableFilterComposer
    extends Composer<_$AppDatabase, $PendingSpotsTable> {
  $$PendingSpotsTableFilterComposer({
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

  ColumnWithTypeConverterFilters<List<String>, List<String>, String> get tags =>
      $composableBuilder(
        column: $table.tags,
        builder: (column) => ColumnWithTypeConverterFilters(column),
      );

  ColumnWithTypeConverterFilters<PendingSpotStatus, PendingSpotStatus, String>
  get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnWithTypeConverterFilters(column),
  );

  ColumnFilters<bool> get isEdit => $composableBuilder(
    column: $table.isEdit,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<List<String>, List<String>, String>
  get removedPhotoUrls => $composableBuilder(
    column: $table.removedPhotoUrls,
    builder: (column) => ColumnWithTypeConverterFilters(column),
  );

  ColumnWithTypeConverterFilters<DateTime, DateTime, int> get createdAt =>
      $composableBuilder(
        column: $table.createdAt,
        builder: (column) => ColumnWithTypeConverterFilters(column),
      );
}

class $$PendingSpotsTableOrderingComposer
    extends Composer<_$AppDatabase, $PendingSpotsTable> {
  $$PendingSpotsTableOrderingComposer({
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

  ColumnOrderings<String> get tags => $composableBuilder(
    column: $table.tags,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isEdit => $composableBuilder(
    column: $table.isEdit,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get removedPhotoUrls => $composableBuilder(
    column: $table.removedPhotoUrls,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$PendingSpotsTableAnnotationComposer
    extends Composer<_$AppDatabase, $PendingSpotsTable> {
  $$PendingSpotsTableAnnotationComposer({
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

  GeneratedColumnWithTypeConverter<List<String>, String> get tags =>
      $composableBuilder(column: $table.tags, builder: (column) => column);

  GeneratedColumnWithTypeConverter<PendingSpotStatus, String> get status =>
      $composableBuilder(column: $table.status, builder: (column) => column);

  GeneratedColumn<bool> get isEdit =>
      $composableBuilder(column: $table.isEdit, builder: (column) => column);

  GeneratedColumnWithTypeConverter<List<String>, String> get removedPhotoUrls =>
      $composableBuilder(
        column: $table.removedPhotoUrls,
        builder: (column) => column,
      );

  GeneratedColumnWithTypeConverter<DateTime, int> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);
}

class $$PendingSpotsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $PendingSpotsTable,
          PendingSpotRow,
          $$PendingSpotsTableFilterComposer,
          $$PendingSpotsTableOrderingComposer,
          $$PendingSpotsTableAnnotationComposer,
          $$PendingSpotsTableCreateCompanionBuilder,
          $$PendingSpotsTableUpdateCompanionBuilder,
          (
            PendingSpotRow,
            BaseReferences<_$AppDatabase, $PendingSpotsTable, PendingSpotRow>,
          ),
          PendingSpotRow,
          PrefetchHooks Function()
        > {
  $$PendingSpotsTableTableManager(_$AppDatabase db, $PendingSpotsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$PendingSpotsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$PendingSpotsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$PendingSpotsTableAnnotationComposer($db: db, $table: table),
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
                Value<List<String>> tags = const Value.absent(),
                Value<PendingSpotStatus> status = const Value.absent(),
                Value<bool> isEdit = const Value.absent(),
                Value<List<String>> removedPhotoUrls = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => PendingSpotsCompanion(
                id: id,
                title: title,
                description: description,
                category: category,
                address: address,
                latitude: latitude,
                longitude: longitude,
                authorId: authorId,
                authorName: authorName,
                tags: tags,
                status: status,
                isEdit: isEdit,
                removedPhotoUrls: removedPhotoUrls,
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
                required List<String> tags,
                required PendingSpotStatus status,
                required bool isEdit,
                required List<String> removedPhotoUrls,
                required DateTime createdAt,
                Value<int> rowid = const Value.absent(),
              }) => PendingSpotsCompanion.insert(
                id: id,
                title: title,
                description: description,
                category: category,
                address: address,
                latitude: latitude,
                longitude: longitude,
                authorId: authorId,
                authorName: authorName,
                tags: tags,
                status: status,
                isEdit: isEdit,
                removedPhotoUrls: removedPhotoUrls,
                createdAt: createdAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$PendingSpotsTable, PendingSpotRow>(table),
                  BaseReferences<
                    _$AppDatabase,
                    $PendingSpotsTable,
                    PendingSpotRow
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$PendingSpotsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $PendingSpotsTable,
      PendingSpotRow,
      $$PendingSpotsTableFilterComposer,
      $$PendingSpotsTableOrderingComposer,
      $$PendingSpotsTableAnnotationComposer,
      $$PendingSpotsTableCreateCompanionBuilder,
      $$PendingSpotsTableUpdateCompanionBuilder,
      (
        PendingSpotRow,
        BaseReferences<_$AppDatabase, $PendingSpotsTable, PendingSpotRow>,
      ),
      PendingSpotRow,
      PrefetchHooks Function()
    >;
typedef $$PendingPhotosTableCreateCompanionBuilder =
    PendingPhotosCompanion Function({
      required String spotId,
      required int position,
      Value<String?> fileName,
      required String contentType,
      Value<String?> uploadedUrl,
      Value<int> rowid,
    });
typedef $$PendingPhotosTableUpdateCompanionBuilder =
    PendingPhotosCompanion Function({
      Value<String> spotId,
      Value<int> position,
      Value<String?> fileName,
      Value<String> contentType,
      Value<String?> uploadedUrl,
      Value<int> rowid,
    });

class $$PendingPhotosTableFilterComposer
    extends Composer<_$AppDatabase, $PendingPhotosTable> {
  $$PendingPhotosTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get spotId => $composableBuilder(
    column: $table.spotId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get position => $composableBuilder(
    column: $table.position,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get fileName => $composableBuilder(
    column: $table.fileName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get contentType => $composableBuilder(
    column: $table.contentType,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get uploadedUrl => $composableBuilder(
    column: $table.uploadedUrl,
    builder: (column) => ColumnFilters(column),
  );
}

class $$PendingPhotosTableOrderingComposer
    extends Composer<_$AppDatabase, $PendingPhotosTable> {
  $$PendingPhotosTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get spotId => $composableBuilder(
    column: $table.spotId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get position => $composableBuilder(
    column: $table.position,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get fileName => $composableBuilder(
    column: $table.fileName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get contentType => $composableBuilder(
    column: $table.contentType,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get uploadedUrl => $composableBuilder(
    column: $table.uploadedUrl,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$PendingPhotosTableAnnotationComposer
    extends Composer<_$AppDatabase, $PendingPhotosTable> {
  $$PendingPhotosTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get spotId =>
      $composableBuilder(column: $table.spotId, builder: (column) => column);

  GeneratedColumn<int> get position =>
      $composableBuilder(column: $table.position, builder: (column) => column);

  GeneratedColumn<String> get fileName =>
      $composableBuilder(column: $table.fileName, builder: (column) => column);

  GeneratedColumn<String> get contentType => $composableBuilder(
    column: $table.contentType,
    builder: (column) => column,
  );

  GeneratedColumn<String> get uploadedUrl => $composableBuilder(
    column: $table.uploadedUrl,
    builder: (column) => column,
  );
}

class $$PendingPhotosTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $PendingPhotosTable,
          PendingPhotoRow,
          $$PendingPhotosTableFilterComposer,
          $$PendingPhotosTableOrderingComposer,
          $$PendingPhotosTableAnnotationComposer,
          $$PendingPhotosTableCreateCompanionBuilder,
          $$PendingPhotosTableUpdateCompanionBuilder,
          (
            PendingPhotoRow,
            BaseReferences<_$AppDatabase, $PendingPhotosTable, PendingPhotoRow>,
          ),
          PendingPhotoRow,
          PrefetchHooks Function()
        > {
  $$PendingPhotosTableTableManager(_$AppDatabase db, $PendingPhotosTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$PendingPhotosTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$PendingPhotosTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$PendingPhotosTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> spotId = const Value.absent(),
                Value<int> position = const Value.absent(),
                Value<String?> fileName = const Value.absent(),
                Value<String> contentType = const Value.absent(),
                Value<String?> uploadedUrl = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => PendingPhotosCompanion(
                spotId: spotId,
                position: position,
                fileName: fileName,
                contentType: contentType,
                uploadedUrl: uploadedUrl,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String spotId,
                required int position,
                Value<String?> fileName = const Value.absent(),
                required String contentType,
                Value<String?> uploadedUrl = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => PendingPhotosCompanion.insert(
                spotId: spotId,
                position: position,
                fileName: fileName,
                contentType: contentType,
                uploadedUrl: uploadedUrl,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$PendingPhotosTable, PendingPhotoRow>(table),
                  BaseReferences<
                    _$AppDatabase,
                    $PendingPhotosTable,
                    PendingPhotoRow
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$PendingPhotosTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $PendingPhotosTable,
      PendingPhotoRow,
      $$PendingPhotosTableFilterComposer,
      $$PendingPhotosTableOrderingComposer,
      $$PendingPhotosTableAnnotationComposer,
      $$PendingPhotosTableCreateCompanionBuilder,
      $$PendingPhotosTableUpdateCompanionBuilder,
      (
        PendingPhotoRow,
        BaseReferences<_$AppDatabase, $PendingPhotosTable, PendingPhotoRow>,
      ),
      PendingPhotoRow,
      PrefetchHooks Function()
    >;

class $AppDatabaseManager {
  final _$AppDatabase _db;
  $AppDatabaseManager(this._db);
  $$CachedSpotsTableTableManager get cachedSpots =>
      $$CachedSpotsTableTableManager(_db, _db.cachedSpots);
  $$PendingSpotsTableTableManager get pendingSpots =>
      $$PendingSpotsTableTableManager(_db, _db.pendingSpots);
  $$PendingPhotosTableTableManager get pendingPhotos =>
      $$PendingPhotosTableTableManager(_db, _db.pendingPhotos);
}
