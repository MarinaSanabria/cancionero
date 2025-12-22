import 'dart:io';
import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:path_provider/path_provider.dart';
import 'package:path/path.dart' as p;

part 'app_database.g.dart';

/// =======================
/// TABLAS
/// =======================

// Autores
class Authors extends Table {
  TextColumn get id => text()();
  TextColumn get name => text()();

  // Sync Firebase
  TextColumn get firebaseId => text().nullable()();
  DateTimeColumn get syncedAt => dateTime().nullable()();

  @override
  Set<Column> get primaryKey => {id};
}

// Canciones
class Songs extends Table {
  TextColumn get id => text()();
  TextColumn get title => text()();
  TextColumn get tone => text()();
  TextColumn get lyrics => text()();
  TextColumn get tags => text()(); // CSV: "Navidad,Alabanza"
  DateTimeColumn get updatedAt => dateTime()();

  // Sync Firebase
  TextColumn get firebaseId => text().nullable()();
  DateTimeColumn get syncedAt => dateTime().nullable()();

  @override
  Set<Column> get primaryKey => {id};
}

// Tabla puente canción ↔ autor
class SongAuthors extends Table {
  TextColumn get songId => text()();
  TextColumn get authorId => text()();
  TextColumn get role => text()(); // composer | lyricist

  @override
  Set<Column> get primaryKey => {songId, authorId};
}

/// =======================
/// DATABASE
/// =======================

@DriftDatabase(tables: [Songs, Authors, SongAuthors])
class AppDatabase extends _$AppDatabase {
  AppDatabase() : super(_openConnection());

  @override
  int get schemaVersion => 2;

  /// MIGRACIÓN 
  @override
  MigrationStrategy get migration => MigrationStrategy(
        onCreate: (m) async {
          await m.createAll();
        },
        onUpgrade: (m, from, to) async {
          // preparado para el futuro
        },
      );

  /// =======================
  /// SONGS
  /// =======================

  Future<List<Song>> getAllSongs() => select(songs).get();

  Future<void> insertSong(Song song) =>
      into(songs).insert(song, mode: InsertMode.insertOrReplace);

  Future<List<Song>> getUnsyncedSongs() =>
      (select(songs)..where((s) => s.syncedAt.isNull())).get();

  Future<void> markSongAsSynced(String localId, String firebaseId) =>
      (update(songs)..where((s) => s.id.equals(localId))).write(
        SongsCompanion(
          firebaseId: Value(firebaseId),
          syncedAt: Value(DateTime.now()),
        ),
      );


  /// =======================
  /// AUTHORS
  /// =======================

  Future<void> insertAuthor(Author author) =>
      into(authors).insert(author, mode: InsertMode.insertOrReplace);

  Future<List<Author>> getUnsyncedAuthors() =>
      (select(authors)..where((a) => a.syncedAt.isNull())).get();

  Future<void> markAuthorAsSynced(String localId, String firebaseId) =>
      (update(authors)..where((a) => a.id.equals(localId))).write(
        AuthorsCompanion(
          firebaseId: Value(firebaseId),
          syncedAt: Value(DateTime.now()),
        ),
      );
  
  // Obtener canción con sus autores
  Future<Map<Song, List<Author>>> getSongWithAuthors(String songId) async {
    final song = await (select(songs)..where((s) => s.id.equals(songId))).getSingleOrNull();
    if (song == null) return {};
    
    final authorsData = await (select(authors).join([
      innerJoin(
        songAuthors,
        songAuthors.authorId.equalsExp(authors.id) & songAuthors.songId.equals(songId),
      )
    ])).get();
    
    final authorsList = authorsData.map((row) => row.readTable(authors)).toList();
    return {song: authorsList};
  }

  /// =======================
  /// RELACIÓN SONG ↔ AUTHOR
  /// =======================

  Future<void> addAuthorToSong({
    required String songId,
    required String authorId,
    required String role,
  }) =>
      into(songAuthors).insert(
        SongAuthorsCompanion(
          songId: Value(songId),
          authorId: Value(authorId),
          role: Value(role),
        ),
        mode: InsertMode.insertOrReplace,
      );
}

/// =======================
/// CONNECTION
/// =======================

