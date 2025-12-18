import 'package:cancionero/components/button/filter_button.dart';
import 'package:cancionero/components/searchfield/search_field_widget.dart';
import 'package:cancionero/ui/song_detail/view/song_detail_view.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../view_model/home_view_model.dart';
import '../../../data/models/song.dart';

class HomeView extends StatelessWidget {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) {
    final vm = context.watch<HomeViewModel>();

    return Scaffold(appBar: _buildAppBar(vm), body: _buildBody(context, vm));
  }

  // MARK: AppBar
  AppBar _buildAppBar(HomeViewModel vm) {
    return AppBar(
      title: const Padding(
        padding: EdgeInsets.only(left: 16.0),
        child: Text('Cancionero'),
      ),
      actions: [
        IconButton(
          icon: const Icon(Icons.sort_by_alpha),
          onPressed: vm.changeOrder,
        ),
      ],
    );
  }

  // MARK: Body
  Widget _buildBody(BuildContext context, HomeViewModel vm) {
    final width = MediaQuery.of(context).size.width;

    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        children: [
          _buildSearch(context, vm, width),
          const SizedBox(height: 8),
          _buildFilters(vm),
          const SizedBox(height: 8),
          Expanded(child: _buildSongList(context, vm)),
        ],
      ),
    );
  }

  // MARK: Sections
  Widget _buildSearch(BuildContext context, HomeViewModel vm, double width) {
    return SearchfieldWidget(
      width: width,
      text: 'Buscar canción',
      filter: vm.updateQuery,
      resetSearch: vm.clearFilters,
    );
  }

  Widget _buildFilters(HomeViewModel vm) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: vm.availableTags.map((tag) {
          return Padding(
            padding: const EdgeInsets.only(left: 8),
            child: FilterButton(
              id: tag.hashCode,
              name: tag,
              isSelected: vm.isTagSelected(tag),
              onTap: (_) => vm.toggleTag(tag),
            ),
          );
        }).toList(),
      ),
    );
  }

  Widget _buildSongList(BuildContext context, HomeViewModel vm) {
    return ListView.builder(
      itemCount: vm.songs.length,
      itemBuilder: (context, index) {
        final song = vm.songs[index];
        return ListTile(
          title: Text(song.title),
          subtitle: Text('Tono: ${song.tone}'),
          onTap: () => _goToDetail(context, song),
        );
      },
    );
  }

  // MARK: Navigation
  void _goToDetail(BuildContext context, Song song) {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => SongDetailView(song: song)),
    );
  }
}
