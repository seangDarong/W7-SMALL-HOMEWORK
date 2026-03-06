import 'dart:collection';
import 'package:flutter/material.dart';
import 'package:week7_small_homework/data/repositories/songs/song_repository.dart';
import 'package:week7_small_homework/model/songs/song.dart';
import 'package:week7_small_homework/ui/states/player_state.dart';

class LibraryViewModel extends ChangeNotifier {
  final SongRepository _songRepository;
  final PlayerState _playerState;

  LibraryViewModel(this._playerState, this._songRepository);

  late final List<Song> _songs;

  List<Song> get songs => _songs;

  bool isCurrentSong(Song song) => _playerState.currentSong == song;
  bool get isPlaying => _playerState.currentSong != null;
  Song? get currentSong => _playerState.currentSong;

  void init() {
    _songs = _songRepository.fetchSongs();
    _playerState.addListener(() {
      notifyListeners();
    });
    notifyListeners();
  }

  void onSongSelected(Song song) {
    _playerState.start(song);
    
  }

  void stop() {
    _playerState.stop();
  }
}
