import 'package:cancionero/data/mappers/song_mapper.dart';
import 'package:cancionero/data/models/song.dart';

import '../local/app_database.dart';



class SongWithAuthors {
  final Song song;         
  final List<Author> authors; 

  SongWithAuthors({
    required this.song,
    required this.authors,
  });
}

class SongRepository {
  final AppDatabase db;
  SongRepository(this.db);

  /// =======================
  /// READ
  /// =======================

 Future<List<SongModel>> getSongs() async {
  final rows = await db.getAllSongs();

  return rows.map((song) {
    return SongModel(
      id: song.id,
      title: song.title,
      lyrics: song.lyrics,
      tone: song.tone,
      tags: song.tags.split(','),
    );
  }).toList();
}

  /// =======================
  /// WRITE
  /// =======================

  Future<void> saveSong(SongModel song) async {
    await db.insertSong(
      SongsCompanion.insert(
        id: song.id,
        title: song.title,
        lyrics: song.lyrics,
        tone: song.tone,
        tags: song.tags.join(','),
        updatedAt: DateTime.now(),
      ),
    );
  }
}