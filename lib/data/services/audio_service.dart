import 'package:audioplayers/audioplayers.dart';

class AudioService {
  final AudioPlayer _player = AudioPlayer();

  Future<void> playBackgroundMusic() async {
    // Cài đặt chế độ lặp lại vô hạn (loop) để nhạc không bị tắt giữa chừng
    _player.setReleaseMode(ReleaseMode.loop);

    // Phát nhạc từ thư mục assets
    await _player.play(AssetSource('audio/UntilIFoundYou.mp3'));
  }

  Future<void> stopMusic() async {
    await _player.stop();
    await _player.dispose();
  }
}