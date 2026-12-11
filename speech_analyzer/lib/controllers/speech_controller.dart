import 'dart:async';
import 'package:flutter/material.dart';
import 'package:speech_to_text/speech_recognition_result.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:speech_to_text/speech_to_text.dart';
import 'analysis_controller.dart';
import 'package:provider/provider.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

// Class Created for the initialization of speech library
class SpeechController extends ChangeNotifier {
  bool isAvailable = false;
  var micPermission;
  var stat;
  SpeechToText _speechToText = SpeechToText();
  bool _speechEnabled = false;
  String _currentWords = '';
  String _transcribedWords = '';
  double _pluginConfidenceScore = 1.0;
  int _clearOffset = 0;

  void initializeSpeech() async{
    _speechEnabled = await _speechToText.initialize();
    // maybe remove?
    micPermission = await Permission.microphone.request();
    stat = await Permission.microphone.status;
  }

  // TODO: change such that we no longer use the delay.
  // Have something on UI that shows when speechToText starts listening
  void _startListening() async {
    //TODO: Figure out how to disable button presses until callback returns so we don't try to start multiple sessions at once

    await _speechToText.listen(
      onResult: _onSpeechResult,
      listenOptions: SpeechListenOptions(
        listenMode: ListenMode.dictation,
        cancelOnError: false,
        partialResults: true,
        autoPunctuation: true,
        contextualPhrases: List.of(["um","umm","ummm","ummmm","ummmmmm","uh","like","huh",]),
        listenFor: Duration(
          minutes: 10,
        ), // make sure this works as I want it to (will the web automatically time it out)
      ),
    );
    _speechEnabled = true;
    notifyListeners();
  }

  // TODO: speechToText does not stop listening when you click stop
  Future _stopListening() async {
    _speechEnabled = false;
    notifyListeners();
    await _speechToText.stop();
  }

  void _onSpeechResult(SpeechRecognitionResult result) {
    _transcribedWords = result.recognizedWords;
    //every time user presses clear we index further into the string and chop off the old words.
    _currentWords = _transcribedWords.substring(_clearOffset).trim(); // if user hasn't pressed clear the offset is 0 so we get the full string

    if (result.hasConfidenceRating && result.confidence > 0) {
      _pluginConfidenceScore = result.confidence;
    }
    notifyListeners();
  }

  void _statusListener(String status) async {
    if (status == "done" && _speechEnabled) {
      _currentWords = "";
      _speechEnabled = false;
    }
    notifyListeners();
    _startListening();
  }

  @override
  void dispose() {
    // TODO: implement dispose
    super.dispose();
    _speechToText.cancel();
  }
}