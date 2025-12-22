import 'package:cancionero/data/local/app_database.dart';
import 'package:cancionero/data/models/song.dart' as domain;
import 'package:uuid/uuid.dart';

class SongRepository {
  final AppDatabase db;
  //para crear ids únicos
  final _uuid = const Uuid();

  SongRepository(this.db);

  /// =======================
  /// SEED INICIAL (una sola vez)
  /// =======================
  Future<void> seedIfEmpty() async {
    final existing = await db.getAllSongs();
    if (existing.isNotEmpty) return;

    // Autores
    final authorDanielToro = Author(
      id: _uuid.v4(),
      name: 'Daniel Toro',
    );

    await db.insertAuthor(authorDanielToro);

    // Canción
    final song = Song(
      id: _uuid.v4(),
      title: 'Zamba de Navidad',
      tone: 'A',
      lyrics: '''
[A]Navidad, [D]Navidad
Mañana será [A]Navidad
Esta [D]noche es la noche [A]buena
Mañana, [E7]será la [A]Navidad
''',
      tags: 'Navidad',
      updatedAt: DateTime.now(),
    );

    await db.insertSong(song);

    // Relación canción ↔ autor
    await db.addAuthorToSong(
      songId: song.id,
      authorId: authorDanielToro.id,
      role: 'composer',
    );
  }

  /// =======================
  /// SONGS (para la UI)
  /// =======================

  Future<List<domain.Song>> getSongs() async {
    final songs = await db.getAllSongs();

    return songs.map(_mapSong).toList();
  }

  Future<domain.Song?> getSongDetail(String songId) async {
    final result = await db.getSongWithAuthors(songId);
    if (result.isEmpty) return null;

    final song = result.keys.first;
    final authors = result.values.first;

    return _mapSong(song, authors: authors);
  }

  /// =======================
  /// MAPPERS
  /// =======================

  domain.Song _mapSong(
    Song song, {
    List<Author>? authors,
  }) {
    return domain.Song(
      id: song.id,
      title: song.title,
      author: authors?.map((a) => a.name).join(' / ') ?? 'Desconocido',
      tone: song.tone,
      lyrics: song.lyrics,
      tags: song.tags.split(','),
    );
  }
}
