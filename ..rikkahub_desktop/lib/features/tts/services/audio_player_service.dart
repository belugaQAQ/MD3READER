import 'dart:async';

import 'package:audioplayers/audioplayers.dart';
import 'dart:typed_data';

class AudioPlayerService {
  final AudioPlayer _player = AudioPlayer();

  PlayerState get state => _player.state;
  Stream<Duration> get onPositionChanged => _player.onPositionChanged;
  Stream<Duration> get onDurationChanged => _player.onDurationChanged;
  Stream<PlayerState> get onPlayerStateChanged => _player.onPlayerStateChanged;

  Future<Duration?> get duration => _player.getDuration();
  Future<Duration> get position async {
    final pos = await _player.getCurrentPosition();
    return pos ?? Duration.zero;
  }

  Future<void> playFromUrl(String url, {double volume = 1.0}) async {
    await _player.setVolume(volume);
    await _player.play(UrlSource(url));
  }

  Future<void> playFromBytes(List<int> bytes, {double volume = 1.0}) async {
    await _player.setVolume(volume);
    await _player.play(BytesSource(Uint8List.fromList(bytes)));
  }

  Future<void> playFromFile(String path, {double volume = 1.0}) async {
    await _player.setVolume(volume);
    await _player.play(DeviceFileSource(path));
  }

  Future<void> pause() async {
    await _player.pause();
  }

  Future<void> resume() async {
    await _player.resume();
  }

  Future<void> stop() async {
    await _player.stop();
  }

  Future<void> seek(Duration position) async {
    await _player.seek(position);
  }

  Future<void> setVolume(double volume) async {
    await _player.setVolume(volume.clamp(0.0, 1.0));
  }

  Future<void> setPlaybackRate(double rate) async {
    await _player.setPlaybackRate(rate.clamp(0.25, 4.0));
  }

  void dispose() {
    _player.dispose();
  }
}
