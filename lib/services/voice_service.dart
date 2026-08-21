import 'package:flutter_tts/flutter_tts.dart';

class VoiceService {
  static final FlutterTts _tts = FlutterTts();

  static Future<void> initialize() async {
    await _tts.setLanguage('en-IN');
    await _tts.setSpeechRate(0.45);
    await _tts.setVolume(1.0);
    await _tts.setPitch(1.0);
  }

  static Future<void> speak(String text) async {
    await _tts.stop();
    await _tts.speak(text);
  }

  static Future<void> stop() async {
    await _tts.stop();
  }
}

Future<void> speakMedicineReminder(String medicineName) async {
  await VoiceService.initialize();

  await VoiceService.speak(
    'It is time to take your medicine. '
    'Please take $medicineName on time.',
  );
}