import 'package:flutter/foundation.dart';
import 'package:flutter_tts/flutter_tts.dart';

class AudioService extends ChangeNotifier {
  final FlutterTts _tts = FlutterTts();
  bool _isSpeaking = false;
  double _rate = 0.5; // flutter_tts normal speed on Android/iOS is ~0.5
  String _activeId = '';

  bool get isSpeaking => _isSpeaking;
  String get activeId => _activeId;
  double get displaySpeed {
    if (_rate <= 0.42) return 0.8;
    if (_rate >= 0.58) return 1.2;
    return 1.0;
  }

  AudioService() {
    _init();
  }

  Future<void> _init() async {
    try {
      await _tts.setLanguage('en-US');
      await _tts.setSpeechRate(_rate);
      await _tts.setVolume(1.0);
      await _tts.setPitch(1.0);
      _tts.setCompletionHandler(() {
        _isSpeaking = false;
        _activeId = '';
        notifyListeners();
      });
      _tts.setCancelHandler(() {
        _isSpeaking = false;
        _activeId = '';
        notifyListeners();
      });
      _tts.setErrorHandler((_) {
        _isSpeaking = false;
        _activeId = '';
        notifyListeners();
      });
    } catch (_) {
      // Gracefully tolerate platforms without TTS support during tests.
    }
  }

  Future<void> setSpeedMultiplier(double multiplier) async {
    if (multiplier <= 0.85) {
      _rate = 0.38;
    } else if (multiplier >= 1.15) {
      _rate = 0.62;
    } else {
      _rate = 0.5;
    }
    try {
      await _tts.setSpeechRate(_rate);
    } catch (_) {}
    notifyListeners();
  }

  Future<void> speak(String id, String text) async {
    try {
      await stop();
      _activeId = id;
      _isSpeaking = true;
      notifyListeners();
      await _tts.setSpeechRate(_rate);
      await _tts.speak(text);
    } catch (_) {
      _isSpeaking = false;
      _activeId = '';
      notifyListeners();
    }
  }

  Future<void> pronounceWord(String word) async {
    try {
      await stop();
      await _tts.setSpeechRate(0.42);
      await _tts.speak(word);
    } catch (_) {}
  }

  Future<void> stop() async {
    try {
      await _tts.stop();
    } catch (_) {}
    if (_isSpeaking || _activeId.isNotEmpty) {
      _isSpeaking = false;
      _activeId = '';
      notifyListeners();
    }
  }

  @override
  void dispose() {
    _tts.stop();
    super.dispose();
  }
}
