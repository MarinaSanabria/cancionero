import 'package:cancionero/shared/colors/colors_app.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../view_model/song_detail_view_model.dart';
import '../../../data/models/song.dart';



  class SongDetailView extends StatelessWidget {
  final SongModel song;

  const SongDetailView({super.key, required this.song});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => SongDetailViewModel(song), 
      child: const _SongDetailContent(), 
    );
  }
}


class _SongDetailContent extends StatelessWidget {
  const _SongDetailContent({super.key});

  @override
  Widget build(BuildContext context) {
    final vm = context.watch<SongDetailViewModel>(); 

    return Scaffold(
      backgroundColor: ColorsApp.surfaceVariant(context), 
      appBar: _buildAppBar(vm, context),
      body: _buildBody(context, vm),
    );
  }

  // MARK: AppBar
  AppBar _buildAppBar(SongDetailViewModel vm, BuildContext context) {
    return AppBar(
      backgroundColor: ColorsApp.primary(context), 
      foregroundColor: ColorsApp.onPrimary(context), 
      title: Text(vm.song.title),
      actions: [
        IconButton(
          icon: Icon(
            vm.showChords ? Icons.music_note : Icons.music_off,
          ),
          onPressed: vm.toggleChords,
          color: ColorsApp.onPrimary(context), 
        ),
      ],
    );
  }

  // MARK: Body
  Widget _buildBody(BuildContext context, SongDetailViewModel vm) {
    return Padding( 
      padding: const EdgeInsets.all(16),
      child: Text(
        vm.displayedLyrics,
        style: TextStyle(
          fontSize: 16,
          height: 1.5,
          color: ColorsApp.onSurface(context), 
        ),
      ),
    );
  }
}

