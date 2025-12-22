import 'package:cancionero/components/searchfield/search_field_widget.dart';
import 'package:cancionero/shared/colors/colors_app.dart';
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

  return Scaffold(
    backgroundColor: ColorsApp.surfaceVariant(context), 
    appBar: _buildAppBar(vm, context),
    body: _buildBody(context, vm),
  );
}

  // MARK: AppBar
  AppBar _buildAppBar(HomeViewModel vm, BuildContext context) {
    return AppBar(
      backgroundColor: ColorsApp.primary(context), 
      foregroundColor: ColorsApp.onPrimary(context), 
      title: const Padding(
        padding: EdgeInsets.only(left: 16.0),
        child: Text('Cancionero'),
      ),
      actions: [
        IconButton(
          icon: const Icon(Icons.sort_by_alpha),
          onPressed: vm.changeOrder,
          color: ColorsApp.onPrimary(context), 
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
        Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            // color: ColorsApp.primary(context),
            borderRadius: BorderRadius.circular(16),
          ),
          child: Column(
            children: [
              _buildSearch(context, vm, width),
              const SizedBox(height: 8),
              _buildFilters(vm, context),
            ],
          ),
        ),

        const SizedBox(height: 12),

        Expanded(
          child: _buildSongList(context, vm),
        ),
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

Widget _buildFilters(HomeViewModel vm, BuildContext context) {
  return PopupMenuButton<String>(
    onSelected: vm.toggleTag,
    surfaceTintColor: Colors.transparent,
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(12),
      side: BorderSide(
        color: ColorsApp.outlineVariant(context),
        width: 1,
      ),
    ),
    elevation: 4,
    shadowColor: ColorsApp.shadow(context).withOpacity(0.2),
    color: ColorsApp.outlineVariant(context), 
    itemBuilder: (_) => vm.availableTags.map((tag) {
      return PopupMenuItem<String>(
        value: tag,
        enabled: false,
        child: Row(
          children: [
            Checkbox(
              activeColor: ColorsApp.secondary(context),
              checkColor: ColorsApp.onSecondary(context),
              value: vm.isTagSelected(tag),
              onChanged: (_) {
                vm.toggleTag(tag);
                Navigator.pop(context);
              },
            ),
            const SizedBox(width: 8),
            Text(
              tag,
              style: TextStyle(
                color: ColorsApp.onSurface(context),
              ),
            ),
          ],
        ),
      );
    }).toList(),
    child: Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: ColorsApp.outlineVariant(context),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: ColorsApp.outlineVariant(context),
          width: 1,
        ),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            Icons.filter_list,
            size: 18,
            color: ColorsApp.onSecondaryContainer(context),
          ),
          const SizedBox(width: 6),
          Text(
            'Filtrar por tags',
            style: TextStyle(
              color: ColorsApp.onSecondaryContainer(context),
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    ),
  );
}

Widget _buildSongList(BuildContext context, HomeViewModel vm) {
  return ListView.separated(
    padding: const EdgeInsets.symmetric(horizontal: 10),
    itemCount: vm.songs.length,
    separatorBuilder: (_, __) => Divider(
      color: ColorsApp.outlineVariant(context),
      height: 16,
    ),
    itemBuilder: (context, index) {
      final song = vm.songs[index];
      return ListTile(
        contentPadding: const EdgeInsets.symmetric(vertical: 4),
        title: Text(
          song.title,
          style: TextStyle(
            fontWeight: FontWeight.w600,
            color: ColorsApp.onSurface(context),
          ),
        ),
        subtitle: Text(
          'Tono: ${song.tone}',
          style: TextStyle(
            color: ColorsApp.onSurfaceVariant(context),
          ),
        ),
        onTap: () => _goToDetail(context, song),
      );
    },
  );
}


  // MARK: Navigation
  void _goToDetail(BuildContext context, SongModel song) {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => SongDetailView(song: song)),
    );
  }
}
