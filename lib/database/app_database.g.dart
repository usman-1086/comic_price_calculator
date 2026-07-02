// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_database.dart';

// ignore_for_file: type=lint
class $ComicCollectionTable extends ComicCollection
    with TableInfo<$ComicCollectionTable, ComicCollectionData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ComicCollectionTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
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
  static const VerificationMeta _priceMeta = const VerificationMeta('price');
  @override
  late final GeneratedColumn<String> price = GeneratedColumn<String>(
    'price',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _publisherMeta = const VerificationMeta(
    'publisher',
  );
  @override
  late final GeneratedColumn<String> publisher = GeneratedColumn<String>(
    'publisher',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _yearMeta = const VerificationMeta('year');
  @override
  late final GeneratedColumn<String> year = GeneratedColumn<String>(
    'year',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _issueNumberMeta = const VerificationMeta(
    'issueNumber',
  );
  @override
  late final GeneratedColumn<String> issueNumber = GeneratedColumn<String>(
    'issue_number',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _eraMeta = const VerificationMeta('era');
  @override
  late final GeneratedColumn<String> era = GeneratedColumn<String>(
    'era',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _rarityScoreMeta = const VerificationMeta(
    'rarityScore',
  );
  @override
  late final GeneratedColumn<int> rarityScore = GeneratedColumn<int>(
    'rarity_score',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _rarityLabelMeta = const VerificationMeta(
    'rarityLabel',
  );
  @override
  late final GeneratedColumn<String> rarityLabel = GeneratedColumn<String>(
    'rarity_label',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _charactersMeta = const VerificationMeta(
    'characters',
  );
  @override
  late final GeneratedColumn<String> characters = GeneratedColumn<String>(
    'characters',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _keyFactsMeta = const VerificationMeta(
    'keyFacts',
  );
  @override
  late final GeneratedColumn<String> keyFacts = GeneratedColumn<String>(
    'key_facts',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _ebayLowMeta = const VerificationMeta(
    'ebayLow',
  );
  @override
  late final GeneratedColumn<String> ebayLow = GeneratedColumn<String>(
    'ebay_low',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _ebayAvgMeta = const VerificationMeta(
    'ebayAvg',
  );
  @override
  late final GeneratedColumn<String> ebayAvg = GeneratedColumn<String>(
    'ebay_avg',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _ebayHighMeta = const VerificationMeta(
    'ebayHigh',
  );
  @override
  late final GeneratedColumn<String> ebayHigh = GeneratedColumn<String>(
    'ebay_high',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _imageBytesMeta = const VerificationMeta(
    'imageBytes',
  );
  @override
  late final GeneratedColumn<Uint8List> imageBytes = GeneratedColumn<Uint8List>(
    'image_bytes',
    aliasedName,
    false,
    type: DriftSqlType.blob,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    title,
    price,
    publisher,
    year,
    issueNumber,
    era,
    rarityScore,
    rarityLabel,
    characters,
    keyFacts,
    ebayLow,
    ebayAvg,
    ebayHigh,
    imageBytes,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'comic_collection';
  @override
  VerificationContext validateIntegrity(
    Insertable<ComicCollectionData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('title')) {
      context.handle(
        _titleMeta,
        title.isAcceptableOrUnknown(data['title']!, _titleMeta),
      );
    } else if (isInserting) {
      context.missing(_titleMeta);
    }
    if (data.containsKey('price')) {
      context.handle(
        _priceMeta,
        price.isAcceptableOrUnknown(data['price']!, _priceMeta),
      );
    } else if (isInserting) {
      context.missing(_priceMeta);
    }
    if (data.containsKey('publisher')) {
      context.handle(
        _publisherMeta,
        publisher.isAcceptableOrUnknown(data['publisher']!, _publisherMeta),
      );
    } else if (isInserting) {
      context.missing(_publisherMeta);
    }
    if (data.containsKey('year')) {
      context.handle(
        _yearMeta,
        year.isAcceptableOrUnknown(data['year']!, _yearMeta),
      );
    } else if (isInserting) {
      context.missing(_yearMeta);
    }
    if (data.containsKey('issue_number')) {
      context.handle(
        _issueNumberMeta,
        issueNumber.isAcceptableOrUnknown(
          data['issue_number']!,
          _issueNumberMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_issueNumberMeta);
    }
    if (data.containsKey('era')) {
      context.handle(
        _eraMeta,
        era.isAcceptableOrUnknown(data['era']!, _eraMeta),
      );
    } else if (isInserting) {
      context.missing(_eraMeta);
    }
    if (data.containsKey('rarity_score')) {
      context.handle(
        _rarityScoreMeta,
        rarityScore.isAcceptableOrUnknown(
          data['rarity_score']!,
          _rarityScoreMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_rarityScoreMeta);
    }
    if (data.containsKey('rarity_label')) {
      context.handle(
        _rarityLabelMeta,
        rarityLabel.isAcceptableOrUnknown(
          data['rarity_label']!,
          _rarityLabelMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_rarityLabelMeta);
    }
    if (data.containsKey('characters')) {
      context.handle(
        _charactersMeta,
        characters.isAcceptableOrUnknown(data['characters']!, _charactersMeta),
      );
    } else if (isInserting) {
      context.missing(_charactersMeta);
    }
    if (data.containsKey('key_facts')) {
      context.handle(
        _keyFactsMeta,
        keyFacts.isAcceptableOrUnknown(data['key_facts']!, _keyFactsMeta),
      );
    } else if (isInserting) {
      context.missing(_keyFactsMeta);
    }
    if (data.containsKey('ebay_low')) {
      context.handle(
        _ebayLowMeta,
        ebayLow.isAcceptableOrUnknown(data['ebay_low']!, _ebayLowMeta),
      );
    } else if (isInserting) {
      context.missing(_ebayLowMeta);
    }
    if (data.containsKey('ebay_avg')) {
      context.handle(
        _ebayAvgMeta,
        ebayAvg.isAcceptableOrUnknown(data['ebay_avg']!, _ebayAvgMeta),
      );
    } else if (isInserting) {
      context.missing(_ebayAvgMeta);
    }
    if (data.containsKey('ebay_high')) {
      context.handle(
        _ebayHighMeta,
        ebayHigh.isAcceptableOrUnknown(data['ebay_high']!, _ebayHighMeta),
      );
    } else if (isInserting) {
      context.missing(_ebayHighMeta);
    }
    if (data.containsKey('image_bytes')) {
      context.handle(
        _imageBytesMeta,
        imageBytes.isAcceptableOrUnknown(data['image_bytes']!, _imageBytesMeta),
      );
    } else if (isInserting) {
      context.missing(_imageBytesMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  ComicCollectionData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ComicCollectionData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      title: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}title'],
      )!,
      price: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}price'],
      )!,
      publisher: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}publisher'],
      )!,
      year: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}year'],
      )!,
      issueNumber: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}issue_number'],
      )!,
      era: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}era'],
      )!,
      rarityScore: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}rarity_score'],
      )!,
      rarityLabel: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}rarity_label'],
      )!,
      characters: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}characters'],
      )!,
      keyFacts: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}key_facts'],
      )!,
      ebayLow: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}ebay_low'],
      )!,
      ebayAvg: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}ebay_avg'],
      )!,
      ebayHigh: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}ebay_high'],
      )!,
      imageBytes: attachedDatabase.typeMapping.read(
        DriftSqlType.blob,
        data['${effectivePrefix}image_bytes'],
      )!,
    );
  }

  @override
  $ComicCollectionTable createAlias(String alias) {
    return $ComicCollectionTable(attachedDatabase, alias);
  }
}

