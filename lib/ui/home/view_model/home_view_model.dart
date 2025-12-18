import 'package:flutter/material.dart';
import '../../../data/models/song.dart';

enum SongOrder { az, za }

class HomeViewModel extends ChangeNotifier {
  final List<Song> _allSongs = [
    Song(
      id: '1',
      title: 'Alabaré',
      author: 'Anónimo',
      tone: 'G',
      tags: ['Alabanza', 'Entrada'],
      lyrics: '''[G]Alabaré al [D]Señor
[C]con todo mi [G]corazón
''',
    ),
    Song(
      id: '2',
      title: 'Santo es el Señor',
      author: 'Anónimo',
      tone: 'C',
      tags: ['Adoración', 'Alabanza'],
      lyrics: '''[C]Santo, [G]Santo
[Am]Santo es el [F]Señor
''',
    ),
    Song(
      id: '3',
      title: 'Zamba de Navidad',
      author: 'Anónimo',
      tone: 'G',
      tags: ['Navidad'],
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

[A]Sonando [D]sonando
La campana de [A]la iglesia
Y el [D]changos mirando [A]al cielo
Esperan al [E7]niño que ha [A]de nacer

[A]Llega ya [D]llega ya
Montando en una [A]estrellita
Llega [D]ya el niñito [A]bueno
A los pobres[E7] changos va a [A]consolar

''',
    ),
  ];

  String _query = '';
  String? _selectedTag;
  SongOrder _order = SongOrder.az;

  ///  Lista que consume la UI
  List<String> get availableTags =>
      _allSongs.expand((s) => s.tags).toSet().toList();

  List<Song> get songs {
    final filtered = _allSongs.where((song) {
      final q = _query;
      final matchText =
          q.isEmpty ||
          song.title.toLowerCase().contains(q) ||
          song.lyrics.toLowerCase().contains(q);

      final matchTag = _selectedTag == null || song.tags.contains(_selectedTag);

      return matchText && matchTag;
    }).toList();

    filtered.sort((a, b) {
      return _order == SongOrder.az
          ? a.title.compareTo(b.title)
          : b.title.compareTo(a.title);
    });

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