// LazyDatabase _openConnection() {
//   return LazyDatabase(() async {
//     final dir = await getApplicationDocumentsDirectory();
//     final file = File(p.join(dir.path, 'cancionero.sqlite'));
//     return NativeDatabase(file);
//   });
// }
LazyDatabase _openConnection() {
  return LazyDatabase(() async {
    final dir = await getApplicationDocumentsDirectory();
    final dbName = const String.fromEnvironment('DB_NAME', defaultValue: 'cancionero_dev.sqlite');
    final file = File(p.join(dir.path, dbName));
    return NativeDatabase(file);
  });
}

// import 'dart:io';
// import 'package:drift/drift.dart';
// import 'package:drift/native.dart';
// import 'package:path_provider/path_provider.dart';
// import 'package:path/path.dart' as p;

// part 'app_database.g.dart';

// //tabla de autores
// class Authors extends Table {
//   TextColumn get id => text()();
//   TextColumn get name => text()();
//   TextColumn get firebaseId => text().nullable()(); // ID en Firebase
//   DateTimeColumn get syncedAt => dateTime().nullable()(); // Cuándo se sincronizó

//   @override
//   Set<Column> get primaryKey => {id};
// }

// //tabla puente: relaciona canciones con autores
// class SongAuthors extends Table {
//   TextColumn get songId => text()();
//   TextColumn get authorId => text()();
//   TextColumn get role => text()(); // "composer" o "lyricist"

//   @override
//   Set<Column> get primaryKey => {songId, authorId};
// }

// //defino mi base de datos sqlite usando drift
// class Songs extends Table {
//   //campos de la tabla
//   TextColumn get id => text()();
//   TextColumn get title => text()();
//   TextColumn get tone => text()();
//   TextColumn get lyrics => text()();
//   TextColumn get tags => text()(); 
//   DateTimeColumn get updatedAt => dateTime()();
  
//   // Campos para sincronización con Firebase
//   TextColumn get firebaseId => text().nullable()(); // ID en Firebase
//   DateTimeColumn get syncedAt => dateTime().nullable()(); // Cuándo se sincronizó

//   @override
//   Set<Column> get primaryKey => {id};
// }

// //defino la base de datos
// @DriftDatabase(tables: [Songs, Authors, SongAuthors])
// class AppDatabase extends _$AppDatabase {
//   AppDatabase() : super(_openConnection());

//   @override
//   int get schemaVersion => 2;
//   //funcion para obtener todas las canciones
//   Future<List<Song>> getAllSongs() => select(songs).get();

//   Future<void> insertSong(Song song) =>
//     into(songs).insert(song, mode: InsertMode.insertOrReplace);

//   // Insertar autor
//   Future<void> insertAuthor(Author author) =>
//     into(authors).insert(author, mode: InsertMode.insertOrReplace);

//   // Vincular canción con autor (crear relación)
//   Future<void> addAuthorToSong(String songId, String authorId, String role) =>
//     into(songAuthors).insert(
//       SongAuthorsCompanion(
//         songId: Value(songId),
//         authorId: Value(authorId),
//         role: Value(role), // "composer" o "lyricist"
//       ),
//       mode: InsertMode.insertOrReplace,
//     );

//   // Obtener canciones sin sincronizar
//   Future<List<Song>> getUnsyncedSongs() =>
//     (select(songs)..where((s) => s.syncedAt.isNull())).get();

//   // Obtener autores sin sincronizar
//   Future<List<Author>> getUnsyncedAuthors() =>
//     (select(authors)..where((a) => a.syncedAt.isNull())).get();

//   // Marcar canción como sincronizada
//   Future<void> markSongAsSynced(String songId, String firebaseId) =>
//     (update(songs)..where((s) => s.id.equals(songId))).write(
//       SongsCompanion(
//         firebaseId: Value(firebaseId),
//         syncedAt: Value(DateTime.now()),
//       ),
//     );

//   // Marcar autor como sincronizado
//   Future<void> markAuthorAsSynced(String authorId, String firebaseId) =>
//     (update(authors)..where((a) => a.id.equals(authorId))).write(
//       AuthorsCompanion(
//         firebaseId: Value(firebaseId),
//         syncedAt: Value(DateTime.now()),
//       ),
//     );

// }
// //funcion para abrir la conexion a la base de datos
// LazyDatabase _openConnection() {
//   return LazyDatabase(() async {
//     final dir = await getApplicationDocumentsDirectory();
//     final file = File(p.join(dir.path, 'cancionero.sqlite'));
//     return NativeDatabase(file);
//   });

  
// }
