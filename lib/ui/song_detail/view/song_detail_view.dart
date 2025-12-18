import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../view_model/song_detail_view_model.dart';
import '../../../data/models/song.dart';

class SongDetailView extends StatelessWidget {
  final Song song;

  const SongDetailView({super.key, required this.song});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => SongDetailViewModel(song),
      child: Consumer<SongDetailViewModel>(
        builder: (context, vm, _) {
          return Scaffold(
            appBar: AppBar(
              title: Text(song.title),
              actions: [
                IconButton(
                  icon: Icon(
                    vm.showChords ? Icons.music_note : Icons.music_off,
                  ),
                  onPressed: vm.toggleChords,
                ),
              ],
            ),
            body: Padding(
              padding: const EdgeInsets.all(16),
              child: Text(
                vm.displayedLyrics,
                style: const TextStyle(fontSize: 16, height: 1.5),
              ),
            ),
          );
        },
      ),
    );
  }
}
