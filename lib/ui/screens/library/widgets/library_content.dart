

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:week7_small_homework/model/songs/song.dart';
import 'package:week7_small_homework/ui/screens/library/view_model/library_view_model.dart';
import 'package:week7_small_homework/ui/states/settings_state.dart';
import 'package:week7_small_homework/ui/theme/theme.dart';

class LibraryContent extends StatelessWidget {
  const LibraryContent({super.key});

  @override 
  Widget build(BuildContext context){
    LibraryViewModel viewModel = context.watch<LibraryViewModel>();
    AppSettingsState settingsState = context.read<AppSettingsState>();
    return Container(
      color: settingsState.theme.backgroundColor,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          SizedBox(height: 16),
          Text("Library", style: AppTextStyles.heading),

          SizedBox(height: 50),

          Expanded(
            child: ListView.builder(
              itemCount: viewModel.songs.length,
              itemBuilder: (context, index) => SongTile(
                song: viewModel.songs[index],
                isPlaying: viewModel.isCurrentSong(viewModel.songs[index]),
                onTap: () {
                  viewModel.onSongSelected(viewModel.songs[index]);
                },
                onStop: () {
                  viewModel.stop();
                },
              ),
            ),
          ),
        ],
      ),
    );
  }
}


class SongTile extends StatelessWidget {
  const SongTile({
    super.key,
    required this.song,
    required this.isPlaying,
    required this.onTap,
    required this.onStop
  });

  final Song song;
  final bool isPlaying;
  final VoidCallback onTap;
  final VoidCallback onStop;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      onTap: onTap,
      title: Text(song.title),
      trailing: isPlaying
        ? Row(
          mainAxisSize: MainAxisSize.min,
          children: [
          Text("playing", style: TextStyle(color: Colors.amber),),
          SizedBox(width: 5,),
          OutlinedButton(onPressed: onStop, child: Text("STOP"))
        ]
        )
        : null
    );
  }
}
