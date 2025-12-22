import 'package:flutter/material.dart';
import '../../../data/models/song.dart';

class SongDetailViewModel extends ChangeNotifier {
  final SongModel song;

  bool showChords = true;

  SongDetailViewModel(this.song);

  void toggleChords() {
    showChords = !showChords;
    notifyListeners();
  }

  String get displayedLyrics {
    if (showChords) return song.lyrics;
    return song.lyrics.replaceAll(RegExp(r'\[[^\]]+\]'), '');
  }
}