class ComicCollectionData extends DataClass
    implements Insertable<ComicCollectionData> {
  final int id;
  final String title;
  final String price;
  final String publisher;
  final String year;
  final String issueNumber;
  final String era;
  final int rarityScore;
  final String rarityLabel;
  final String characters;
  final String keyFacts;
  final String ebayLow;
  final String ebayAvg;
  final String ebayHigh;
  final Uint8List imageBytes;
  const ComicCollectionData({
    required this.id,
    required this.title,
    required this.price,
    required this.publisher,
    required this.year,
    required this.issueNumber,
    required this.era,
    required this.rarityScore,
    required this.rarityLabel,
    required this.characters,
    required this.keyFacts,
    required this.ebayLow,
    required this.ebayAvg,
    required this.ebayHigh,
    required this.imageBytes,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['title'] = Variable<String>(title);
    map['price'] = Variable<String>(price);
    map['publisher'] = Variable<String>(publisher);
    map['year'] = Variable<String>(year);
    map['issue_number'] = Variable<String>(issueNumber);
    map['era'] = Variable<String>(era);
    map['rarity_score'] = Variable<int>(rarityScore);
    map['rarity_label'] = Variable<String>(rarityLabel);
    map['characters'] = Variable<String>(characters);
    map['key_facts'] = Variable<String>(keyFacts);
    map['ebay_low'] = Variable<String>(ebayLow);
    map['ebay_avg'] = Variable<String>(ebayAvg);
    map['ebay_high'] = Variable<String>(ebayHigh);
    map['image_bytes'] = Variable<Uint8List>(imageBytes);
    return map;
  }

  ComicCollectionCompanion toCompanion(bool nullToAbsent) {
    return ComicCollectionCompanion(
      id: Value(id),
      title: Value(title),
      price: Value(price),
      publisher: Value(publisher),
      year: Value(year),
      issueNumber: Value(issueNumber),
      era: Value(era),
      rarityScore: Value(rarityScore),
      rarityLabel: Value(rarityLabel),
      characters: Value(characters),
      keyFacts: Value(keyFacts),
      ebayLow: Value(ebayLow),
      ebayAvg: Value(ebayAvg),
      ebayHigh: Value(ebayHigh),
      imageBytes: Value(imageBytes),
    );
  }

  factory ComicCollectionData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ComicCollectionData(
      id: serializer.fromJson<int>(json['id']),
      title: serializer.fromJson<String>(json['title']),
      price: serializer.fromJson<String>(json['price']),
      publisher: serializer.fromJson<String>(json['publisher']),
      year: serializer.fromJson<String>(json['year']),
      issueNumber: serializer.fromJson<String>(json['issueNumber']),
      era: serializer.fromJson<String>(json['era']),
      rarityScore: serializer.fromJson<int>(json['rarityScore']),
      rarityLabel: serializer.fromJson<String>(json['rarityLabel']),
      characters: serializer.fromJson<String>(json['characters']),
      keyFacts: serializer.fromJson<String>(json['keyFacts']),
      ebayLow: serializer.fromJson<String>(json['ebayLow']),
      ebayAvg: serializer.fromJson<String>(json['ebayAvg']),
      ebayHigh: serializer.fromJson<String>(json['ebayHigh']),
      imageBytes: serializer.fromJson<Uint8List>(json['imageBytes']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'title': serializer.toJson<String>(title),
      'price': serializer.toJson<String>(price),
      'publisher': serializer.toJson<String>(publisher),
      'year': serializer.toJson<String>(year),
      'issueNumber': serializer.toJson<String>(issueNumber),
      'era': serializer.toJson<String>(era),
      'rarityScore': serializer.toJson<int>(rarityScore),
      'rarityLabel': serializer.toJson<String>(rarityLabel),
      'characters': serializer.toJson<String>(characters),
      'keyFacts': serializer.toJson<String>(keyFacts),
      'ebayLow': serializer.toJson<String>(ebayLow),
      'ebayAvg': serializer.toJson<String>(ebayAvg),
      'ebayHigh': serializer.toJson<String>(ebayHigh),
      'imageBytes': serializer.toJson<Uint8List>(imageBytes),
    };
  }

  ComicCollectionData copyWith({
    int? id,
    String? title,
    String? price,
    String? publisher,
    String? year,
    String? issueNumber,
    String? era,
    int? rarityScore,
    String? rarityLabel,
    String? characters,
    String? keyFacts,
    String? ebayLow,
    String? ebayAvg,
    String? ebayHigh,
    Uint8List? imageBytes,
  }) => ComicCollectionData(
    id: id ?? this.id,
    title: title ?? this.title,
    price: price ?? this.price,
    publisher: publisher ?? this.publisher,
    year: year ?? this.year,
    issueNumber: issueNumber ?? this.issueNumber,
    era: era ?? this.era,
    rarityScore: rarityScore ?? this.rarityScore,
    rarityLabel: rarityLabel ?? this.rarityLabel,
    characters: characters ?? this.characters,
    keyFacts: keyFacts ?? this.keyFacts,
    ebayLow: ebayLow ?? this.ebayLow,
    ebayAvg: ebayAvg ?? this.ebayAvg,
    ebayHigh: ebayHigh ?? this.ebayHigh,
    imageBytes: imageBytes ?? this.imageBytes,
  );
  ComicCollectionData copyWithCompanion(ComicCollectionCompanion data) {
    return ComicCollectionData(
      id: data.id.present ? data.id.value : this.id,
      title: data.title.present ? data.title.value : this.title,
      price: data.price.present ? data.price.value : this.price,
      publisher: data.publisher.present ? data.publisher.value : this.publisher,
      year: data.year.present ? data.year.value : this.year,
      issueNumber: data.issueNumber.present
          ? data.issueNumber.value
          : this.issueNumber,
      era: data.era.present ? data.era.value : this.era,
      rarityScore: data.rarityScore.present
          ? data.rarityScore.value
          : this.rarityScore,
      rarityLabel: data.rarityLabel.present
          ? data.rarityLabel.value
          : this.rarityLabel,
      characters: data.characters.present
          ? data.characters.value
          : this.characters,
      keyFacts: data.keyFacts.present ? data.keyFacts.value : this.keyFacts,
      ebayLow: data.ebayLow.present ? data.ebayLow.value : this.ebayLow,
      ebayAvg: data.ebayAvg.present ? data.ebayAvg.value : this.ebayAvg,
      ebayHigh: data.ebayHigh.present ? data.ebayHigh.value : this.ebayHigh,
      imageBytes: data.imageBytes.present
          ? data.imageBytes.value
          : this.imageBytes,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ComicCollectionData(')
          ..write('id: $id, ')
          ..write('title: $title, ')
          ..write('price: $price, ')
          ..write('publisher: $publisher, ')
          ..write('year: $year, ')
          ..write('issueNumber: $issueNumber, ')
          ..write('era: $era, ')
          ..write('rarityScore: $rarityScore, ')
          ..write('rarityLabel: $rarityLabel, ')
          ..write('characters: $characters, ')
          ..write('keyFacts: $keyFacts, ')
          ..write('ebayLow: $ebayLow, ')
          ..write('ebayAvg: $ebayAvg, ')
          ..write('ebayHigh: $ebayHigh, ')
          ..write('imageBytes: $imageBytes')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    title,
    price,
    publisher,
    year,
    issueNumber,
    era,
    rarityScore,
    rarityLabel,
    characters,
    keyFacts,
    ebayLow,
    ebayAvg,
    ebayHigh,
    $driftBlobEquality.hash(imageBytes),
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ComicCollectionData &&
          other.id == this.id &&
          other.title == this.title &&
          other.price == this.price &&
          other.publisher == this.publisher &&
          other.year == this.year &&
          other.issueNumber == this.issueNumber &&
          other.era == this.era &&
          other.rarityScore == this.rarityScore &&
          other.rarityLabel == this.rarityLabel &&
          other.characters == this.characters &&
          other.keyFacts == this.keyFacts &&
          other.ebayLow == this.ebayLow &&
          other.ebayAvg == this.ebayAvg &&
          other.ebayHigh == this.ebayHigh &&
          $driftBlobEquality.equals(other.imageBytes, this.imageBytes));
}

class ComicCollectionCompanion extends UpdateCompanion<ComicCollectionData> {
  final Value<int> id;
  final Value<String> title;
  final Value<String> price;
  final Value<String> publisher;
  final Value<String> year;
  final Value<String> issueNumber;
  final Value<String> era;
  final Value<int> rarityScore;
  final Value<String> rarityLabel;
  final Value<String> characters;
  final Value<String> keyFacts;
  final Value<String> ebayLow;
  final Value<String> ebayAvg;
  final Value<String> ebayHigh;
  final Value<Uint8List> imageBytes;
  const ComicCollectionCompanion({
    this.id = const Value.absent(),
    this.title = const Value.absent(),
    this.price = const Value.absent(),
    this.publisher = const Value.absent(),
    this.year = const Value.absent(),
    this.issueNumber = const Value.absent(),
    this.era = const Value.absent(),
    this.rarityScore = const Value.absent(),
    this.rarityLabel = const Value.absent(),
    this.characters = const Value.absent(),
    this.keyFacts = const Value.absent(),
    this.ebayLow = const Value.absent(),
    this.ebayAvg = const Value.absent(),
    this.ebayHigh = const Value.absent(),
    this.imageBytes = const Value.absent(),
  });
  ComicCollectionCompanion.insert({
    this.id = const Value.absent(),
    required String title,
    required String price,
    required String publisher,
    required String year,
    required String issueNumber,
    required String era,
    required int rarityScore,
    required String rarityLabel,
    required String characters,
    required String keyFacts,
    required String ebayLow,
    required String ebayAvg,
    required String ebayHigh,
    required Uint8List imageBytes,
  }) : title = Value(title),
       price = Value(price),
       publisher = Value(publisher),
       year = Value(year),
       issueNumber = Value(issueNumber),
       era = Value(era),
       rarityScore = Value(rarityScore),
       rarityLabel = Value(rarityLabel),
       characters = Value(characters),
       keyFacts = Value(keyFacts),
       ebayLow = Value(ebayLow),
       ebayAvg = Value(ebayAvg),
       ebayHigh = Value(ebayHigh),
       imageBytes = Value(imageBytes);
  static Insertable<ComicCollectionData> custom({
    Expression<int>? id,
    Expression<String>? title,
    Expression<String>? price,
    Expression<String>? publisher,
    Expression<String>? year,
    Expression<String>? issueNumber,
    Expression<String>? era,
    Expression<int>? rarityScore,
    Expression<String>? rarityLabel,
    Expression<String>? characters,
    Expression<String>? keyFacts,
    Expression<String>? ebayLow,
    Expression<String>? ebayAvg,
    Expression<String>? ebayHigh,
    Expression<Uint8List>? imageBytes,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (title != null) 'title': title,
      if (price != null) 'price': price,
      if (publisher != null) 'publisher': publisher,
      if (year != null) 'year': year,
      if (issueNumber != null) 'issue_number': issueNumber,
      if (era != null) 'era': era,
      if (rarityScore != null) 'rarity_score': rarityScore,
      if (rarityLabel != null) 'rarity_label': rarityLabel,
      if (characters != null) 'characters': characters,
      if (keyFacts != null) 'key_facts': keyFacts,
      if (ebayLow != null) 'ebay_low': ebayLow,
      if (ebayAvg != null) 'ebay_avg': ebayAvg,
      if (ebayHigh != null) 'ebay_high': ebayHigh,
      if (imageBytes != null) 'image_bytes': imageBytes,
    });
  }

  ComicCollectionCompanion copyWith({
    Value<int>? id,
    Value<String>? title,
    Value<String>? price,
    Value<String>? publisher,
    Value<String>? year,
    Value<String>? issueNumber,
    Value<String>? era,
    Value<int>? rarityScore,
    Value<String>? rarityLabel,
    Value<String>? characters,
    Value<String>? keyFacts,
    Value<String>? ebayLow,
    Value<String>? ebayAvg,
    Value<String>? ebayHigh,
    Value<Uint8List>? imageBytes,
  }) {
    return ComicCollectionCompanion(
      id: id ?? this.id,
      title: title ?? this.title,
      price: price ?? this.price,
      publisher: publisher ?? this.publisher,
      year: year ?? this.year,
      issueNumber: issueNumber ?? this.issueNumber,
      era: era ?? this.era,
      rarityScore: rarityScore ?? this.rarityScore,
      rarityLabel: rarityLabel ?? this.rarityLabel,
      characters: characters ?? this.characters,
      keyFacts: keyFacts ?? this.keyFacts,
      ebayLow: ebayLow ?? this.ebayLow,
      ebayAvg: ebayAvg ?? this.ebayAvg,
      ebayHigh: ebayHigh ?? this.ebayHigh,
      imageBytes: imageBytes ?? this.imageBytes,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (title.present) {
      map['title'] = Variable<String>(title.value);
    }
    if (price.present) {
      map['price'] = Variable<String>(price.value);
    }
    if (publisher.present) {
      map['publisher'] = Variable<String>(publisher.value);
    }
    if (year.present) {
      map['year'] = Variable<String>(year.value);
    }
    if (issueNumber.present) {
      map['issue_number'] = Variable<String>(issueNumber.value);
    }
    if (era.present) {
      map['era'] = Variable<String>(era.value);
    }
    if (rarityScore.present) {
      map['rarity_score'] = Variable<int>(rarityScore.value);
    }
    if (rarityLabel.present) {
      map['rarity_label'] = Variable<String>(rarityLabel.value);
    }
    if (characters.present) {
      map['characters'] = Variable<String>(characters.value);
    }
    if (keyFacts.present) {
      map['key_facts'] = Variable<String>(keyFacts.value);
    }
    if (ebayLow.present) {
      map['ebay_low'] = Variable<String>(ebayLow.value);
    }
    if (ebayAvg.present) {
      map['ebay_avg'] = Variable<String>(ebayAvg.value);
    }
    if (ebayHigh.present) {
      map['ebay_high'] = Variable<String>(ebayHigh.value);
    }
    if (imageBytes.present) {
      map['image_bytes'] = Variable<Uint8List>(imageBytes.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ComicCollectionCompanion(')
          ..write('id: $id, ')
          ..write('title: $title, ')
          ..write('price: $price, ')
          ..write('publisher: $publisher, ')
          ..write('year: $year, ')
          ..write('issueNumber: $issueNumber, ')
          ..write('era: $era, ')
          ..write('rarityScore: $rarityScore, ')
          ..write('rarityLabel: $rarityLabel, ')
          ..write('characters: $characters, ')
          ..write('keyFacts: $keyFacts, ')
          ..write('ebayLow: $ebayLow, ')
          ..write('ebayAvg: $ebayAvg, ')
          ..write('ebayHigh: $ebayHigh, ')
          ..write('imageBytes: $imageBytes')
          ..write(')'))
        .toString();
  }
}

abstract class _$AppDatabase extends GeneratedDatabase {
  _$AppDatabase(QueryExecutor e) : super(e);
  $AppDatabaseManager get managers => $AppDatabaseManager(this);
  late final $ComicCollectionTable comicCollection = $ComicCollectionTable(
    this,
  );
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [comicCollection];
}

typedef $$ComicCollectionTableCreateCompanionBuilder =
    ComicCollectionCompanion Function({
      Value<int> id,
      required String title,
      required String price,
      required String publisher,
      required String year,
      required String issueNumber,
      required String era,
      required int rarityScore,
      required String rarityLabel,
      required String characters,
      required String keyFacts,
      required String ebayLow,
      required String ebayAvg,
      required String ebayHigh,
      required Uint8List imageBytes,
    });
typedef $$ComicCollectionTableUpdateCompanionBuilder =
    ComicCollectionCompanion Function({
      Value<int> id,
      Value<String> title,
      Value<String> price,
      Value<String> publisher,
      Value<String> year,
      Value<String> issueNumber,
      Value<String> era,
      Value<int> rarityScore,
      Value<String> rarityLabel,
      Value<String> characters,
      Value<String> keyFacts,
      Value<String> ebayLow,
      Value<String> ebayAvg,
      Value<String> ebayHigh,
      Value<Uint8List> imageBytes,
    });

class $$ComicCollectionTableFilterComposer
    extends Composer<_$AppDatabase, $ComicCollectionTable> {
  $$ComicCollectionTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get price => $composableBuilder(
    column: $table.price,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get publisher => $composableBuilder(
    column: $table.publisher,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get year => $composableBuilder(
    column: $table.year,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get issueNumber => $composableBuilder(
    column: $table.issueNumber,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get era => $composableBuilder(
    column: $table.era,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get rarityScore => $composableBuilder(
    column: $table.rarityScore,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get rarityLabel => $composableBuilder(
    column: $table.rarityLabel,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get characters => $composableBuilder(
    column: $table.characters,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get keyFacts => $composableBuilder(
    column: $table.keyFacts,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get ebayLow => $composableBuilder(
    column: $table.ebayLow,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get ebayAvg => $composableBuilder(
    column: $table.ebayAvg,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get ebayHigh => $composableBuilder(
    column: $table.ebayHigh,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<Uint8List> get imageBytes => $composableBuilder(
    column: $table.imageBytes,
    builder: (column) => ColumnFilters(column),
  );
}

class $$ComicCollectionTableOrderingComposer
    extends Composer<_$AppDatabase, $ComicCollectionTable> {
  $$ComicCollectionTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get price => $composableBuilder(
    column: $table.price,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get publisher => $composableBuilder(
    column: $table.publisher,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get year => $composableBuilder(
    column: $table.year,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get issueNumber => $composableBuilder(
    column: $table.issueNumber,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get era => $composableBuilder(
    column: $table.era,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get rarityScore => $composableBuilder(
    column: $table.rarityScore,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get rarityLabel => $composableBuilder(
    column: $table.rarityLabel,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get characters => $composableBuilder(
    column: $table.characters,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get keyFacts => $composableBuilder(
    column: $table.keyFacts,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get ebayLow => $composableBuilder(
    column: $table.ebayLow,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get ebayAvg => $composableBuilder(
    column: $table.ebayAvg,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get ebayHigh => $composableBuilder(
    column: $table.ebayHigh,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<Uint8List> get imageBytes => $composableBuilder(
    column: $table.imageBytes,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$ComicCollectionTableAnnotationComposer
    extends Composer<_$AppDatabase, $ComicCollectionTable> {
  $$ComicCollectionTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get title =>
      $composableBuilder(column: $table.title, builder: (column) => column);

  GeneratedColumn<String> get price =>
      $composableBuilder(column: $table.price, builder: (column) => column);

  GeneratedColumn<String> get publisher =>
      $composableBuilder(column: $table.publisher, builder: (column) => column);

  GeneratedColumn<String> get year =>
      $composableBuilder(column: $table.year, builder: (column) => column);

  GeneratedColumn<String> get issueNumber => $composableBuilder(
    column: $table.issueNumber,
    builder: (column) => column,
  );

  GeneratedColumn<String> get era =>
      $composableBuilder(column: $table.era, builder: (column) => column);

  GeneratedColumn<int> get rarityScore => $composableBuilder(
    column: $table.rarityScore,
    builder: (column) => column,
  );

  GeneratedColumn<String> get rarityLabel => $composableBuilder(
    column: $table.rarityLabel,
    builder: (column) => column,
  );

  GeneratedColumn<String> get characters => $composableBuilder(
    column: $table.characters,
    builder: (column) => column,
  );

  GeneratedColumn<String> get keyFacts =>
      $composableBuilder(column: $table.keyFacts, builder: (column) => column);

  GeneratedColumn<String> get ebayLow =>
      $composableBuilder(column: $table.ebayLow, builder: (column) => column);

  GeneratedColumn<String> get ebayAvg =>
      $composableBuilder(column: $table.ebayAvg, builder: (column) => column);

  GeneratedColumn<String> get ebayHigh =>
      $composableBuilder(column: $table.ebayHigh, builder: (column) => column);

  GeneratedColumn<Uint8List> get imageBytes => $composableBuilder(
    column: $table.imageBytes,
    builder: (column) => column,
  );
}

class $$ComicCollectionTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $ComicCollectionTable,
          ComicCollectionData,
          $$ComicCollectionTableFilterComposer,
          $$ComicCollectionTableOrderingComposer,
          $$ComicCollectionTableAnnotationComposer,
          $$ComicCollectionTableCreateCompanionBuilder,
          $$ComicCollectionTableUpdateCompanionBuilder,
          (
            ComicCollectionData,
            BaseReferences<
              _$AppDatabase,
              $ComicCollectionTable,
              ComicCollectionData
            >,
          ),
          ComicCollectionData,
          PrefetchHooks Function()
        > {
  $$ComicCollectionTableTableManager(
    _$AppDatabase db,
    $ComicCollectionTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ComicCollectionTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ComicCollectionTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ComicCollectionTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> title = const Value.absent(),
                Value<String> price = const Value.absent(),
                Value<String> publisher = const Value.absent(),
                Value<String> year = const Value.absent(),
                Value<String> issueNumber = const Value.absent(),
                Value<String> era = const Value.absent(),
                Value<int> rarityScore = const Value.absent(),
                Value<String> rarityLabel = const Value.absent(),
                Value<String> characters = const Value.absent(),
                Value<String> keyFacts = const Value.absent(),
                Value<String> ebayLow = const Value.absent(),
                Value<String> ebayAvg = const Value.absent(),
                Value<String> ebayHigh = const Value.absent(),
                Value<Uint8List> imageBytes = const Value.absent(),
              }) => ComicCollectionCompanion(
                id: id,
                title: title,
                price: price,
                publisher: publisher,
                year: year,
                issueNumber: issueNumber,
                era: era,
                rarityScore: rarityScore,
                rarityLabel: rarityLabel,
                characters: characters,
                keyFacts: keyFacts,
                ebayLow: ebayLow,
                ebayAvg: ebayAvg,
                ebayHigh: ebayHigh,
                imageBytes: imageBytes,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String title,
                required String price,
                required String publisher,
                required String year,
                required String issueNumber,
                required String era,
                required int rarityScore,
                required String rarityLabel,
                required String characters,
                required String keyFacts,
                required String ebayLow,
                required String ebayAvg,
                required String ebayHigh,
                required Uint8List imageBytes,
              }) => ComicCollectionCompanion.insert(
                id: id,
                title: title,
                price: price,
                publisher: publisher,
                year: year,
                issueNumber: issueNumber,
                era: era,
                rarityScore: rarityScore,
                rarityLabel: rarityLabel,
                characters: characters,
                keyFacts: keyFacts,
                ebayLow: ebayLow,
                ebayAvg: ebayAvg,
                ebayHigh: ebayHigh,
                imageBytes: imageBytes,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$ComicCollectionTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $ComicCollectionTable,
      ComicCollectionData,
      $$ComicCollectionTableFilterComposer,
      $$ComicCollectionTableOrderingComposer,
      $$ComicCollectionTableAnnotationComposer,
      $$ComicCollectionTableCreateCompanionBuilder,
      $$ComicCollectionTableUpdateCompanionBuilder,
      (
        ComicCollectionData,
        BaseReferences<
          _$AppDatabase,
          $ComicCollectionTable,
          ComicCollectionData
        >,
      ),
      ComicCollectionData,
      PrefetchHooks Function()
    >;

class $AppDatabaseManager {
  final _$AppDatabase _db;
  $AppDatabaseManager(this._db);
  $$ComicCollectionTableTableManager get comicCollection =>
      $$ComicCollectionTableTableManager(_db, _db.comicCollection);
}
