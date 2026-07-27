import 'dart:async';
import 'package:flutter/material.dart';
import '../../data/datasources/message_datasource.dart';
import '../../domain/entities/message_entity.dart';
import '../../data/services/audio_service.dart';

class ConfessionController extends ChangeNotifier {
  final MessageDataSource _dataSource = MessageDataSource();
  final AudioService _audioService = AudioService();

  late List<MessageEntity> _messages;
  int _currentIndex = 0;
  String displayedText = "";
  bool isFinishedTyping = false;
  bool isAccepted = false;

  Timer? _timer;

  ConfessionController() {
    _messages = _dataSource.getMessages();
    _startTypewriter();
    _playMusic();
  }

  bool get isLastMessage => _currentIndex == _messages.length - 1;

  void _playMusic() async {
    await _audioService.playBackgroundMusic();
  }

  void _startTypewriter() {
    _timer?.cancel();
    displayedText = "";
    isFinishedTyping = false;
    notifyListeners();

    String currentMessage = _messages[_currentIndex].content;
    int charIndex = 0;

    _timer = Timer.periodic(const Duration(milliseconds: 30), (timer) {
      // Dùng .characters.length thay vì .length
      if (charIndex < currentMessage.characters.length) {
        charIndex++;
        // Dùng .characters.take() để lấy chuỗi an toàn với emoji
        displayedText = currentMessage.characters.take(charIndex).toString();
        notifyListeners();
      } else {
        timer.cancel();
        isFinishedTyping = true;
        notifyListeners();
      }
    });
  }

  void nextMessage() {
    if (_currentIndex < _messages.length - 1) {
      _currentIndex++;
      _startTypewriter();
    }
  }

  void acceptConfession() {
    isAccepted = true;
    notifyListeners();
  }

  @override
  void dispose() {
    _timer?.cancel();
    _audioService.stopMusic();
    super.dispose();
  }
}