class SongModel {
  final String id;
  final String title;
  final String lyrics;
  final List<String> tags;
  final String tone;

  SongModel({
    required this.id,
    required this.title,
    required this.lyrics,
    required this.tags,
    required this.tone,
  });
}
