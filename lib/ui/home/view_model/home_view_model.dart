import 'package:cancionero/data/local/app_database.dart';
import 'package:cancionero/data/repositories/song_repository.dart';
import 'package:flutter/material.dart';
import '../../../data/models/song.dart';

enum SongOrder { az, za }

class HomeViewModel extends ChangeNotifier {
  final SongRepository repo;
  HomeViewModel(this.repo) {
    _initSongs(); // inicializamos con canciones de prueba
  }

  List<SongModel> _allSongs = [];

  String _query = '';
  String? _selectedTag;
  SongOrder _order = SongOrder.az;

  Future<void> _initSongs() async {
    final existingSongs = await repo.getSongs();
    if (existingSongs.isNotEmpty) return;
    final List<SongModel> testSongs = [
      SongModel(
        id: '1',
        title: 'Alabaré',
        lyrics: '''[G]Alabaré al [D]Señor
[C]con todo mi [G]corazón''',
        tone: 'G',
        tags: ['Alabanza', 'Entrada'],
      ),
      SongModel(
        id: '2',
        title: 'Santo es el Señor',
        lyrics: '''[C]Santo, [G]Santo
[Am]Santo es el [F]Señor''',
        tone: 'C',
        tags: ['Adoración', 'Alabanza'],
      ),
      SongModel(
        id: '3',
        title: 'Zamba de Navidad',
        lyrics: '''[A]Navidad, [D]Navidad
Mañana sera [A]Navidad
Esta [D]noche es la noche [A]buena
Mañana, [E7]será la [A]Navidad

[A]Niño Dios [D]Niño Dios,
Niño Dios, de los [A]changuitos
que [D]como ellos muy [A]pobrecitos
en un [E7]ranchito vas a [A]nacer

Estribillo:
[A]Navidad [A7]por el [D]salitral
Que alegre llego, que alegre [A]se ira
Dejando[D] a los pobres [A]changos
Mucha [E7]mishquila en  el [A]corazon
''',
        tone: 'G',
        tags: ['Navidad'],
      ),
    ];

    // Guardar cada canción en la base
    for (var song in testSongs) {
      await repo.saveSong(song);
    }

    // Cargar canciones de la DB
    _allSongs = await repo.getSongs();
    notifyListeners();
  }

  Future<void> loadSongs() async {
    _allSongs = await repo.getSongs();
    notifyListeners();
  }

  List<String> get availableTags =>
      _allSongs.expand((s) => s.tags).toSet().toList();

  List<SongModel> get songs {
    final filtered = _allSongs.where((song) {
      final matchText =
          _query.isEmpty ||
          song.title.toLowerCase().contains(_query) ||
          song.lyrics.toLowerCase().contains(_query);

      final matchTag = _selectedTag == null || song.tags.contains(_selectedTag);

      return matchText && matchTag;
    }).toList();

    filtered.sort(
      (a, b) => _order == SongOrder.az
          ? a.title.compareTo(b.title)
          : b.title.compareTo(a.title),
    );

    return filtered;
  }

  void updateQuery(String value) {
    _query = value.toLowerCase();
    notifyListeners();
  }

  void toggleTag(String tag) {
    _selectedTag = _selectedTag == tag ? null : tag;
    notifyListeners();
  }

  bool isTagSelected(String tag) => _selectedTag == tag;

  void changeOrder() {
    _order = _order == SongOrder.az ? SongOrder.za : SongOrder.az;
    notifyListeners();
  }

  void clearFilters() {
    _query = '';
    _selectedTag = null;
    _order = SongOrder.az;
    notifyListeners();
  }
}

//  class HomeViewModel extends ChangeNotifier {
//   final SongRepository repo;
//   HomeViewModel(this.repo);

//   List<SongModel> _allSongs = [];

//   String _query = '';
//   String? _selectedTag;
//   SongOrder _order = SongOrder.az;

//   Future<void> loadSongs() async {
//     _allSongs = await repo.getSongs(); // devuelve SongModel
//     notifyListeners();
//   }

//   List<String> get availableTags =>
//       _allSongs.expand((s) => s.tags).toSet().toList();

//   List<SongModel> get songs {
//     final filtered = _allSongs.where((song) {
//       final matchText =
//           _query.isEmpty ||
//           song.title.toLowerCase().contains(_query) ||
//           song.lyrics.toLowerCase().contains(_query);

//       final matchTag =
//           _selectedTag == null || song.tags.contains(_selectedTag);

//       return matchText && matchTag;
//     }).toList();

//     filtered.sort((a, b) =>
//         _order == SongOrder.az
//             ? a.title.compareTo(b.title)
//             : b.title.compareTo(a.title));

//     return filtered;
//   }

//   void updateQuery(String value) {
//     _query = value.toLowerCase();
//     notifyListeners();
//   }

//   void toggleTag(String tag) {
//     _selectedTag = _selectedTag == tag ? null : tag;
//     notifyListeners();
//   }

//   bool isTagSelected(String tag) => _selectedTag == tag;

//   void changeOrder() {
//     _order = _order == SongOrder.az ? SongOrder.za : SongOrder.az;
//     notifyListeners();
//   }

//   void clearFilters() {
//     _query = '';
//     _selectedTag = null;
//     _order = SongOrder.az;
//     notifyListeners();
//   }
// }
