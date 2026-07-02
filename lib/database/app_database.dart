import 'dart:io';
import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:path_provider/path_provider.dart';
import 'package:path/path.dart' as p;

part 'app_database.g.dart';

class ComicCollection extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get title => text()();
  TextColumn get price => text()();
  TextColumn get publisher => text()();
  TextColumn get year => text()();
  TextColumn get issueNumber => text()();
  TextColumn get era => text()();
  IntColumn get rarityScore => integer()();
  TextColumn get rarityLabel => text()();
  TextColumn get characters => text()();
  TextColumn get keyFacts => text()();
  TextColumn get ebayLow => text()();
  TextColumn get ebayAvg => text()();
  TextColumn get ebayHigh => text()();
  BlobColumn get imageBytes => blob()();
}

@DriftDatabase(tables: [ComicCollection])
class AppDatabase extends _$AppDatabase {
  AppDatabase() : super(_openConnection());

  @override
  int get schemaVersion => 1;

  Future<int> saveComic(ComicCollectionCompanion entry) => into(comicCollection).insert(entry);
  Future<List<ComicCollectionData>> getAllComics() => select(comicCollection).get();
}

LazyDatabase _openConnection() {
  return LazyDatabase(() async {
    final dbFolder = await getApplicationDocumentsDirectory();
    final file = File(p.join(dbFolder.path, 'comic_app_vault.sqlite'));
    return NativeDatabase.createInBackground(file);
  });
}