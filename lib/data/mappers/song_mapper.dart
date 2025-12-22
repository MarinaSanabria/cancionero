import 'package:cancionero/data/models/song.dart';
import '../local/app_database.dart';
//song es de app_database.dart y song_model es de models/song.dart
extension SongRowMapper on Song {
  SongModel toModel() {
    return SongModel(
      id: id,
      title: title,
      lyrics: lyrics,
      tone: tone,
      tags: tags.split(','),
    );
  }
}
