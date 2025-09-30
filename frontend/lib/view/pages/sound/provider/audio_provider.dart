import 'package:flutter/cupertino.dart';
import 'package:just_audio/just_audio.dart';

import '../../../../core/utils/custom_print.dart';

class AudioProvider extends ChangeNotifier {
  bool play = false;
  bool restart = false;
  AudioPlayer player = AudioPlayer();

  onClose() {
    play = false;
    player.dispose();
    notifyListeners();
  }

  init() {
    currentPosition = const Duration(seconds: 0);
    play = false;
    restart = false;
    player = AudioPlayer();
    finalPosition = player.duration;
    notifyListeners();
  }

  setPlay(value) {
    play = value;
    notifyListeners();
  }

  Duration? currentPosition;
  Duration? finalPosition;

  Future<void> restartMusic({required String soundUrl}) async {
    setPlay(true);
    try {
      await player.setUrl(soundUrl);
      finalPosition = player.duration;
      player.positionStream.listen((d) {
        if (currentPosition!.inSeconds == finalPosition!.inSeconds) {
          currentPosition = const Duration(seconds: 0);
          restartMusic(soundUrl: soundUrl);
          notifyListeners();
        } else {
          currentPosition = d;
          notifyListeners();
        }
      });

      notifyListeners();
      await player.play();
    } catch (e) {
      customPrint("Error music: $e");
    }
    notifyListeners();
  }

  void playMusic() {
    player.play();
    setPlay(true);
    restart = false;
    notifyListeners();
  }

  void backWard() {
    player.seek(Duration(seconds: player.position.inSeconds + 10));
    notifyListeners();
  }

  void forward() {
    if (currentPosition!.inSeconds > 10) {
      player.seek(Duration(seconds: player.position.inSeconds - 10));
      notifyListeners();
    } else {
      player.seek(const Duration(seconds: 0));
      notifyListeners();
    }
  }

  void pauseMusic() {
    setPlay(false);
    player.pause();
    restart = true;
    notifyListeners();
  }
}
